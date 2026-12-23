# Workarounds for react-native-readium's Minizip module compilation.
#
# Minizip is a C library whose headers contain extern "C" blocks.
# react-native-readium's Nitro integration sets SWIFT_OBJC_INTEROP_MODE=objcxx,
# which causes clang to compile Minizip as a C++ module. This breaks because
# the extern "C" blocks import other modules (zlib, submodules), which is not
# allowed in that context.
#
# This is needed regardless of whether use_frameworks! is enabled, because
# `pod 'Minizip', modular_headers: true` also generates a modulemap.
#
# Call this from your Podfile's post_install block:
#
#   require_relative '../node_modules/react-native-readium/scripts/readium_post_install'
#
#   post_install do |installer|
#     react_native_post_install(installer, ...)
#     readium_post_install(installer)
#   end
#
def readium_post_install(installer)
  # Rewrite the Minizip modulemap to drop submodules and mark as [extern_c] [system].
  # The modulemap path differs depending on whether use_frameworks! is active:
  #   - With use_frameworks!:  Target Support Files/Minizip/Minizip.modulemap
  #   - Without (modular_headers): Headers/Public/Minizip/Minizip.modulemap
  modulemap_content = <<~MODULEMAP
    module Minizip [extern_c] [system] {
      header "Minizip-umbrella.h"
      export *
    }
  MODULEMAP

  framework_modulemap_content = <<~MODULEMAP
    framework module Minizip [extern_c] [system] {
      umbrella header "Minizip-umbrella.h"
      export *
    }
  MODULEMAP

  # use_frameworks! path
  framework_path = File.join(installer.sandbox.root, 'Target Support Files', 'Minizip', 'Minizip.modulemap')
  # modular_headers path
  headers_path = File.join(installer.sandbox.root, 'Headers', 'Public', 'Minizip', 'Minizip.modulemap')

  if File.exist?(framework_path)
    File.write(framework_path, framework_modulemap_content)
  end

  if File.exist?(headers_path)
    File.write(headers_path, modulemap_content)
  end

  # Suppress the remaining module-import-in-extern-c diagnostic for zlib imports.
  installer.pods_project.targets.each do |target|
    if target.name == 'Minizip'
      target.build_configurations.each do |config|
        # CocoaPods hands these settings back as either a String or an Array
        # depending on the pod, so normalize before appending.
        ['OTHER_CFLAGS', 'OTHER_CPLUSPLUSFLAGS'].each do |setting|
          flags = Array(config.build_settings[setting])
          flags = ['$(inherited)'] if flags.empty?
          unless flags.any? { |f| f.include?('-Wno-module-import-in-extern-c') }
            config.build_settings[setting] = flags + ['-Wno-module-import-in-extern-c']
          end
        end
      end
    end
  end

  readium_raise_bundle_deployment_targets(installer)
end

# Raises resource bundles that support older iOS versions than the app to the app's minimum.
#
# Xcode 27.3 fails the build for any target below iOS 15. React Native raises each
# pod's main target but not its resource bundles, and two of Readium's dependencies
# (CryptoSwift and ReadiumZIPFoundation) have bundles set to iOS 11 and 13.
#
# Targets that hold code are left alone, so no pod compiles differently.
def readium_raise_bundle_deployment_targets(installer)
  setting = 'IPHONEOS_DEPLOYMENT_TARGET'
  # With `generate_multiple_pod_projects`, each pod has a project of its own.
  projects = installer.generated_projects || [installer.pods_project]

  projects.compact.each do |project|
    project.targets.each do |target|
      next unless target.respond_to?(:product_type)
      next unless target.product_type == 'com.apple.product-type.bundle'

      target.build_configurations.each do |config|
        # CocoaPods sets this to the lowest minimum of the app's targets.
        minimum = project.build_settings(config.name)&.fetch(setting, nil).to_s
        current = config.build_settings[setting].to_s
        # Skips unset values and Xcode variables, such as `$(inherited)`.
        next unless [minimum, current].all? { |version| version.match?(/\A\d+(\.\d+)*\z/) }

        if Gem::Version.new(current) < Gem::Version.new(minimum)
          config.build_settings[setting] = minimum
        end
      end
    end
  end
end

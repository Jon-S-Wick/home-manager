{ ... }:

{
  # Rename and tidy audio sinks via WirePlumber rules.
  # See https://pipewire.pages.freedesktop.org/wireplumber/daemon/configuration/alsa.html
  xdg.configFile."wireplumber/wireplumber.conf.d/50-rename-audio.conf".text = ''
    monitor.alsa.rules = [
      {
        matches = [{ node.name = "~alsa_output.pci-0000_*_00.6.analog-stereo" }]
        actions = {
          update-props = {
            node.description = "Speakers"
          }
        }
      }
      {
        matches = [{ node.name = "~alsa_output.pci-0000_*_00.1.pro-output-3" }]
        actions = {
          update-props = {
            node.description = "HDMI/DP"
          }
        }
      }
      {
        matches = [
          { node.name = "~alsa_output.pci-0000_*_00.1.pro-output-7" }
          { node.name = "~alsa_output.pci-0000_*_00.1.pro-output-8" }
          { node.name = "~alsa_output.pci-0000_*_00.1.pro-output-9" }
        ]
        actions = {
          update-props = {
            node.disabled = true
          }
        }
      }
    ]
  '';
}

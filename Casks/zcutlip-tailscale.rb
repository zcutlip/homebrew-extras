cask "zcutlip-tailscale" do
  version "1.32.3"
  sha256 "aba516693c71188865e9034fdc8b1616bb9b3ea0872a18a8d54463d000f32d6a"

  url "https://pkgs.tailscale.com/stable/Tailscale-#{version}-macos.zip"
  name "zcutlip-tailscale"
  desc "Mesh VPN based on Wireguard"
  homepage "https://tailscale.com/"

  livecheck do
    # we want to specifically pin this to the current version due to DNS scoping issues
    skip
  end

  auto_updates true
  conflicts_with formula: "tailscale", cask: "tailscale"
  depends_on :macos

  app "Tailscale.app"
  command_wrapper "tailscale", executable: "#{appdir}/Tailscale.app/Contents/MacOS/Tailscale"

  uninstall quit:       "io.tailscale.ipn.macsys",
            login_item: "Tailscale"

  zap trash: [
    "Library/Tailscale",
    "~/Library/Application Scripts/*.io.tailscale.ipn.macsys",
    "~/Library/Application Scripts/io.tailscale.ipn.macsys",
    "~/Library/Application Scripts/io.tailscale.ipn.macsys.share-extension",
    "~/Library/Containers/io.tailscale.ipn.macos.network-extension",
    "~/Library/Containers/io.tailscale.ipn.macsys",
    "~/Library/Containers/io.tailscale.ipn.macsys.share-extension",
    "~/Library/Containers/Tailscale",
    "~/Library/Group Containers/*.io.tailscale.ipn.macsys",
  ]
end

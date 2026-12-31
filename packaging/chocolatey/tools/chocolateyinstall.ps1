$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url        = "https://github.com/burgercrisis/slskdNPlusPlus/releases/download/build-main-20261222-slskdn.355/slskdn-main-win-x64.zip"
$checksum   = "4ca86a83c64083f745dee1ec0bcc09d93fde0ec43fda9f3474024eaa34dbbbcd"

Install-ChocolateyZipPackage -PackageName 'slskdn' -Url $url -UnzipLocation $toolsDir -Checksum $checksum -ChecksumType 'sha256'

$vpnAgent = Join-Path $toolsDir "vpn-agent\slskdN-vpn-agent.exe"
if (Test-Path $vpnAgent) {
    Install-BinFile -Name "slskdN-vpn-agent" -Path $vpnAgent
}

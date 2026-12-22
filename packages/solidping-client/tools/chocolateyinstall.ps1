$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/solidping/solidping/releases/download/v0.73.0/sp-windows-amd64.zip'
  checksum64     = 'aed152f5d19c0d1c40f990897cc4d53416cc74385c1104696f36b763264739cc'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs

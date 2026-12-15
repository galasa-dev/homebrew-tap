#
# Copyright contributors to the Galasa project
#
# SPDX-License-Identifier: EPL-2.0
#

cask "galasactl@2.0.0" do
  arch arm: "arm64", intel: "x86_64"

  version "2.0.0"
  # Create the sha256 using shasum --algorithm 256 <file>
  sha256 arm:   "863fb18bca7537dad892ed7d1a14819d8fef40a2e021dfc74f7e990ec162f851",
         intel: "03004e65a89a412f93f1cf6ec95610d939a40b81a89beaed9dfd4962b4f3a6dd"

  url "https://github.com/galasa-dev/galasa/releases/download/v#{version}/galasactl-darwin-#{arch}",
      verified: "github.com/galasa-dev/galasa/releases/"
  name "Galasa Client"
  desc "Client to launch Galasa tests on a Galasa service or locally. Version 2.0.0"
  homepage "https://galasa.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "galasactl-darwin-#{arch}", target: "galasactl"
end

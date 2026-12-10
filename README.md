# Hammer CLI Foreman HDM

[![License](https://img.shields.io/github/license/betadots/hammer-cli-foreman-hdm.svg)](https://github.com/betadots/hammer-cli-foreman-hdm/blob/main/LICENSE)
[![Test](https://github.com/betadots/hammer-cli-foreman-hdm/actions/workflows/test.yml/badge.svg)](https://github.com/betadots/hammer-cli-foreman-hdm/actions/workflows/test.yml)
[![Release](https://github.com/betadots/hammer-cli-foreman-hdm/actions/workflows/release.yml/badge.svg)](https://github.com/betadots/hammer-cli-foreman-hdm/actions/workflows/release.yml)
[![RubyGem Version](https://img.shields.io/gem/v/hammer-cli-foreman-hdm.svg)](https://rubygems.org/gems/hammer-cli-foreman-hdm)
[![RubyGem Downloads](https://img.shields.io/gem/dt/hammer-cli-foreman-hdm.svg)](https://rubygems.org/gems/hammer-cli-foreman-hdm)

This Hammer CLI plugin contains a set of commands for [foreman_hdm](https://github.com/betadots/foreman_hdm), a plugin that adds Hiera data functionality to Foreman.

Code is based on [hammer-cli-foreman-puppet](https://github.com/theforeman/hammer-cli-foreman-puppet).

## Installation

    $ gem install hammer_cli_foreman_hdm

    $ mkdir -p ~/.hammer/cli.modules.d/

    $ cat <<EOQ > ~/.hammer/cli.modules.d/foreman_hdm.yml
    :foreman_hdm:
      :enable_module: true
    EOQ

## Usage

See [Hammer CLI installation and configuration instuctions](
https://github.com/theforeman/hammer-cli/blob/master/doc/installation.md#installation).

## TODO

*Todo list here*

## Contributing

Fork and send a Pull Request. Thanks!

## Copyright

Copyright (c) 2023 betadots GmbH

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program.  If not, see <http://www.gnu.org/licenses/>.

## Release a new version

To make a new release, please do:

* update the version in `lib/hammer_cli_foreman_hdm/version.rb`
* Install gems with `bundle install --with release --path .vendor`
* generate the changelog with `bundle exec rake changelog`
* Check if the new version matches the closed issues/PRs in the changelog
    * if required, add labels to unlabled PR/issues, regenerate the changelog
* Create a PR with it
* After it got merged, push a tag that's prefixed with `v`. GitHub Actions will do the actual release to Rubygems and GitHub Packages

The Foreman team packages this gem as Debian package (deb) and as RedHat package
(rpm). They have a bot that will automatically propose an rpm/deb update at
[github.com/theforeman/foreman-packaging](https://github.com/theforeman/foreman-packaging/pulls).

# Copyright (C) 2015, Som Inc.
# Som repository installation
class som::repo (
) {

  case $facts['os']['family'] {
    'Debian' : {
      $som_repo_url = 'https://packages.som.com/5.x/apt'
      $repo_release = 'stable'

      if $facts['os']['distro']['codename'] =~ /(jessie|wheezy|stretch|buster|bullseye|bookworm|trixie|sid|precise|trusty|vivid|wily|xenial|yakketi|bionic|focal|groovy|jammy|noble)/
      and ! defined(Package['apt-transport-https']) and ! defined(Package['gnupg']) and ! defined(Package['gpg']) {
        ensure_packages(['apt-transport-https', 'gnupg', 'gpg'], { 'ensure' => 'present' })
      }

      # Create keyring directory if it doesn't exist
      file { '/usr/share/keyrings':
        ensure => directory,
        owner  => 'root',
        group  => 'root',
        mode   => '0755',
      }

      # Download and import GPG key using curl and gpg
      exec { 'download-som-key':
        path    => ['/bin/', '/sbin/' , '/usr/bin/', '/usr/sbin/'],
        command => 'curl -fsSL https://packages.som.com/key/GPG-KEY-SOM | gpg --dearmor -o /usr/share/keyrings/som.gpg',
        creates => '/usr/share/keyrings/som.gpg',
        require => File['/usr/share/keyrings'],
      }

      # Ensure permissions on the keyring
      file { '/usr/share/keyrings/som.gpg':
        ensure  => file,
        owner   => 'root',
        group   => 'root',
        mode    => '0644',
        require => Exec['download-som-key'],
      }

      case $facts['os']['distro']['codename'] {
        /(jessie|wheezy|stretch|buster|bullseye|bookworm|trixie|sid|precise|trusty|vivid|wily|xenial|yakketi|bionic|focal|groovy|jammy|noble)/: {

          # Manage the APT source list file content using concat
          concat { '/etc/apt/sources.list.d/som.list':
            ensure => present,
            owner  => 'root',
            group  => 'root',
            mode   => '0644',
            notify => Exec['apt-update'],
          }

          concat::fragment { 'som-source':
            target  => '/etc/apt/sources.list.d/som.list',
            content => "deb [signed-by=/usr/share/keyrings/som.gpg] ${som_repo_url} ${repo_release} main\n",
            order   => '01',
            require => File['/usr/share/keyrings/som.gpg'],
            notify  => Exec['apt-update'],
          }
        }
        default: { fail('This ossec module has not been tested on your distribution (or lsb package not installed)') }
      }

      # Define an exec resource to run 'apt-get update'
      exec { 'apt-update':
        command     => 'apt-get update',
        refreshonly => true,
        path        => ['/bin', '/usr/bin'],
        require     => Concat['/etc/apt/sources.list.d/som.list'],
      }
    }
    'Linux', 'RedHat', 'Suse' : {
      case $facts['os'][name] {
        /^(CentOS|RedHat|OracleLinux|Fedora|Amazon|AlmaLinux|Rocky|SLES)$/: {
          if ( $facts['os']['release']['full'] =~ /^5.*/ ) {
            $baseurl  = 'https://packages.som.com/5.x/yum/5/'
            $gpgkey   = 'http://packages.som.com/key/GPG-KEY-SOM'
          } else {
            $baseurl  = 'https://packages.som.com/5.x/yum/'
            $gpgkey   = 'https://packages.som.com/key/GPG-KEY-SOM'
          }
        }
        default: { fail('This Som module has not been tested on your distribution.') }
      }
      # Set up Som repo
      case $facts['os'][name] {
        /^(CentOS|RedHat|OracleLinux|Fedora|Amazon|AlmaLinux|Rocky)$/: {
          yumrepo { 'som':
            descr    => 'SOM Repository - www.som.com',
            enabled  => true,
            gpgcheck => 1,
            gpgkey   => $gpgkey,
            baseurl  => $baseurl,
          }
        }
        /^(SLES)$/: {
          zypprepo { 'som':
            ensure        => present,
            name          => 'SOM OSSEC Repository - www.som.com',
            enabled       => 1,
            gpgcheck      => 0,
            repo_gpgcheck => 0,
            pkg_gpgcheck  => 0,
            gpgkey        => $gpgkey,
            baseurl       => $baseurl,
          }
        }
        default: { fail('This ossec module has not been tested on your Operating System)') }
      }
    }
    default: { fail('This ossec module has not been tested on your Operating System)') }
  }
}

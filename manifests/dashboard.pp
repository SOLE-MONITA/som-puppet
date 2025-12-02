# Copyright (C) 2015, Som Inc.
# Setup for Som Dashboard
class som::dashboard (
  $dashboard_package = 'som-dashboard',
  $dashboard_service = 'som-dashboard',
  $dashboard_version = '5.0.0',
  $indexer_server_ip = 'localhost',
  $indexer_server_port = '9200',
  $manager_api_host = '127.0.0.1',
  $dashboard_path_certs = '/etc/som-dashboard/certs',
  $dashboard_fileuser = 'som-dashboard',
  $dashboard_filegroup = 'som-dashboard',

  $dashboard_cert_source = 'puppet:///modules/archive/dashboard.pem',
  $dashboard_certkey_source = 'puppet:///modules/archive/dashboard-key.pem',
  $dashboard_rootca_source = 'puppet:///modules/archive/root-ca.pem',
  $dashboard_server_port = '443',
  $dashboard_server_host = '0.0.0.0',
  $dashboard_server_hosts = "https://${indexer_server_ip}:${indexer_server_port}",

  # If the keystore is used, the credentials are not managed by the module (TODO).
  # If use_keystore is false, the keystore is deleted, the dashboard use the credentials in the configuration file.
  $use_keystore = true,
  $dashboard_user = 'kibanaserver',
  $dashboard_password = 'kibanaserver',

  $dashboard_som_api_credentials = [
    {
      'id'       => 'default',
      'url'      => "https://${manager_api_host}",
      'port'     => '55000',
      'user'     => 'som-wui',
      'password' => 'som-wui',
    },
  ],

) {
  # assign version according to the package manager
  case $facts['os']['family'] {
    'Debian': {
      $dashboard_version_install = "${dashboard_version}-*"
    }
    'Linux', 'RedHat', default: {
      $dashboard_version_install = $dashboard_version
    }
  }

  # install package
  package { 'som-dashboard':
    ensure => $dashboard_version_install,
    name   => $dashboard_package,
  }

  exec { "ensure full path of ${dashboard_path_certs}":
    path    => '/usr/bin:/bin',
    command => "mkdir -p ${dashboard_path_certs}",
    creates => $dashboard_path_certs,
    require => Package['som-dashboard'],
  }
  -> file { $dashboard_path_certs:
    ensure => directory,
    owner  => $dashboard_fileuser,
    group  => $dashboard_filegroup,
    mode   => '0500',
  }

  file { "${dashboard_path_certs}/dashboard.pem":
    ensure  => file,
    owner   => $dashboard_fileuser,
    group   => $dashboard_filegroup,
    mode    => '0400',
    source  => $dashboard_cert_source,
    require => Package['som-dashboard'],
    notify  => Service['som-dashboard'],
  }

  file { "${dashboard_path_certs}/dashboard-key.pem":
    ensure  => file,
    owner   => $dashboard_fileuser,
    group   => $dashboard_filegroup,
    mode    => '0400',
    source  => $dashboard_certkey_source,
    require => Package['som-dashboard'],
    notify  => Service['som-dashboard'],
  }

  file { "${dashboard_path_certs}/root-ca.pem":
    ensure  => file,
    owner   => $dashboard_fileuser,
    group   => $dashboard_filegroup,
    mode    => '0400',
    source  => $dashboard_rootca_source,
    require => Package['som-dashboard'],
    notify  => Service['som-dashboard'],
  }

  file { '/etc/som-dashboard/opensearch_dashboards.yml':
    content => template('som/som_dashboard_yml.erb'),
    group   => $dashboard_filegroup,
    mode    => '0640',
    owner   => $dashboard_fileuser,
    require => Package['som-dashboard'],
    notify  => Service['som-dashboard'],
  }

  file { ['/usr/share/som-dashboard/data/som/', '/usr/share/som-dashboard/data/som/config']:
    ensure  => 'directory',
    group   => $dashboard_filegroup,
    mode    => '0755',
    owner   => $dashboard_fileuser,
    require => Package['som-dashboard'],
  }
  -> file { '/usr/share/som-dashboard/data/som/config/som.yml':
    content => template('som/som_yml.erb'),
    group   => $dashboard_filegroup,
    mode    => '0600',
    owner   => $dashboard_fileuser,
    notify  => Service['som-dashboard'],
  }

  unless $use_keystore {
    file { '/etc/som-dashboard/opensearch_dashboards.keystore':
      ensure  => absent,
      require => Package['som-dashboard'],
      before  => Service['som-dashboard'],
    }
  }

  service { 'som-dashboard':
    ensure     => running,
    enable     => true,
    hasrestart => true,
    name       => $dashboard_service,
  }
}

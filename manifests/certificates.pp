# Copyright (C) 2015, Som Inc.
# Som repository installation
class som::certificates (
  $som_repository = 'packages.som.com',
  $som_version = '5.0',
  $indexer_certs = [],
  $manager_certs = [],
  $manager_master_certs = [],
  $manager_worker_certs = [],
  $dashboard_certs = []
) {
  file { 'Configure Som Certificates config.yml':
    owner   => 'root',
    path    => '/tmp/config.yml',
    group   => 'root',
    mode    => '0640',
    content => template('som/som_config_yml.erb'),
  }

  file { '/tmp/som-certs-tool.sh':
    ensure => file,
    source => "https://${som_repository}/${som_version}/som-certs-tool.sh",
    owner  => 'root',
    group  => 'root',
    mode   => '0740',
  }

  exec { 'Create Som Certificates':
    path    => '/usr/bin:/bin',
    command => 'bash /tmp/som-certs-tool.sh --all',
    creates => '/tmp/som-certificates',
    require => [
      File['/tmp/som-certs-tool.sh'],
      File['/tmp/config.yml'],
    ],
  }
  file { 'Copy all certificates into module':
    ensure  => 'directory',
    source  => '/tmp/som-certificates/',
    recurse => 'remote',
    path    => '/etc/puppetlabs/code/environments/production/modules/archive/files/',
    owner   => 'root',
    group   => 'root',
    mode    => '0755',
  }
}

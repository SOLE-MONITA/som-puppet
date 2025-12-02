# Copyright (C) 2015, Som Inc.
# Main ossec server config
class som::manager (

  # Installation
  $server_package_version           = $som::params_manager::server_package_version,
  $manage_firewall                  = $som::params_manager::manage_firewall,

  ### Ossec.conf blocks

  ## Global
  $ossec_logall                     = $som::params_manager::ossec_logall,
  $ossec_logall_json                = $som::params_manager::ossec_logall_json,
  $ossec_emailnotification          = $som::params_manager::ossec_emailnotification,
  $ossec_emailto                    = $som::params_manager::ossec_emailto,
  $ossec_smtp_server                = $som::params_manager::ossec_smtp_server,
  $ossec_emailfrom                  = $som::params_manager::ossec_emailfrom,
  $ossec_email_maxperhour           = $som::params_manager::ossec_email_maxperhour,
  $ossec_email_log_source           = $som::params_manager::ossec_email_log_source,
  $ossec_email_idsname              = $som::params_manager::ossec_email_idsname,
  $ossec_white_list                 = $som::params_manager::ossec_white_list,
  $ossec_remote_connection          = $som::params_manager::ossec_remote_connection,
  $ossec_remote_port                = $som::params_manager::ossec_remote_port,
  $ossec_remote_protocol            = $som::params_manager::ossec_remote_protocol,
  $ossec_remote_local_ip            = $som::params_manager::ossec_remote_local_ip,
  $ossec_remote_allowed_ips         = $som::params_manager::ossec_remote_allowed_ips,
  $ossec_remote_queue_size          = $som::params_manager::ossec_remote_queue_size,

  # ossec.conf generation parameters
  $configure_rootcheck                  = $som::params_manager::configure_rootcheck,
  $configure_wodle_openscap             = $som::params_manager::configure_wodle_openscap,
  $configure_wodle_cis_cat              = $som::params_manager::configure_wodle_cis_cat,
  $configure_wodle_osquery              = $som::params_manager::configure_wodle_osquery,
  $configure_wodle_syscollector         = $som::params_manager::configure_wodle_syscollector,
  $configure_wodle_docker_listener      = $som::params_manager::configure_wodle_docker_listener,
  $configure_vulnerability_detection    = $som::params_manager::configure_vulnerability_detection,
  $configure_vulnerability_indexer      = $som::params_manager::configure_vulnerability_indexer,
  $configure_sca                        = $som::params_manager::configure_sca,
  $configure_syscheck                   = $som::params_manager::configure_syscheck,
  $configure_command                    = $som::params_manager::configure_command,
  $configure_localfile                  = $som::params_manager::configure_localfile,
  $configure_ruleset                    = $som::params_manager::configure_ruleset,
  $configure_auth                       = $som::params_manager::configure_auth,
  $configure_cluster                    = $som::params_manager::configure_cluster,
  $configure_active_response            = $som::params_manager::configure_active_response,

  # ossec.conf templates paths
  $ossec_manager_template                       = $som::params_manager::ossec_manager_template,
  $ossec_rootcheck_template                     = $som::params_manager::ossec_rootcheck_template,
  $ossec_wodle_openscap_template                = $som::params_manager::ossec_wodle_openscap_template,
  $ossec_wodle_cis_cat_template                 = $som::params_manager::ossec_wodle_cis_cat_template,
  $ossec_wodle_osquery_template                 = $som::params_manager::ossec_wodle_osquery_template,
  $ossec_wodle_syscollector_template            = $som::params_manager::ossec_wodle_syscollector_template,
  $ossec_wodle_docker_listener_template         = $som::params_manager::ossec_wodle_docker_listener_template,
  $ossec_vulnerability_detection_template       = $som::params_manager::ossec_vulnerability_detection_template,
  $ossec_vulnerability_indexer_template         = $som::params_manager::ossec_vulnerability_indexer_template,
  $ossec_sca_template                           = $som::params_manager::ossec_sca_template,
  $ossec_syscheck_template                      = $som::params_manager::ossec_syscheck_template,
  $ossec_default_commands_template              = $som::params_manager::ossec_default_commands_template,
  $ossec_localfile_template                     = $som::params_manager::ossec_localfile_template,
  $ossec_ruleset_template                       = $som::params_manager::ossec_ruleset_template,
  $ossec_auth_template                          = $som::params_manager::ossec_auth_template,
  $ossec_cluster_template                       = $som::params_manager::ossec_cluster_template,
  $ossec_active_response_template               = $som::params_manager::ossec_active_response_template,
  $ossec_syslog_output_template                 = $som::params_manager::ossec_syslog_output_template,

  # active-response
  $ossec_active_response_command                =  $som::params_manager::active_response_command,
  $ossec_active_response_location               =  $som::params_manager::active_response_location,
  $ossec_active_response_level                  =  $som::params_manager::active_response_level,
  $ossec_active_response_agent_id               =  $som::params_manager::active_response_agent_id,
  $ossec_active_response_rules_id               =  $som::params_manager::active_response_rules_id,
  $ossec_active_response_timeout                =  $som::params_manager::active_response_timeout,
  $ossec_active_response_repeated_offenders     =  $som::params_manager::active_response_repeated_offenders,

  ## Rootcheck
  $ossec_rootcheck_disabled             = $som::params_manager::ossec_rootcheck_disabled,
  $ossec_rootcheck_check_files          = $som::params_manager::ossec_rootcheck_check_files,
  $ossec_rootcheck_check_trojans        = $som::params_manager::ossec_rootcheck_check_trojans,
  $ossec_rootcheck_check_dev            = $som::params_manager::ossec_rootcheck_check_dev,
  $ossec_rootcheck_check_sys            = $som::params_manager::ossec_rootcheck_check_sys,
  $ossec_rootcheck_check_pids           = $som::params_manager::ossec_rootcheck_check_pids,
  $ossec_rootcheck_check_ports          = $som::params_manager::ossec_rootcheck_check_ports,
  $ossec_rootcheck_check_if             = $som::params_manager::ossec_rootcheck_check_if,
  $ossec_rootcheck_frequency            = $som::params_manager::ossec_rootcheck_frequency,
  $ossec_rootcheck_ignore_list          = $som::params_manager::ossec_rootcheck_ignore_list,
  $ossec_rootcheck_ignore_sregex_list   = $som::params_manager::ossec_rootcheck_ignore_sregex_list,
  $ossec_rootcheck_rootkit_files        = $som::params_manager::ossec_rootcheck_rootkit_files,
  $ossec_rootcheck_rootkit_trojans      = $som::params_manager::ossec_rootcheck_rootkit_trojans,
  $ossec_rootcheck_skip_nfs             = $som::params_manager::ossec_rootcheck_skip_nfs,
  $ossec_rootcheck_system_audit         = $som::params_manager::ossec_rootcheck_system_audit,

  # SCA

  ## Amazon
  $sca_amazon_enabled = $som::params_manager::sca_amazon_enabled,
  $sca_amazon_scan_on_start = $som::params_manager::sca_amazon_scan_on_start,
  $sca_amazon_interval = $som::params_manager::sca_amazon_interval,
  $sca_amazon_skip_nfs = $som::params_manager::sca_amazon_skip_nfs,
  $sca_amazon_policies = $som::params_manager::sca_amazon_policies,

  ## RHEL
  $sca_rhel_enabled = $som::params_manager::sca_rhel_enabled,
  $sca_rhel_scan_on_start = $som::params_manager::sca_rhel_scan_on_start,
  $sca_rhel_interval = $som::params_manager::sca_rhel_interval,
  $sca_rhel_skip_nfs = $som::params_manager::sca_rhel_skip_nfs,
  $sca_rhel_policies = $som::params_manager::sca_rhel_policies,

  ## <Linux else>
  $sca_else_enabled = $som::params_manager::sca_else_enabled,
  $sca_else_scan_on_start = $som::params_manager::sca_else_scan_on_start,
  $sca_else_interval = $som::params_manager::sca_else_interval,
  $sca_else_skip_nfs = $som::params_manager::sca_else_skip_nfs,
  $sca_else_policies = $som::params_manager::sca_else_policies,

  ## Wodles

  #openscap
  $wodle_openscap_disabled              = $som::params_manager::wodle_openscap_disabled,
  $wodle_openscap_timeout               = $som::params_manager::wodle_openscap_timeout,
  $wodle_openscap_interval              = $som::params_manager::wodle_openscap_interval,
  $wodle_openscap_scan_on_start         = $som::params_manager::wodle_openscap_scan_on_start,

  #cis-cat
  $wodle_ciscat_disabled                = $som::params_manager::wodle_ciscat_disabled,
  $wodle_ciscat_timeout                 = $som::params_manager::wodle_ciscat_timeout,
  $wodle_ciscat_interval                = $som::params_manager::wodle_ciscat_interval,
  $wodle_ciscat_scan_on_start           = $som::params_manager::wodle_ciscat_scan_on_start,
  $wodle_ciscat_java_path               = $som::params_manager::wodle_ciscat_java_path,
  $wodle_ciscat_ciscat_path             = $som::params_manager::wodle_ciscat_ciscat_path,

  #osquery
  $wodle_osquery_disabled               = $som::params_manager::wodle_osquery_disabled,
  $wodle_osquery_run_daemon             = $som::params_manager::wodle_osquery_run_daemon,
  $wodle_osquery_log_path               = $som::params_manager::wodle_osquery_log_path,
  $wodle_osquery_config_path            = $som::params_manager::wodle_osquery_config_path,
  $wodle_osquery_add_labels             = $som::params_manager::wodle_osquery_add_labels,

  #syscollector
  $wodle_syscollector_disabled          = $som::params_manager::wodle_syscollector_disabled,
  $wodle_syscollector_interval          = $som::params_manager::wodle_syscollector_interval,
  $wodle_syscollector_scan_on_start     = $som::params_manager::wodle_syscollector_scan_on_start,
  $wodle_syscollector_hardware          = $som::params_manager::wodle_syscollector_hardware,
  $wodle_syscollector_os                = $som::params_manager::wodle_syscollector_os,
  $wodle_syscollector_network           = $som::params_manager::wodle_syscollector_network,
  $wodle_syscollector_packages          = $som::params_manager::wodle_syscollector_packages,
  $wodle_syscollector_ports             = $som::params_manager::wodle_syscollector_ports,
  $wodle_syscollector_processes         = $som::params_manager::wodle_syscollector_processes,

  #docker-listener
  $wodle_docker_listener_disabled       = $som::params_manager::wodle_docker_listener_disabled,

  #vulnerability-detection
  $vulnerability_detection_enabled                  = $som::params_manager::vulnerability_detection_enabled,
  $vulnerability_detection_index_status             = $som::params_manager::vulnerability_detection_index_status,
  $vulnerability_detection_feed_update_interval     = $som::params_manager::vulnerability_detection_feed_update_interval,

  #vulnerability-indexer
  $vulnerability_indexer_enabled            = $som::params_manager::vulnerability_indexer_enabled,
  $vulnerability_indexer_hosts_host         = $som::params_manager::vulnerability_indexer_hosts_host,
  $vulnerability_indexer_hosts_port         = $som::params_manager::vulnerability_indexer_hosts_port,
  $vulnerability_indexer_username           = $som::params_manager::vulnerability_indexer_username,
  $vulnerability_indexer_password           = $som::params_manager::vulnerability_indexer_password,
  $vulnerability_indexer_ssl_ca             = $som::params_manager::vulnerability_indexer_ssl_ca,
  $vulnerability_indexer_ssl_certificate    = $som::params_manager::vulnerability_indexer_ssl_certificate,
  $vulnerability_indexer_ssl_key            = $som::params_manager::vulnerability_indexer_ssl_key,

  # Authd configuration
  $ossec_auth_disabled                  = $som::params_manager::ossec_auth_disabled,
  $ossec_auth_port                      = $som::params_manager::ossec_auth_port,
  $ossec_auth_use_source_ip             = $som::params_manager::ossec_auth_use_source_ip,
  $ossec_auth_force_enabled             = $som::params_manager::ossec_auth_force_enabled,
  $ossec_auth_force_key_mismatch        = $som::params_manager::ossec_auth_force_key_mismatch,
  $ossec_auth_force_disc_time           = $som::params_manager::ossec_auth_force_disc_time,
  $ossec_auth_force_after_reg_time      = $som::params_manager::ossec_auth_force_after_reg_time,
  $ossec_auth_purgue                    = $som::params_manager::ossec_auth_purgue,
  $ossec_auth_use_password              = $som::params_manager::ossec_auth_use_password,
  $ossec_auth_limit_maxagents           = $som::params_manager::ossec_auth_limit_maxagents,
  $ossec_auth_ciphers                   = $som::params_manager::ossec_auth_ciphers,
  $ossec_auth_ssl_verify_host           = $som::params_manager::ossec_auth_ssl_verify_host,
  $ossec_auth_ssl_manager_cert          = $som::params_manager::ossec_auth_ssl_manager_cert,
  $ossec_auth_ssl_manager_key           = $som::params_manager::ossec_auth_ssl_manager_key,
  $ossec_auth_ssl_auto_negotiate        = $som::params_manager::ossec_auth_ssl_auto_negotiate,

  # syscheck
  $ossec_syscheck_disabled              = $som::params_manager::ossec_syscheck_disabled,
  $ossec_syscheck_frequency             = $som::params_manager::ossec_syscheck_frequency,
  $ossec_syscheck_scan_on_start         = $som::params_manager::ossec_syscheck_scan_on_start,
  $ossec_syscheck_auto_ignore           = $som::params_manager::ossec_syscheck_auto_ignore,
  $ossec_syscheck_directories_1         = $som::params_manager::ossec_syscheck_directories_1,
  $ossec_syscheck_directories_2         = $som::params_manager::ossec_syscheck_directories_2,
  $ossec_syscheck_whodata_directories_1            = $som::params_manager::ossec_syscheck_whodata_directories_1,
  $ossec_syscheck_realtime_directories_1           = $som::params_manager::ossec_syscheck_realtime_directories_1,
  $ossec_syscheck_whodata_directories_2            = $som::params_manager::ossec_syscheck_whodata_directories_2,
  $ossec_syscheck_realtime_directories_2           = $som::params_manager::ossec_syscheck_realtime_directories_2,
  $ossec_syscheck_ignore_list           = $som::params_manager::ossec_syscheck_ignore_list,

  $ossec_syscheck_ignore_type_1         = $som::params_manager::ossec_syscheck_ignore_type_1,
  $ossec_syscheck_ignore_type_2         = $som::params_manager::ossec_syscheck_ignore_type_2,
  $ossec_syscheck_process_priority             = $som::params_manager::ossec_syscheck_process_priority,
  $ossec_syscheck_synchronization_enabled      = $som::params_manager::ossec_syscheck_synchronization_enabled,
  $ossec_syscheck_synchronization_interval     = $som::params_manager::ossec_syscheck_synchronization_interval,
  $ossec_syscheck_synchronization_max_eps      = $som::params_manager::ossec_syscheck_synchronization_max_eps,
  $ossec_syscheck_synchronization_max_interval = $som::params_manager::ossec_syscheck_synchronization_max_interval,

  $ossec_syscheck_nodiff                = $som::params_manager::ossec_syscheck_nodiff,
  $ossec_syscheck_skip_nfs              = $som::params_manager::ossec_syscheck_skip_nfs,

  # Cluster
  $ossec_cluster_name                   = $som::params_manager::ossec_cluster_name,
  $ossec_cluster_node_name              = $som::params_manager::ossec_cluster_node_name,
  $ossec_cluster_node_type              = $som::params_manager::ossec_cluster_node_type,
  $ossec_cluster_key                    = $som::params_manager::ossec_cluster_key,
  $ossec_cluster_port                   = $som::params_manager::ossec_cluster_port,
  $ossec_cluster_bind_addr              = $som::params_manager::ossec_cluster_bind_addr,
  $ossec_cluster_nodes                  = $som::params_manager::ossec_cluster_nodes,
  $ossec_cluster_hidden                 = $som::params_manager::ossec_cluster_hidden,
  $ossec_cluster_disabled               = $som::params_manager::ossec_cluster_disabled,

  #----- End of ossec.conf parameters -------

  $ossec_cluster_enable_firewall        = $som::params_manager::ossec_cluster_enable_firewall,

  $ossec_prefilter                      = $som::params_manager::ossec_prefilter,
  $ossec_integratord_enabled            = $som::params_manager::ossec_integratord_enabled,

  $manage_client_keys                   = $som::params_manager::manage_client_keys,
  $agent_auth_password                  = $som::params_manager::agent_auth_password,
  $ar_repeated_offenders                = $som::params_manager::ar_repeated_offenders,

  $local_decoder_template               = $som::params_manager::local_decoder_template,
  $decoder_exclude                      = $som::params_manager::decoder_exclude,
  $local_rules_template                 = $som::params_manager::local_rules_template,
  $rule_exclude                         = $som::params_manager::rule_exclude,
  $shared_agent_template                = $som::params_manager::shared_agent_template,

  $som_manager_verify_manager_ssl     = $som::params_manager::som_manager_verify_manager_ssl,
  $som_manager_server_crt             = $som::params_manager::som_manager_server_crt,
  $som_manager_server_key             = $som::params_manager::som_manager_server_key,

  $ossec_local_files                    = $som::params_manager::default_local_files,

  # API
  $som_api_host                           = $som::params_manager::som_api_host,
  $som_api_port                           = $som::params_manager::som_api_port,
  $som_api_file                           = $som::params_manager::som_api_file,
  $som_api_https_enabled                  = $som::params_manager::som_api_https_enabled,
  $som_api_https_key                      = $som::params_manager::som_api_https_key,
  $som_api_https_cert                     = $som::params_manager::som_api_https_cert,
  $som_api_https_use_ca                   = $som::params_manager::som_api_https_use_ca,
  $som_api_https_ca                       = $som::params_manager::som_api_https_ca,
  $som_api_logs_level                     = $som::params_manager::som_api_logs_level,
  $som_api_logs_format                    = $som::params_manager::som_api_logs_format,
  $som_api_ssl_ciphers                    = $som::params_manager::som_api_ssl_ciphers,
  $som_api_ssl_protocol                   = $som::params_manager::som_api_ssl_protocol,
  $som_api_cors_enabled                   = $som::params_manager::som_api_cors_enabled,
  $som_api_cors_source_route              = $som::params_manager::som_api_cors_source_route,
  $som_api_cors_expose_headers            = $som::params_manager::som_api_cors_expose_headers,
  $som_api_cors_allow_credentials         = $som::params_manager::som_api_cors_allow_credentials,
  $som_api_access_max_login_attempts      = $som::params_manager::som_api_access_max_login_attempts,
  $som_api_access_block_time              = $som::params_manager::som_api_access_block_time,
  $som_api_access_max_request_per_minute  = $som::params_manager::som_api_access_max_request_per_minute,
  $som_api_drop_privileges                = $som::params_manager::som_api_drop_privileges,
  $som_api_experimental_features          = $som::params_manager::som_api_experimental_features,

  $remote_commands_localfile                = $som::params_manager::remote_commands_localfile,
  $remote_commands_localfile_exceptions     = $som::params_manager::remote_commands_localfile_exceptions,
  $remote_commands_wodle                    = $som::params_manager::remote_commands_wodle,
  $remote_commands_wodle_exceptions         = $som::params_manager::remote_commands_wodle_exceptions,
  $limits_eps                               = $som::params_manager::limits_eps,

  $som_api_template                       = $som::params_manager::som_api_template,

) inherits som::params_manager {
  ## Determine which kernel and family puppet is running on. Will be used on _localfile, _rootcheck, _syscheck & _sca
  if ($facts['kernel'] == 'windows') {
    $kernel = 'Linux'
  }
  else {
    $kernel = 'Linux'
    if ($facts['os']['family'] == 'Debian') {
      $os_family = 'debian'
    } else {
      $os_family = 'centos'
    }
  }

  if ( $ossec_syscheck_whodata_directories_1 == 'yes' ) or ( $ossec_syscheck_whodata_directories_2 == 'yes' ) {
    case $facts['os']['name'] {
      'Debian', 'debian', 'Ubuntu', 'ubuntu': {
        package { 'Installing Auditd...':
          name => 'auditd',
        }
      }
      default: {
        package { 'Installing Audit...':
          name => 'audit',
        }
      }
    }
    service { 'auditd':
      ensure   => running,
      enable   => true,
      provider => 'systemd',
    }
  }

  # This allows arrays of integers, sadly
  # (commented due to stdlib version requirement)
  if ($ossec_emailnotification) {
    if $ossec_smtp_server == undef {
      fail('$ossec_emailnotification is enabled but $smtp_server was not set')
    }
  }

  if $facts['os']['family'] == 'windows' {
    fail('The ossec module does not yet support installing the OSSEC HIDS server on Windows')
  }

  # assign version according to the package manager
  case $facts['os']['family'] {
    'Debian': {
      $server_version_install = "${server_package_version}-*"
    }
    'Linux', 'RedHat', default: {
      $server_version_install = $server_package_version
    }
  }

  # Install and configure Som-manager package

  package { $som::params_manager::server_package:
    ensure  => $server_version_install, # lint:ignore:security_package_pinned_version
  }

  file {
    default:
      owner   => $som::params_manager::config_owner,
      group   => $som::params_manager::config_group,
      mode    => $som::params_manager::config_mode,
      notify  => Service[$som::params_manager::server_service],
      require => Package[$som::params_manager::server_package];
    $som::params_manager::shared_agent_config_file:
      validate_cmd => $som::params_manager::validate_cmd_conf,
      content      => template($shared_agent_template);
    '/var/ossec/etc/rules/local_rules.xml':
      content      => template($local_rules_template);
    '/var/ossec/etc/decoders/local_decoder.xml':
      content      => template($local_decoder_template);
    $som::params_manager::processlist_file:
      content      => template('som/process_list.erb');
  }

  service { $som::params_manager::server_service:
    ensure    => running,
    enable    => true,
    hasstatus => $som::params_manager::service_has_status,
    pattern   => $som::params_manager::server_service,
    provider  => $som::params_manager::ossec_service_provider,
    require   => Package[$som::params_manager::server_package],
  }

  ## Declaring variables for localfile and wodles generation

  case $facts['os']['name'] {
    'RedHat', 'OracleLinux':{
      $apply_template_os = 'rhel'
      if ( $facts['os']['release']['full'] =~ /^9.*/ ) {
        $rhel_version = '9'
      }
      elsif ( $facts['os']['release']['full'] =~ /^8.*/ ) {
        $rhel_version = '8'
      }
      elsif ( $facts['os']['release']['full'] =~ /^7.*/ ) {
        $rhel_version = '7'
      }
      elsif ( $facts['os']['release']['full'] =~ /^6.*/ ) {
        $rhel_version = '6'
      }
      elsif ( $facts['os']['release']['full'] =~ /^5.*/ ) {
        $rhel_version = '5'
      }
      else {
        fail('This ossec module has not been tested on your distribution')
      }
    } 'Debian', 'debian', 'Ubuntu', 'ubuntu':{
      $apply_template_os = 'debian'
      if ( $facts['os']['distro']['codename'] == 'wheezy') or ($facts['os']['distro']['codename'] == 'jessie') {
        $debian_additional_templates = 'yes'
      }
    } 'Amazon':{
      $apply_template_os = 'amazon'
    } 'CentOS','Centos','centos':{
      $apply_template_os = 'centos'
    } 'Rocky':{
      $apply_template_os = 'rhel'
      if ( $facts['os']['release']['full'] =~ /^10.*/ ) {
        $rhel_version = '10'
      }
      elsif ( $facts['os']['release']['full'] =~ /^9.*/ ) {
        $rhel_version = '9'
      }
      elsif ( $facts['os']['release']['full'] =~ /^8.*/ ) {
        $rhel_version = '8'
      }
    }
    default: { fail('This ossec module has not been tested on your distribution') }
  }

  concat { 'manager_ossec.conf':
    path    => $som::params_manager::config_file,
    owner   => $som::params_manager::config_owner,
    group   => $som::params_manager::config_group,
    mode    => $som::params_manager::config_mode,
    require => Package[$som::params_manager::server_package],
    notify  => Service[$som::params_manager::server_service],
  }
  concat::fragment {
    'ossec.conf_header':
      target  => 'manager_ossec.conf',
      order   => '00',
      content => "<ossec_config>\n";
    'ossec.conf_main':
      target  => 'manager_ossec.conf',
      order   => '01',
      content => template($ossec_manager_template);
  }

  if ($syslog_output == true) {
    concat::fragment {
      'ossec.conf_syslog_output':
        target  => 'manager_ossec.conf',
        content => template($ossec_syslog_output_template);
    }
  }

  if($configure_rootcheck == true) {
    concat::fragment {
      'ossec.conf_rootcheck':
        order   => 10,
        target  => 'manager_ossec.conf',
        content => template($ossec_rootcheck_template);
    }
  }

  if ($configure_wodle_openscap == true) {
    concat::fragment {
      'ossec.conf_wodle_openscap':
        order   => 15,
        target  => 'manager_ossec.conf',
        content => template($ossec_wodle_openscap_template);
    }
  }
  if ($configure_wodle_cis_cat == true) {
    concat::fragment {
      'ossec.conf_wodle_ciscat':
        order   => 20,
        target  => 'manager_ossec.conf',
        content => template($ossec_wodle_cis_cat_template);
    }
  }
  if ($configure_wodle_osquery== true) {
    concat::fragment {
      'ossec.conf_wodle_osquery':
        order   => 25,
        target  => 'manager_ossec.conf',
        content => template($ossec_wodle_osquery_template);
    }
  }
  if ($configure_wodle_syscollector == true) {
    concat::fragment {
      'ossec.conf_wodle_syscollector':
        order   => 30,
        target  => 'manager_ossec.conf',
        content => template($ossec_wodle_syscollector_template);
    }
  }
  if ($configure_wodle_docker_listener == true) {
    concat::fragment {
      'ossec.conf_wodle_docker_listener':
        order   => 30,
        target  => 'manager_ossec.conf',
        content => template($ossec_wodle_docker_listener_template);
    }
  }
  if ($configure_sca == true) {
    concat::fragment {
      'ossec.conf_sca':
        order   => 40,
        target  => 'manager_ossec.conf',
        content => template($ossec_sca_template);
    }
  }
  if($configure_vulnerability_detection == true) {
    concat::fragment {
      'ossec.conf_vulnerability_detection':
        order   => 45,
        target  => 'manager_ossec.conf',
        content => template($ossec_vulnerability_detection_template);
    }
  }
  if($configure_vulnerability_detection == true) or ($configure_vulnerability_indexer == true) {
    concat::fragment {
      'ossec.conf_vulnerability_indexer':
        order   => 49,
        target  => 'manager_ossec.conf',
        content => template($ossec_vulnerability_indexer_template);
    }
  }
  if($configure_syscheck == true) {
    concat::fragment {
      'ossec.conf_syscheck':
        order   => 55,
        target  => 'manager_ossec.conf',
        content => template($ossec_syscheck_template);
    }
  }
  if ($configure_command == true) {
    concat::fragment {
      'ossec.conf_command':
        order   => 60,
        target  => 'manager_ossec.conf',
        content => template($ossec_default_commands_template);
    }
  }
  if ($configure_localfile == true) {
    concat::fragment {
      'ossec.conf_localfile':
        order   => 65,
        target  => 'manager_ossec.conf',
        content => template($ossec_localfile_template);
    }
  }
  if($configure_ruleset == true) {
    concat::fragment {
      'ossec.conf_ruleset':
        order   => 75,
        target  => 'manager_ossec.conf',
        content => template($ossec_ruleset_template);
    }
  }
  if ($configure_auth == true) {
    concat::fragment {
      'ossec.conf_auth':
        order   => 80,
        target  => 'manager_ossec.conf',
        content => template($ossec_auth_template);
    }
  }
  if ($configure_cluster == true) {
    concat::fragment {
      'ossec.conf_cluster':
        order   => 85,
        target  => 'manager_ossec.conf',
        content => template($ossec_cluster_template);
    }
  }
  if ($configure_active_response == true) {
    som::activeresponse { 'active-response configuration':
      active_response_command            => $ossec_active_response_command,
      active_response_location           => $ossec_active_response_location,
      active_response_level              => $ossec_active_response_level,
      active_response_agent_id           => $ossec_active_response_agent_id,
      active_response_rules_id           => $ossec_active_response_rules_id,
      active_response_timeout            => $ossec_active_response_timeout,
      active_response_repeated_offenders => $ossec_active_response_repeated_offenders,
      order_arg                          => 90,
    }
  }
  concat::fragment {
    'ossec.conf_footer':
      target  => 'manager_ossec.conf',
      order   => 99,
      content => "</ossec_config>\n";
  }

  exec { 'Generate the som-keystore (username)':
    path    => ['/var/ossec/bin', '/usr/bin', '/bin', '/usr/sbin', '/sbin'],
    command => "som-keystore -f indexer -k username -v ${vulnerability_indexer_username}",
  }

  exec { 'Generate the som-keystore (password)':
    path    => ['/var/ossec/bin', '/usr/bin', '/bin', '/usr/sbin', '/sbin'],
    command => "som-keystore -f indexer -k password -v ${vulnerability_indexer_password}",
  }

  if ( $manage_client_keys == 'yes') {
    # TODO: ensure the authd service is started if manage_client_keys == authd
    # (see https://github.com/som/som/issues/80)

    file { $som::params_manager::authd_pass_file:
      owner   => $som::params_manager::keys_owner,
      group   => $som::params_manager::keys_group,
      mode    => $som::params_manager::keys_mode,
      content => $agent_auth_password,
      require => Package[$som::params_manager::server_package],
      notify  => Service[$som::params_manager::server_service],
    }
  }

  # https://documentation.som.com/current/user-manual/registering/use-registration-service.html#verify-manager-via-ssl
  if $som_manager_verify_manager_ssl {
    if ($som_manager_server_crt != undef) and ($som_manager_server_key != undef) {
      file { '/var/ossec/etc/sslmanager.key':
        content => $som_manager_server_key,
        owner   => 'root',
        group   => 'som',
        mode    => '0640',
        require => Package[$som::params_manager::server_package],
        notify  => Service[$som::params_manager::server_service],
      }

      file { '/var/ossec/etc/sslmanager.cert':
        content => $som_manager_server_crt,
        owner   => 'root',
        group   => 'som',
        mode    => '0640',
        require => Package[$som::params_manager::server_package],
        notify  => Service[$som::params_manager::server_service],
      }
    }
  }

  # Manage firewall
  if $manage_firewall == true {
    include firewall
    firewall { '1514 som-manager':
      dport  => $ossec_remote_port,
      proto  => $ossec_remote_protocol,
      action => 'accept',
      state  => [
        'NEW',
        'RELATED',
        'ESTABLISHED',
      ],
    }
  }
  if $ossec_cluster_enable_firewall == 'yes' {
    include firewall
    firewall { '1516 som-manager':
      dport  => $ossec_cluster_port,
      proto  => $ossec_remote_protocol,
      action => 'accept',
      state  => [
        'NEW',
        'RELATED',
        'ESTABLISHED',
      ],
    }
  }

  if ( $ossec_syscheck_whodata_directories_1 == 'yes' ) or ( $ossec_syscheck_whodata_directories_2 == 'yes' ) {
    exec { 'Ensure som-fim rule is added to auditctl':
      command => '/sbin/auditctl -l',
      unless  => '/sbin/auditctl -l | grep som_fim',
      tries   => 2,
    }
  }

  file { '/var/ossec/api/configuration/api.yaml':
    owner   => 'root',
    group   => 'som',
    mode    => '0640',
    content => template('som/som_api_yml.erb'),
    require => Package[$som::params_manager::server_package],
    notify  => Service[$som::params_manager::server_service],
  }
}

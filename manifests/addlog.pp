# Copyright (C) 2015, Som Inc.
#Define a log-file to add to ossec
define som::addlog (
  $logfile      = undef,
  $logtype      = 'syslog',
  $logcommand   = undef,
  $commandalias = undef,
  $frequency    = undef,
  $target_arg   = 'manager_ossec.conf',
) {
  require som::params_manager

  concat::fragment { "ossec.conf_localfile-${logfile}":
    target  => $target_arg,
    content => template('som/fragments/_localfile_generation.erb'),
    order   => 21,
  }
}

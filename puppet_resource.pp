# Defined resource type for managing multiple instances of a service
define multiple_instances (
  String $ensure = 'present',
  String $version = 'latest',
  Array[String] $instances = [],
  Optional[Hash] $config = {},
) {
  # Create base directory for instances
  file { "/opt/${name}":
    ensure => directory,
    owner  => 'root',
    group  => 'root',
    mode   => '0755',
  }

  # Manage each instance
  $instances.each |$instance_name| {
    file { "/opt/${name}/${instance_name}":
      ensure  => directory,
      owner   => 'root',
      group   => 'root',
      mode    => '0755',
      require => File["/opt/${name}"],
    }

    # Create configuration file for each instance
    file { "/opt/${name}/${instance_name}/config.conf":
      ensure  => $ensure,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => template('multiple_instances/instance_config.erb'),
      require => File["/opt/${name}/${instance_name}"],
    }

    # Create systemd service for each instance
    systemd::service { "${name}-${instance_name}":
      ensure  => $ensure,
      content => systemd_template("${name}-${instance_name}"),
    }
  }
}

# Example usage:
# multiple_instances { 'myapp':
#   instances => ['web1', 'web2', 'api1', 'api2'],
#   version   => '1.2.3',
#   config    => {
#     'port' => 8080,
#     'env'  => 'production',
#   },
# }
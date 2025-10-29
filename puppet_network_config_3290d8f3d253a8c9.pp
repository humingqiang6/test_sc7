# Puppet class for network configuration
class network_config {
  # Define network interfaces
  define interface(
    String $ipaddress,
    String $netmask,
    Optional[String] $gateway = undef,
    Optional[Array[String]] $dns_servers = [],
    Optional[Boolean] $onboot = true,
    Optional[String] $bootproto = 'static'
  ) {
    # Create network interface configuration file
    file { "/etc/sysconfig/network-scripts/ifcfg-${name}":
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => template('network_config/ifcfg.erb'),
    }
  }

  # Manage network service
  service { 'network':
    ensure  => running,
    enable  => true,
    require => Package['network-scripts'],
  }

  # Install network configuration package
  package { 'network-scripts':
    ensure => installed,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('network_config/resolv.conf.epp'),
  }

  # Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "${facts['hostname']}\n",
  }

  # Network-wide settings
  file { '/etc/sysconfig/network':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "NETWORKING=yes\nHOSTNAME=${facts['hostname']}\n",
  }
}

# Example usage of the class
class { 'network_config': }
network_config::interface { 'eth0':
  ipaddress  => '192.168.1.10',
  netmask    => '255.255.255.0',
  gateway    => '192.168.1.1',
  dns_servers => ['8.8.8.8', '8.8.4.4'],
  onboot     => true,
  bootproto  => 'static',
}
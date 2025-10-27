# A Puppet class for network configuration
class puppet {
  # Define network interface parameters
  $interface_name = 'eth0'
  $ip_address = '192.168.1.100'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface_name}":
    ensure  => file,
    content => template('puppet/network_interface.erb'),
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }

  # Manage networking service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => Package['network-manager'],
  }

  # Set hostname if needed
  file { '/etc/hostname':
    ensure  => file,
    content => "${hostname}\n",
    require => Package['hostname'],
  }

  # Configure DNS
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('puppet/resolv.conf.erb'),
  }

  # Manage firewall settings (iptables example)
  exec { 'configure-firewall-rules':
    command => '/sbin/iptables -A INPUT -p tcp --dport 22 -j ACCEPT',
    onlyif  => "/sbin/iptables -C INPUT -p tcp --dport 22 -j ACCEPT || echo 'not configured'",
    require => Service['networking'],
  }
}
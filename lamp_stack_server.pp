# LAMP stack role for ub24lamplab01

# Apache + PHP packages

package { 'apache2':
  ensure => installed,
}

package { 'php':
  ensure  => installed,
  notify  => Service['apache2'],
  require => Package['apache2'],
}

package { 'libapache2-mod-php':
  ensure  => installed,
  notify  => Service['apache2'],
  require => [Package['apache2'], Package['php']],
}

package { 'php-cli':
  ensure  => installed,
  notify  => Service['apache2'],
  require => [Package['apache2'], Package['php']],
}

package { 'php-mysql':
  ensure  => installed,
  notify  => Service['apache2'],
  require => [Package['apache2'], Package['php']],
}

# phpinfo test page

file { '/var/www/html/phpinfo.php':
  source  => '/home/aliban/aliban_inet4031_puppet_lab9/phpinfo.php',
  notify  => Service['apache2'],
  require => Package['apache2'],
}

# Apache service

service { 'apache2':
  ensure  => running,
  enable  => true,
  require => [
    Package['apache2'],
    Package['php'],
    Package['libapache2-mod-php'],
    Package['php-cli'],
    Package['php-mysql'],
  ],
}

# MariaDB server

package { 'mariadb-server':
  ensure => installed,
}

service { 'mariadb':
  ensure  => running,
  enable  => true,
  require => Package['mariadb-server'],
}

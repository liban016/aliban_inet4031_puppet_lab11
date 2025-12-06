# Create the groups
group { 'group01':
  ensure => present,
}

group { 'group02':
  ensure => present,
}

# user04:pass04:Last04:First04:group01
user { 'user04':
  ensure     => present,
  shell      => '/bin/bash',
  password   => '$6$xyz$RS.wHeM.mhNC0lxrp5Zds0ubSAKobEjpYvIWroBijzmu0tuqfQ1C6iBejYnxrEonuCOM0jgFUF3Dc038gW2.D.',
  groups     => 'group01',
  managehome => true,
}

# user05:pass05:Last05:First05:group02
user { 'user05':
  ensure     => present,
  shell      => '/bin/bash',
  password   => '$6$xyz$sAvDz6fgyedtOBI2PYaNIcilJ.9dfj7x6XavldNGQi8catrU77nfDywaepFEV2owHfgtfkjcSmXd4aaoagi0W0',
  groups     => 'group02',
  managehome => true,
}

# user06:pass06:Last06:First06:group01,group02
user { 'user06':
  ensure     => present,
  shell      => '/bin/bash',
  password   => '$6$xyz$hZOzrnZ5uiRJlaCevHTHyUO9FBd8nHiavEzBxNCIAKy7laN7QIchB0HI6O5RyRBK3./xXM1lN93KkwFqsdpPe1',
  groups     => ['group01','group02'],
  managehome => true,
}

# user07:pass07:Last07:First07:-
user { 'user07':
  ensure     => present,
  shell      => '/bin/bash',
  password   => '$6$xyz$xrAlqlz7rUThmhFrgj5sNMA486ZDPoddpqo6a5o1SZwrpkv5UUkgA0oCRDNAAKcNDhLFGxIc/dXYnXl08i7AZ0',
  managehome => true,
}

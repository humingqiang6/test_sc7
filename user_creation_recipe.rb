# Chef recipe to create a user

user 'demo_user' do
  comment 'Demo User Account'
  uid 1234
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  password '$1$hashed$passwd'  # This should be a properly hashed password in real use
  action :create
end

# Ensure the user's home directory is created
directory '/home/demo_user' do
  owner 'demo_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end
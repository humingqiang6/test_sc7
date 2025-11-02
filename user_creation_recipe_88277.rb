# Chef recipe to create a user

user 'demo_user' do
  comment 'Demo User'
  uid 1234
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  password '$1$hashed_password$example'
  action :create
end
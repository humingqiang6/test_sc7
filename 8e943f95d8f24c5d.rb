# A simple Chef recipe to install a package

package 'curl' do
  action :install
end

# This recipe installs the curl package
# It can be used as a standalone recipe or included in a cookbook
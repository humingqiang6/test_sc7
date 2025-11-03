# Chef recipe to install a package
# This recipe installs the curl package as an example

package 'curl' do
  action :install
end

# You can customize this recipe to install any package you need
# For example, you could install git, vim, or any other package
# by changing 'curl' to the desired package name
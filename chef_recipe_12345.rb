# Chef recipe to install a package

# Install the curl package
package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end

# Log a message after installation
log 'Package installation completed' do
  level :info
end
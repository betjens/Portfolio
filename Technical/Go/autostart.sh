
#!/bin/bash
set -e

export DEBIAN_FRONTEND=noninteractive

# Install timezone and locale support
apt-get update
apt-get install -y --no-install-recommends tzdata locales

# Configure Polish timezone
ln -snf /usr/share/zoneinfo/Europe/Warsaw /etc/localtime
echo "Europe/Warsaw" > /etc/timezone

# Configure English locale
grep -qxF 'en_US.UTF-8 UTF-8' /etc/locale.gen || \
    echo 'en_US.UTF-8 UTF-8' >> /etc/locale.gen

locale-gen en_US.UTF-8
update-locale LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8

echo "Timezone:"
date

echo "Locale:"
locale

echo "Go version:"
su -l "$NB_USER" -c "go version"

echo "GoNB environment initialized!"

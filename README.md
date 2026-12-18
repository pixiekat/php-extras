# PHP Extras

## Using the Apache Snippets

Initially configure once using:

Enable the `macro` Apache mod.

`sudo a2enmod macro`

Load the macro once, server-wide:

```apache
echo 'Include /home/katy/webdev/projects/docker/php-extras/snippets/_apache-php-macro.conf' \
  | sudo tee /etc/apache2/conf-available/php-extras.conf
sudo a2enconf php-extras
```

```apache
echo 'Include /home/katy/webdev/projects/docker/php-extras/snippets/_apache-php-macro.conf' \
echo 'Include /home/katy/webdev/projects/docker/php-extras/snippets/_apache-site-macro.conf' \
  | sudo tee /etc/apache2/conf-available/php-extras.conf
sudo a2enconf php-extras
```

In each file in `sites-available`:

```apache
Use Site www.dcinetwork.org.test  /home/katy/.../dcinetwork-org/docroot  83  www.dcinetwork.org
Use Site oldforum.test            /home/katy/.../vb3                     56  -
```

Restart:

`sudo apachectl configtest && sudo systemctl reload apache2`

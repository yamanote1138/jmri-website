FROM httpd:latest

# Allow .htaccess files to be read, which enables the SSI configuration
# already present in the repo's root .htaccess
RUN sed -i \
      # Enable required modules
      -e 's/#LoadModule include_module/LoadModule include_module/' \
      -e 's/#LoadModule rewrite_module/LoadModule rewrite_module/' \
      # Allow .htaccess overrides (case-insensitive to catch both 'None' and 'none')
      -e 's/AllowOverride [Nn]one/AllowOverride All/g' \
      # Serve index.shtml as the default directory index
      -e 's/DirectoryIndex index.html/DirectoryIndex index.shtml index.html/' \
      /usr/local/apache2/conf/httpd.conf


#!/bin/bash

find /opt/practice/ -type f -exec ls -l {} \;

find /opt/practice/ -type f -name "*.sh" -exec chmod +x {} \;

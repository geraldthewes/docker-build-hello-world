FROM alpine:latest

# Create a simple ash script
RUN echo -e '#!/bin/sh\necho "${GREETING:-Hello} ${WORLD:-World}"' > /hello.sh

# Make the script executable
RUN chmod +x /hello.sh

# Set the script as the entrypoint
ENTRYPOINT ["/hello.sh"]
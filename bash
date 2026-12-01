# 1. Find the authoritative nameservers
dig NS github.io +short

dig A yourdomain.com +short

# 2. Check that each nameserver has an AAAA record
dig AAAA <nameserver-from-step-1> +short

# 3. Query a nameserver over IPv6 for the AAAA record of your site
dig -6 AAAA waifann.github.io @<nameserver's IPv6 address>

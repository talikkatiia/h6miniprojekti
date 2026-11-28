nftables-package:
  pkg.installed:
    - name: nftables

/etc/nftables.conf:
  file.managed:
    - source: salt://firewall/nftables.conf
    - user: root
    - group: root
    - mode: '0644'
    - require:
      - pkg: nftables-package

nftables-service:
  service.running:
    - name: nftables
    - enable: True
    - require:
      - pkg: nftables-package
      - file: /etc/nftables.conf
    - watch:
      - file: /etc/nftables.conf

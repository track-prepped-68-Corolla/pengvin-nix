# Upstream's hidraw rules: DualSense adaptive triggers and light bar, and
# 8BitDo Ultimate 2 rumble, need user write access to the hidraw node.
{ runCommand, src }:
runCommand "pengvin-udev-rules" { } ''
  install -Dm644 -t $out/lib/udev/rules.d ${src}/udev/*.rules
''

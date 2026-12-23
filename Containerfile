FROM quay.io/almalinuxorg/almalinux-bootc:10

LABEL org.opencontainers.image.source 'https://github.com/d7dweller/al10-bootc'
LABEL org.opencontainers.image.description 'Almalinux 10 derived bootc image for KVM envirionment using cloud-init for configuration'

RUN dnf -y --refresh install tmux qemu-guest-agent vim cloud-init && dnf clean all \
	&& ln -s /usr/share/zoneinfo/America/New_York /etc/localtime


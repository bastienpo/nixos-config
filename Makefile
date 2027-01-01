.PHONY: create delete

create:
	orb create -u nixos nixos:unstable dev --config .#nixos 

delete:
	orb delete dev -f

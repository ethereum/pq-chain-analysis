# Hop's bridges: two governance keys and one day

Fork at block 26,738,500. Two of the three owners of Safe `0x1ec07855` queue a new wrapper for one chain in the timelock `0x22e3f828`, wait its 86,400 seconds and run it. The new wrapper accepts any sender, so the test confirms its own transfer root and withdraws against it.

Two real owners approve through `approveHash`, which stands in for two forged signatures; nothing else is changed. `RPC=<archive node> forge test --match-contract HopTest -vv` gives `output.txt`: all six bridges pay an unrelated address, four of them everything they hold.

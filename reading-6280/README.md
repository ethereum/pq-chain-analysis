# Reading of the three DNSSEC entries of #6280

`checks.yaml`: checks to paste into the two ENS entries. They show that a Safe can close a top-level node without a DAO vote.

The scripts read who can act on ENS's DNS setup and on the .asi sunrise at block 26,722,000. They import a local helper that isn't in this folder.

The controllers of the ENS Root were listed from Xatu's traces of `setController`, blocks 9,380,000 to 26,722,000, since the Root logs no event for them. Three are still set: the DNS registrar 0x08446261, the DAO timelock 0xfe89cc7a and the RootSecurityController 0x95123b1e.

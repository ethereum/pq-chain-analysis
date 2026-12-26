# The author proposes: not-affected

This address is the implementation of a one-owner wallet and was never set up: its owner slot is empty and its owner list reads the zero address, so no key is trusted here. Two proxies run this code with their own owners (0xd33aaec8 and 0x39cf881a); the code is in use only through them.

It rests on: not-in-use. Live addresses that run this code: 0x093637e3ee69f22a231a1e57649fc62d7d71b617, 0x84f1f02b228f577e884a1203694de8971220d92b.

# The author's checks, as run

- [ok] impl-owner: the implementation's owner slot is empty
    {"storage": "0xdd250bc02d055539620986e72568bf43e789d3cf", "slot": "0x1", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-flag: slot 3, which holds 1 in each set-up proxy, is empty here
    {"storage": "0xdd250bc02d055539620986e72568bf43e789d3cf", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-owners: the implementation's owner list is the zero address
    {"call": "0xdd250bc02d055539620986e72568bf43e789d3cf", "fn": "getOwners()(address[])", "is": ["0x0000000000000000000000000000000000000000"]}
    found: ('0x0000000000000000000000000000000000000000',)
- [ok] impl-eth: the implementation holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xdd250bc02d055539620986e72568bf43e789d3cf"], "is": "0"}
    found: 0
- [ok] setup-sel: the code has the setup function that stores the owner
    {"selector": "0xdd250bc02d055539620986e72568bf43e789d3cf", "fn": "setup(address)"}
    found: 0x66d38203 present
- [ok] p1-impl: proxy 0x093637e3 runs this code
    {"storage": "0x093637e3ee69f22a231a1e57649fc62d7d71b617", "slot": "0x0", "is": "0x000000000000000000000000dd250bc02d055539620986e72568bf43e789d3cf"}
    found: 0x000000000000000000000000dd250bc02d055539620986e72568bf43e789d3cf
- [ok] p1-owner: proxy 0x093637e3 holds 1 in slot 3, as a set-up wallet
    {"storage": "0x093637e3ee69f22a231a1e57649fc62d7d71b617", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] p1-owners: proxy 0x093637e3 has its own owner
    {"call": "0x093637e3ee69f22a231a1e57649fc62d7d71b617", "fn": "getOwners()(address[])", "is": ["0xd33aaec801ec5550f6a6227881ed27b36bba87b4"]}
    found: ('0xd33aaec801ec5550f6a6227881ed27b36bba87b4',)
- [ok] p2-impl: proxy 0x84f1f02b runs this code
    {"storage": "0x84f1f02b228f577e884a1203694de8971220d92b", "slot": "0x0", "is": "0x000000000000000000000000dd250bc02d055539620986e72568bf43e789d3cf"}
    found: 0x000000000000000000000000dd250bc02d055539620986e72568bf43e789d3cf
- [ok] p2-owner: proxy 0x84f1f02b holds 1 in slot 3, as a set-up wallet
    {"storage": "0x84f1f02b228f577e884a1203694de8971220d92b", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] p2-owners: proxy 0x84f1f02b has its own owner
    {"call": "0x84f1f02b228f577e884a1203694de8971220d92b", "fn": "getOwners()(address[])", "is": ["0x39cf881a5b10519554f35fc2da6f58d402c4871f"]}
    found: ('0x39cf881a5b10519554f35fc2da6f58d402c4871f',)

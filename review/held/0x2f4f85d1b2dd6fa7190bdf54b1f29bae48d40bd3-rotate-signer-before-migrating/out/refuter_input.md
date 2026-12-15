# The author proposes: not-affected

This address is implementation code only: its initializers are disabled (slot 0 holds 0xff) and its owner, admin and address manager are zero, so no key is set or can be set here. The code is in use through the EIP-1967 proxy 0xcca294918af4849450a7a4f67c0b4c3e834bd457, which points at this address and has its own owner, admin and address manager; that proxy is the address to review.

# The author's checks, as run

- [ok] impl-init: the implementation's initializers are disabled (OpenZeppelin _initialized = 255), so it can never be initialized with an owner or keys
    {"storage": "0x2f4f85d1b2dd6fa7190bdf54b1f29bae48d40bd3", "slot": "0x0", "is": "0x00000000000000000000000000000000000000000000000000000000000000ff"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] impl-owner: the implementation has no owner
    {"call": "0x2f4f85d1b2dd6fa7190bdf54b1f29bae48d40bd3", "fn": "owner()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-admin: the implementation has no admin
    {"call": "0x2f4f85d1b2dd6fa7190bdf54b1f29bae48d40bd3", "fn": "admin()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-am: the implementation has no address manager set
    {"call": "0x2f4f85d1b2dd6fa7190bdf54b1f29bae48d40bd3", "fn": "addressManager()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-eth: the implementation holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2f4f85d1b2dd6fa7190bdf54b1f29bae48d40bd3"], "is": "0"}
    found: 0
- [ok] impl-taiko: the implementation holds no TAIKO
    {"call": "0x10dea67478c5f8c5e2d90e5e9b26dbe60c54d800", "fn": "balanceOf(address)(uint256)", "args": ["0x2f4f85d1b2dd6fa7190bdf54b1f29bae48d40bd3"], "is": "0"}
    found: 0
- [ok] proxy-slot: the EIP-1967 proxy 0xcca2...d457 runs this code
    {"storage": "0xcca294918af4849450a7a4f67c0b4c3e834bd457", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000002f4f85d1b2dd6fa7190bdf54b1f29bae48d40bd3"}
    found: 0x0000000000000000000000002f4f85d1b2dd6fa7190bdf54b1f29bae48d40bd3
- [ok] proxy-init: the proxy is initialized
    {"storage": "0xcca294918af4849450a7a4f67c0b4c3e834bd457", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] proxy-owner: the proxy has its own owner
    {"call": "0xcca294918af4849450a7a4f67c0b4c3e834bd457", "fn": "owner()(address)", "args": [], "is": "0x2b8e0f0f525dbe75633bbeeb1f377a80495d9546"}
    found: 0x2b8e0f0f525dbe75633bbeeb1f377a80495d9546
- [ok] proxy-admin: the proxy has its own admin
    {"call": "0xcca294918af4849450a7a4f67c0b4c3e834bd457", "fn": "admin()(address)", "args": [], "is": "0x1045d1dd8d5ee1a905c2b0b611f3141df04059c2"}
    found: 0x1045d1dd8d5ee1a905c2b0b611f3141df04059c2
- [ok] proxy-am: the proxy has its own address manager
    {"call": "0xcca294918af4849450a7a4f67c0b4c3e834bd457", "fn": "addressManager()(address)", "args": [], "is": "0x579f40d0be111b823962043702cabe6aaa290780"}
    found: 0x579f40d0be111b823962043702cabe6aaa290780

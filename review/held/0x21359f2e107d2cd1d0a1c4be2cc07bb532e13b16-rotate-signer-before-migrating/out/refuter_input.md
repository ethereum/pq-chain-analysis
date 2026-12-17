# The author proposes: not-affected

This address is the implementation of the MultisigIssuer code, locked at construction: its one-time initialize reverts, the initializer slot holds the spent maximum, no owner set is stored here (reading the owner list panics on the empty list), and its signature threshold reads 0. The code's live copy is 0x9169942befcea98d355aebbdfda9d6d1f532da7e, a minimal proxy that delegates to this address and holds the configured state (an owner set of three addresses at threshold two, read through the proxy). The notice about rotating a signer key before that key's account takes real code belongs to the proxy, which the reader adds as its own row.

# The author's checks, as run

- [ok] ctor-lock: this code's constructor calls the one-time-initialization lock at deployment, the way an implementation is locked
    {"source": "0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16", "file": "project/contracts/multisigs/factory/MultisigIssuer.sol", "lines": [23, 26], "has": "_disableInitializers();"}
    found: project/contracts/multisigs/factory/MultisigIssuer.sol lines 23-26: /// @custom:oz-upgrades-unsafe-allow constructor constructor() { _disableInitializers(); }
- [ok] init-locked: the one-time-initialization slot at this address holds the maximum version, the lock the constructor set
    {"storage": "0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0xffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] init-reverts: a call of the one-time initialize reverts at this address (InvalidInitialization): the intended configuration path is spent
    {"call": "0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16", "fn": "initialize(address[],uint256,address,address,address)", "args": [["0x0000000000000000000000000000000000000001"], "1", "0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000001"], "reverts_with": "0xf92ee8a9"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf92ee8a9'})
- [ok] owners-empty: reading the owner list at this address panics on the empty list: no owner set is stored here
    {"call": "0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16", "fn": "getOwners()(address[])", "reverts_with": "0x4e487b71"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: out-of-bounds access of an array or bytesN', 'data': '0x4e487b71000000000000000000000000000000000000000000)
- [ok] threshold-zero: the signature threshold reads 0 at this address, the default of the address's construction state
    {"call": "0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16", "fn": "getThreshold()(uint256)", "is": "0"}
    found: 0
- [ok] clone-delegates: the family's other address is a minimal proxy whose 45-byte code names this address as its delegate target
    {"bytecode": "0x9169942befcea98d355aebbdfda9d6d1f532da7e", "has": "21359f2e107d2cd1d0a1c4be2cc07bb532e13b16"}
    found: present in 45 bytes
- [ok] clone-owners: the configured owner set of three addresses reads through the minimal proxy, so the live state sits there
    {"call": "0x9169942befcea98d355aebbdfda9d6d1f532da7e", "fn": "getOwners()(address[])", "is": ["0x0346d6d0b6c5cbf35c6eb3b37684366974dcf4aa", "0x21103289e2ba37e27c110303963454bfd057cff1", "0x4fc62805c39ea44086fd8a06954efec6ffceb340"]}
    found: ('0x0346d6d0b6c5cbf35c6eb3b37684366974dcf4aa', '0x21103289e2ba37e27c110303963454bfd057cff1', '0x4fc62805c39ea44086fd8a06954efec6ffceb340')
- [ok] clone-threshold: the signature threshold reads two through the minimal proxy
    {"call": "0x9169942befcea98d355aebbdfda9d6d1f532da7e", "fn": "getThreshold()(uint256)", "is": "2"}
    found: 2
- [ok] impl-eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16"], "is": "0"}
    found: 0

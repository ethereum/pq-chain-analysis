# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ensuro forwarder refuses executors whose accounts move to real code

Contract: ERC2771ForwarderAccount 0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9 · project ensuro
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x101deab893c3eef3e705e771edc2a0245addec73#code)

Why this severity: Dormant; breaks only if an executor moves to real code, and the managing Safe can register a new executor first.

What happens: This Ensuro account forwards a call to an executor's registered lending target in that executor's name, when the executor signs with ECDSA. An executor whose account moves to real code is refused; an EIP-7702 delegation keeps working. It is dormant: the target now trusts another forwarder.

What the team can do: If this forwarder is used again, have the Safe add a new executor before an executor's account moves to real code.

Evidence:
- [_isAuthorized](https://etherscan.io/address/0x101deab893c3eef3e705e771edc2a0245addec73#code) accepts a user operation only if the ECDSA signer is the named executor with that target registered.
- [addExecutor](https://etherscan.io/address/0x101deab893c3eef3e705e771edc2a0245addec73#code) sets an executor's target; on this proxy only a 3-of-4 Safe holds the role to run it, with an 18-hour delay.
- The [lending target](https://etherscan.io/address/0x5fe11f30647899dca35f9f2f62b8c51856ae33e6#readProxyContract) trusts another forwarder at the block; this account may not call its forward functions.

# Sentences of What happens

- what-1: This Ensuro account forwards a call to an executor's registered lending target in that executor's name, when the executor signs with ECDSA.  (checks: ecdsa, auth, forward, team, reg1, reg5)
- what-2: An executor whose account moves to real code is refused; an EIP-7702 delegation keeps working.  (checks: ecdsa, auth)
- what-3: It is dormant: the target now trusts another forwarder.  (checks: tf-old, tf, fwd-role)

# Other parts and their checks

- evidence-1: checks ecdsa, auth, validate
- evidence-2: checks add, gate, am, role, unauth, holder, safe
- evidence-3: checks tf, fwd-role
- justification: checks ecdsa, auth, add, gate, role, holder, safe, tf, fwd-role
- action: checks add, gate, role, holder, safe, safe-owners, safe-live, safe-admin, safe-upg, tgt-upg
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "ensuro"}

# The author's checks, as run

- [ok] ecdsa: the signer of the user operation is recovered with ECDSA only
    {"source": "0x101deab893c3eef3e705e771edc2a0245addec73", "file": "contracts/ERC2771ForwarderAccount.sol", "line": 84, "has": "return ECDSA.recover(hash, userop.signature);"}
    found: contracts/ERC2771ForwarderAccount.sol lines 84-84: return ECDSA.recover(hash, userop.signature);
- [ok] auth: the recovered signer must be the named executor and have the called target registered
    {"source": "0x101deab893c3eef3e705e771edc2a0245addec73", "file": "contracts/ERC2771ForwarderAccount.sol", "line": 113, "has": "return signer == expectedSigner && $.targets[signer] == ERC2771Context(target);"}
    found: contracts/ERC2771ForwarderAccount.sol lines 113-113: return signer == expectedSigner && $.targets[signer] == ERC2771Context(target);
- [ok] validate: validation fails when the recovered signer is not authorized
    {"source": "0x101deab893c3eef3e705e771edc2a0245addec73", "file": "contracts/ERC2771ForwarderAccount.sol", "lines": [143, 146], "has": "return SIG_VALIDATION_FAILED;"}
    found: contracts/ERC2771ForwarderAccount.sol lines 143-146: address signer = _getSigner(userOp, userOpHash); if (!_isAuthorized(signer, expectedSigner, call.target)) { return SIG_V
- [ok] forward: the call goes to the target with the executor appended as its ERC-2771 sender
    {"source": "0x101deab893c3eef3e705e771edc2a0245addec73", "file": "contracts/ERC2771ForwarderAccount.sol", "line": 166, "has": "Address.functionCallWithValue(call.target, abi.encodePacked(call.data, expectedSigner), call.value);"}
    found: contracts/ERC2771ForwarderAccount.sol lines 166-166: Address.functionCallWithValue(call.target, abi.encodePacked(call.data, expectedSigner), call.value);
- [ok] add: addExecutor and removeExecutor set or clear an executor's target
    {"source": "0x101deab893c3eef3e705e771edc2a0245addec73", "file": "contracts/ERC2771ForwarderAccount.sol", "lines": [121, 135], "has": "function addExecutor(address executor, ERC2771Context target) external {"}
    found: contracts/ERC2771ForwarderAccount.sol lines 121-135: function addExecutor(address executor, ERC2771Context target) external { ERC2771ForwarderAccountStorage storage $ = _get
- [ok] gate: the proxy asks its access manager before running any function not on its pass-through list
    {"source": "0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9", "file": "contracts/AccessManagedProxyBase.sol", "line": 65, "has": "(immediate, ) = ACCESS_MANAGER().canCall(msg.sender, address(this), selector);"}
    found: contracts/AccessManagedProxyBase.sol lines 65-65: (immediate, ) = ACCESS_MANAGER().canCall(msg.sender, address(this), selector);
- [ok] am: the proxy's access manager is set
    {"call": "0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9", "fn": "ACCESS_MANAGER()(address)", "is": "0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4"}
    found: 0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4
- [ok] role: addExecutor on this proxy needs a restricted role, not the public one
    {"call": "0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4", "fn": "getTargetFunctionRole(address,bytes4)(uint64)", "args": ["0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9", "0x6267e759"], "is": "10132117073579952576"}
    found: 10132117073579952576
- [ok] unauth: an address without the role cannot add an executor
    {"call": "0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9", "fn": "addExecutor(address,address)()", "args": ["0x000000000000000000000000000000000000dEaD", "0x000000000000000000000000000000000000dEaD"], "from": "0x000000000000000000000000000000000000dEaD", "reverts_with": "0x068ca9d8000000000000000000000000000000000000000000000000000000000000dead"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x068ca9d8000000000000000000000000000000000000000000000000000000000000dead'})
- [ok] team: the verified source names Ensuro as its author
    {"source": "0x101deab893c3eef3e705e771edc2a0245addec73", "file": "contracts/ERC2771ForwarderAccount.sol", "line": 26, "has": "@author Ensuro"}
    found: contracts/ERC2771ForwarderAccount.sol lines 26-26: * @author Ensuro
- [ok] holder: the Safe holds the role that gates addExecutor, with an 18-hour execution delay
    {"call": "0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4", "fn": "hasRole(uint64,address)(bool,uint32)", "args": ["10132117073579952576", "0xb809c75914c62da604b1f6f1c4300bac91797aa1"], "is": [true, 64800]}
    found: True, 64800
- [ok] former: the other account granted that role no longer holds it
    {"call": "0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4", "fn": "hasRole(uint64,address)(bool,uint32)", "args": ["10132117073579952576", "0x3385a4dcfec931dcfd185616b1323abf7120674b"], "is": [false, 0]}
    found: False, 0
- [ok] safe: the role holder is a Safe 1.4.1
    {"call": "0xb809c75914c62da604b1f6f1c4300bac91797aa1", "fn": "VERSION()(string)", "is": "1.4.1"}
    found: 1.4.1
- [ok] safe-owners: the Safe needs 3 owner signatures
    {"call": "0xb809c75914c62da604b1f6f1c4300bac91797aa1", "fn": "getThreshold()(uint256)", "is": "3"}
    found: 3
- [ok] safe-live: the Safe has executed 45 transactions
    {"call": "0xb809c75914c62da604b1f6f1c4300bac91797aa1", "fn": "nonce()(uint256)", "is": "45"}
    found: 45
- [ok] reg1: executor 0x4f7f106b88688b0808ed3cc15aa88e3966856f44 is registered with the lending target
    {"storage": "0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9", "slot": "0x463c3eb637a0e174a689939257f2300db6c2aa281e2ef1f37f75065390acf54a", "is": "0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6"}
    found: 0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6
- [ok] eoa1: executor 0x4f7f106b88688b0808ed3cc15aa88e3966856f44 has no code
    {"code": "0x4f7f106b88688b0808ed3cc15aa88e3966856f44", "is": "empty"}
    found: empty, 0 bytes
- [ok] reg2: executor 0x5cfe7c8da0ed3842eeea0db8ae4410cb6d17281f is registered with the lending target
    {"storage": "0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9", "slot": "0x64f8c68f3ed3cef5b27e41a0c565ee03635bef8d0925892b86b613a37eb16b22", "is": "0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6"}
    found: 0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6
- [ok] eoa2: executor 0x5cfe7c8da0ed3842eeea0db8ae4410cb6d17281f has no code
    {"code": "0x5cfe7c8da0ed3842eeea0db8ae4410cb6d17281f", "is": "empty"}
    found: empty, 0 bytes
- [ok] reg3: executor 0xaddb2bd553dfe42903066ed770bfa366ef03af5e is registered with the lending target
    {"storage": "0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9", "slot": "0xf5bfbe2d1fb6137a4d3ad74555ec99b6099911d8aea03c63f26c6ab3abcdf1cc", "is": "0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6"}
    found: 0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6
- [ok] eoa3: executor 0xaddb2bd553dfe42903066ed770bfa366ef03af5e has no code
    {"code": "0xaddb2bd553dfe42903066ed770bfa366ef03af5e", "is": "empty"}
    found: empty, 0 bytes
- [ok] reg4: executor 0x8d1ad53a4c554eea3dcb1f7e9b3c85ab41cbaca5 is registered with the lending target
    {"storage": "0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9", "slot": "0x6901342981acc6a0c5a0e48dc521efab26424c7da24ddcb0f4bfb09fd80f0a88", "is": "0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6"}
    found: 0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6
- [ok] eoa4: executor 0x8d1ad53a4c554eea3dcb1f7e9b3c85ab41cbaca5 has no code
    {"code": "0x8d1ad53a4c554eea3dcb1f7e9b3c85ab41cbaca5", "is": "empty"}
    found: empty, 0 bytes
- [ok] reg5: executor 0x3ca2c6c83d0e0146bc8a879112b87e5ac479dd53 is registered with the lending target
    {"storage": "0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9", "slot": "0x86c7aa54558118e024021fb495a62c2520dc9cef0a5ef61fcbf3feb167d266ff", "is": "0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6"}
    found: 0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6
- [ok] eoa5: executor 0x3ca2c6c83d0e0146bc8a879112b87e5ac479dd53 has no code
    {"code": "0x3ca2c6c83d0e0146bc8a879112b87e5ac479dd53", "is": "empty"}
    found: empty, 0 bytes
- [ok] tf-old: the lending target trusted this account as its forwarder when the executors were added
    {"call": "0x5fe11f30647899dca35f9f2f62b8c51856ae33e6", "fn": "isTrustedForwarder(address)(bool)", "args": ["0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9"], "is": true, "at": 24821351}
    found: True
- [ok] tf: at the block the lending target trusts another forwarder
    {"call": "0x5fe11f30647899dca35f9f2f62b8c51856ae33e6", "fn": "trustedForwarder()(address)", "is": "0x7529abff0f8665a4e7fcd532d0f528090435d10e"}
    found: 0x7529abff0f8665a4e7fcd532d0f528090435d10e
- [ok] fwd-role: this account may not call the target's forwardNewPolicy at the block
    {"call": "0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4", "fn": "canCall(address,address,bytes4)(bool,uint32)", "args": ["0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9", "0x5fe11f30647899dca35f9f2f62b8c51856ae33e6", "0x33bded3c"], "is": [false, 0]}
    found: False, 0
- [ok] direct1: an executor may not call forwardNewPolicy on the target directly
    {"call": "0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4", "fn": "canCall(address,address,bytes4)(bool,uint32)", "args": ["0x4f7f106b88688b0808ed3cc15aa88e3966856f44", "0x5fe11f30647899dca35f9f2f62b8c51856ae33e6", "0x33bded3c"], "is": [false, 0]}
    found: False, 0
- [ok] direct5: an executor may not call forwardNewPolicy on the target directly
    {"call": "0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4", "fn": "canCall(address,address,bytes4)(bool,uint32)", "args": ["0x3ca2c6c83d0e0146bc8a879112b87e5ac479dd53", "0x5fe11f30647899dca35f9f2f62b8c51856ae33e6", "0x33bded3c"], "is": [false, 0]}
    found: False, 0
- [ok] safe-admin: the Safe holds the access manager's admin role, which grants roles, with a 4-day delay
    {"call": "0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4", "fn": "hasRole(uint64,address)(bool,uint32)", "args": ["0", "0xb809c75914c62da604b1f6f1c4300bac91797aa1"], "is": [true, 345600]}
    found: True, 345600
- [ok] safe-upg: the Safe holds the role that upgrades this account and the target
    {"call": "0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4", "fn": "hasRole(uint64,address)(bool,uint32)", "args": ["1024083993081396914", "0xb809c75914c62da604b1f6f1c4300bac91797aa1"], "is": [true, 345600]}
    found: True, 345600
- [ok] tgt-upg: upgrading the target needs that role
    {"call": "0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4", "fn": "getTargetFunctionRole(address,bytes4)(uint64)", "args": ["0x5fe11f30647899dca35f9f2f62b8c51856ae33e6", "0x4f1ef286"], "is": "1024083993081396914"}
    found: 1024083993081396914

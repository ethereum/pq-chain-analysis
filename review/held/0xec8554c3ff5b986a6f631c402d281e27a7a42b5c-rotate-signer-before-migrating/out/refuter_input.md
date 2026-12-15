# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Name registrar stops taking orders if its order signer moves to real code

Contract: IDRegistrar 0xec8554c3ff5b986a6f631c402d281e27a7a42b5c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8#code)

Why this severity: Breaks only if the order signer moves to real code; the admin can set a new signer first.

What happens: This registrar sells eth.xid names. At the block it registers them only with orders signed by one stored key, checked with ECDSA. If that key's account moves to real code, registration stops until the admin sets a new signer or reopens unsigned registration. An EIP-7702 delegation keeps working.

What the team can do: Set a new order signer with setOrderSigner before moving the current signer's account to real code.

Evidence:
- [registerWithOrder](https://etherscan.io/address/0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8#code) recovers the order signature with ECDSA and compares it with the stored order signer.
- [setOrderSigner](https://etherscan.io/address/0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8#code) lets the [admin](https://etherscan.io/address/0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef) replace that key; unsigned registration is switched off.

# Sentences of What happens

- what-1: This registrar sells eth.xid names. At the block it registers them only with orders signed by one stored key, checked with ECDSA.  (checks: label, ecdsa, onlyorder, flag, signer, paused)
- what-2: If that key's account moves to real code, registration stops until the admin sets a new signer or reopens unsigned registration. An EIP-7702 delegation keeps working.  (checks: ecdsa, setter, flagsetter, admin)

# Other parts and their checks

- evidence-1: checks ecdsa, signer
- evidence-2: checks setter, admin, flag, onlyorder
- justification: checks ecdsa, setter, admin
- action: checks setter, admin, admincode
- whose (operator): checks totalbal, ownerwd, tokenbal
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: registerWithOrder recovers the order signature with ECDSA and requires the stored order signer
    {"source": "0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8", "file": "src/IDRegistrar.sol", "line": 623, "has": "if (ECDSA.recover(digest, signature) != orderSigner) revert InvalidOrderSignature();"}
    found: src/IDRegistrar.sol lines 623-623: if (ECDSA.recover(digest, signature) != orderSigner) revert InvalidOrderSignature();
- [ok] onlyorder: the unsigned register path reverts while registerOnlyWithOrder is set
    {"source": "0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8", "file": "src/IDRegistrar.sol", "line": 486, "has": "if (registerOnlyWithOrder) revert RegisterDisabled();"}
    found: src/IDRegistrar.sol lines 486-486: if (registerOnlyWithOrder) revert RegisterDisabled();
- [ok] flag: at the block only signed orders register names
    {"call": "0xec8554c3ff5b986a6f631c402d281e27a7a42b5c", "fn": "registerOnlyWithOrder()(bool)", "is": true}
    found: True
- [ok] paused: the registrar is not paused at the block
    {"call": "0xec8554c3ff5b986a6f631c402d281e27a7a42b5c", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] label: names are registered under eth.xid
    {"call": "0xec8554c3ff5b986a6f631c402d281e27a7a42b5c", "fn": "parentLabel()(string)", "is": "eth.xid"}
    found: eth.xid
- [ok] signer: the stored order signer at the block
    {"call": "0xec8554c3ff5b986a6f631c402d281e27a7a42b5c", "fn": "orderSigner()(address)", "is": "0xace8a67561465cddf3c0ccc6475e56c428362f7e"}
    found: 0xace8a67561465cddf3c0ccc6475e56c428362f7e
- [ok] signercode: the order signer has no code at the block
    {"code": "0xace8a67561465cddf3c0ccc6475e56c428362f7e", "is": "empty"}
    found: empty, 0 bytes
- [ok] setter: the admin role can replace the order signer
    {"source": "0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8", "file": "src/IDRegistrar.sol", "lines": [378, 381], "has": "function setOrderSigner(address _orderSigner) public onlyRole(DEFAULT_ADMIN_ROLE) {"}
    found: src/IDRegistrar.sol lines 378-381: function setOrderSigner(address _orderSigner) public onlyRole(DEFAULT_ADMIN_ROLE) { address oldSigner = orderSigner; ord
- [ok] flagsetter: the admin role can reopen unsigned registration
    {"source": "0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8", "file": "src/IDRegistrar.sol", "lines": [388, 390], "has": "function setRegisterOnlyWithOrder(bool _registerOnlyWithOrder) public onlyRole(DEFAULT_ADMIN_ROLE) {"}
    found: src/IDRegistrar.sol lines 388-390: function setRegisterOnlyWithOrder(bool _registerOnlyWithOrder) public onlyRole(DEFAULT_ADMIN_ROLE) { registerOnlyWithOrd
- [ok] admin: 0xf8e0...b4ef holds the default admin role at the block
    {"call": "0xec8554c3ff5b986a6f631c402d281e27a7a42b5c", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef"], "is": true}
    found: True
- [ok] adminlive: the admin account has sent transactions
    {"nonce": "0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef", "min": 173}
    found: 173
- [ok] totalbal: no referrer balance is owed at the block
    {"call": "0xec8554c3ff5b986a6f631c402d281e27a7a42b5c", "fn": "totalBalance()(uint256)", "is": 0}
    found: 0
- [ok] ownerwd: the admin withdraws what is not owed to referrers
    {"source": "0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8", "file": "src/IDRegistrar.sol", "line": 357, "has": "function withdrawOwnerBalance(uint256 amount) external onlyRole(DEFAULT_ADMIN_ROLE) {"}
    found: src/IDRegistrar.sol lines 357-357: function withdrawOwnerBalance(uint256 amount) external onlyRole(DEFAULT_ADMIN_ROLE) {
- [ok] tokenbal: the registrar holds 3.499516 of its payment token
    {"call": "0x97ce28f5f432eb442020aab045a979920d2162b6", "fn": "balanceOf(address)(uint256)", "args": ["0xec8554c3ff5b986a6f631c402d281e27a7a42b5c"], "is": 3499516}
    found: 3499516
- [ok] tokenname: the payment token is named Mock USDC
    {"call": "0x97ce28f5f432eb442020aab045a979920d2162b6", "fn": "name()(string)", "is": "Mock USDC"}
    found: Mock USDC
- [ok] paytoken: the payment token stored by the registrar
    {"storage": "0xec8554c3ff5b986a6f631c402d281e27a7a42b5c", "slot": 7, "is": "0x00000000000000000000000097ce28f5f432eb442020aab045a979920d2162b6"}
    found: 0x00000000000000000000000097ce28f5f432eb442020aab045a979920d2162b6
- [ok] admincode: the admin is an account with no code
    {"code": "0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef", "is": "empty"}
    found: empty, 0 bytes

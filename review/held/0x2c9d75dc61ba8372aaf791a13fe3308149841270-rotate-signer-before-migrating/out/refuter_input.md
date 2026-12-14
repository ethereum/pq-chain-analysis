# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Claim-signing operator keys must rotate before their accounts take real code

Contract: ReferralFeeVaultUpgradeable 0x2c9d75dc61ba8372aaf791a13fe3308149841270
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x22ac91ba36eec6cf53a026b263bc48034f7eada1#code)

Why this severity: Nothing breaks unless an operator moves its account to real code, and the admin can replace that key before it does.

What happens: The vault pays a claim only against an operator's ECDSA signature. An operator whose account takes real code stops counting, so its claims fail; another operator can sign them, or the admin can replace the key. Operator accounts are listed, it is not paused, and no balance is credited yet.

What the team can do: Replace any operator key with setOperators before moving that operator's account to real code.

Evidence:
- [ClaimValidator](https://eth.blockscout.com/address/0x22ac91ba36eec6cf53a026b263bc48034f7eada1?tab=contract) recovers each claim signature with ECDSA and accepts only an operator on its list; the code has no ERC-1271 check.
- [setOperators](https://eth.blockscout.com/address/0x22ac91ba36eec6cf53a026b263bc48034f7eada1?tab=contract) needs the default admin role, held by a 2-of-3 Safe that also owns the proxy's upgrade admin.
- [The vault](https://eth.blockscout.com/address/0x2c9d75dc61ba8372aaf791a13fe3308149841270?tab=contract) lists three operator accounts with no code (three read), is not paused, and has credited nothing.

# Sentences of What happens

- what-1: The vault pays a claim only against an operator's ECDSA signature.  (checks: claim, ecdsa, ecrecover)
- what-2: An operator whose account takes real code stops counting, so its claims fail; another operator can sign them, or the admin can replace the key.  (checks: ecdsa, setter, admin-has)
- what-3: Operator accounts are listed, it is not paused, and no balance is credited yet.  (checks: op0, op1, op2, paused, reg, credit-src)

# Other parts and their checks

- evidence-1: checks claim, ecdsa, ecrecover, no1271
- evidence-2: checks setter, admin-has, safe, safe-threshold, owners, padm-owner
- evidence-3: checks impl, init, op0, op1, op2, opcode0, opcode1, opcode2, paused, reg
- justification: checks ecdsa, setter, admin-has
- action: checks setter, admin-has, safe-threshold
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] impl: the proxy's implementation slot holds the ReferralFeeVaultUpgradeable implementation
    {"storage": "0x2c9d75dc61ba8372aaf791a13fe3308149841270", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x22ac91ba36eec6cf53a026b263bc48034f7eada1"}
    found: 0x00000000000000000000000022ac91ba36eec6cf53a026b263bc48034f7eada1
- [ok] init: the proxy's initializer has run: its Initializable slot is at version 1
    {"storage": "0x2c9d75dc61ba8372aaf791a13fe3308149841270", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] claim: claim validates the operator signature before it pays anything
    {"source": "0x22ac91ba36eec6cf53a026b263bc48034f7eada1", "file": "src/vaults/ReferralFeeVaultUpgradeable.sol", "lines": [178, 185], "has": "ClaimValidator.validateWithDeadline("}
    found: src/vaults/ReferralFeeVaultUpgradeable.sol lines 178-185: function claim(ClaimInfo calldata claimInfo, uint256 deadline, bytes calldata signature) external nonReentrant whenNotPa
- [ok] ecdsa: the recovered address must be on the stored operator list
    {"source": "0x22ac91ba36eec6cf53a026b263bc48034f7eada1", "file": "src/vaults/libraries/ClaimValidator.sol", "line": 211, "has": "if (!operators[ECDSA.recover(digest, signature)]) {"}
    found: src/vaults/libraries/ClaimValidator.sol lines 211-211: if (!operators[ECDSA.recover(digest, signature)]) {
- [ok] ecrecover: the signature is recovered with the ecrecover precompile
    {"source": "0x22ac91ba36eec6cf53a026b263bc48034f7eada1", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "line": 148, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 148-148: address signer = ecrecover(hash, v, r, s);
- [ok] no1271: the final ERC-1271 selector is not in the runtime code
    {"selector": "0x22ac91ba36eec6cf53a026b263bc48034f7eada1", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271-legacy: the legacy ERC-1271 selector is not in the runtime code either
    {"selector": "0x22ac91ba36eec6cf53a026b263bc48034f7eada1", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] setter: setOperators writes the operator list and only the default admin role can call it
    {"source": "0x22ac91ba36eec6cf53a026b263bc48034f7eada1", "file": "src/vaults/ReferralFeeVaultUpgradeable.sol", "line": 280, "has": "function setOperators(address[] calldata operators, bool isValid) external onlyRole(DEFAULT_ADMIN_ROLE)"}
    found: src/vaults/ReferralFeeVaultUpgradeable.sol lines 280-280: function setOperators(address[] calldata operators, bool isValid) external onlyRole(DEFAULT_ADMIN_ROLE) {
- [ok] admin-has: the default admin role is held by the Safe that owns the upgrade admin
    {"call": "0x2c9d75dc61ba8372aaf791a13fe3308149841270", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xe3dab53d685b347fa68d97c589160abb57bd64e4"], "is": true}
    found: True
- [ok] safe: the default admin role holder is a Safe of version 1.4.1
    {"call": "0xe3dab53d685b347fa68d97c589160abb57bd64e4", "fn": "VERSION()(string)", "is": "1.4.1"}
    found: 1.4.1
- [ok] safe-threshold: the Safe executes a call only with two of its owners
    {"call": "0xe3dab53d685b347fa68d97c589160abb57bd64e4", "fn": "getThreshold()(uint256)", "is": 2}
    found: 2
- [ok] owners: the Safe's three owners
    {"call": "0xe3dab53d685b347fa68d97c589160abb57bd64e4", "fn": "getOwners()(address[])", "is": ["0xdc6203d29f8c067fc6639cbacaa8908a6e0172f5", "0x68b58d316d12dcc61d83e77f7224dbfcb313ede7", "0xa388dd6b53bf5b5201c0d8c66ded45503f15c4ed"]}
    found: ('0xdc6203d29f8c067fc6639cbacaa8908a6e0172f5', '0x68b58d316d12dcc61d83e77f7224dbfcb313ede7', '0xa388dd6b53bf5b5201c0d8c66ded45503f15c4ed')
- [ok] padm-owner: the proxy's upgrade admin is owned by the same Safe
    {"call": "0x8295421a1223cc346bcb24cf15f0ee2750ad228e", "fn": "owner()(address)", "is": "0xe3dab53d685b347fa68d97c589160abb57bd64e4"}
    found: 0xe3dab53d685b347fa68d97c589160abb57bd64e4
- [ok] paused: the vault is not paused
    {"call": "0x2c9d75dc61ba8372aaf791a13fe3308149841270", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] op0: the first operator account is listed
    {"call": "0x2c9d75dc61ba8372aaf791a13fe3308149841270", "fn": "isOperator(address)(bool)", "args": ["0xc8ff439b14157aa2c049873cc5037bf04782248a"], "is": true}
    found: True
- [ok] op1: the second operator account is listed
    {"call": "0x2c9d75dc61ba8372aaf791a13fe3308149841270", "fn": "isOperator(address)(bool)", "args": ["0x8f7c75702b1de36b621a11a8730e89d2773a21cb"], "is": true}
    found: True
- [ok] op2: the third operator account is listed
    {"call": "0x2c9d75dc61ba8372aaf791a13fe3308149841270", "fn": "isOperator(address)(bool)", "args": ["0x37631a1ab9c6c8faff605d01673b460e6b618988"], "is": true}
    found: True
- [ok] opcode0: the first operator account has no code
    {"code": "0xc8ff439b14157aa2c049873cc5037bf04782248a", "is": "empty"}
    found: empty, 0 bytes
- [ok] opcode1: the second operator account has no code
    {"code": "0x8f7c75702b1de36b621a11a8730e89d2773a21cb", "is": "empty"}
    found: empty, 0 bytes
- [ok] opcode2: the third operator account has no code
    {"code": "0x37631a1ab9c6c8faff605d01673b460e6b618988", "is": "empty"}
    found: empty, 0 bytes
- [ok] reg: no token has ever been credited: the registered token list is empty
    {"call": "0x2c9d75dc61ba8372aaf791a13fe3308149841270", "fn": "getRegisteredTokens()(address[])", "is": []}
    found: ()
- [ok] credit-src: a token is added to the registered list when a balance is first credited
    {"source": "0x22ac91ba36eec6cf53a026b263bc48034f7eada1", "file": "src/vaults/ReferralFeeVaultUpgradeable.sol", "lines": [119, 122], "has": "_registeredTokens.push(token);"}
    found: src/vaults/ReferralFeeVaultUpgradeable.sol lines 119-122: if (!_registeredTokensLookup[token]) { _registeredTokensLookup[token] = true; _registeredTokens.push(token); }
- [ok] claim-bal: a claim needs a positive credited balance for its uuid and token
    {"source": "0x22ac91ba36eec6cf53a026b263bc48034f7eada1", "file": "src/vaults/libraries/ClaimValidator.sol", "lines": [189, 200], "has": "revert InsufficientBalance(balance, claimInfo.amount);"}
    found: src/vaults/libraries/ClaimValidator.sol lines 189-200: if (claimInfo.amount == 0) { revert ZeroAmount(); } if (claimInfo.recipient == address(0)) { revert ZeroAddress(); } uin
- [ok] rescue: the default admin can move a credited balance with rescueBalance
    {"source": "0x22ac91ba36eec6cf53a026b263bc48034f7eada1", "file": "src/vaults/ReferralFeeVaultUpgradeable.sol", "lines": [357, 361], "has": "function rescueBalance(uint256 uuid, address token, uint256 amount, address recipient)"}
    found: src/vaults/ReferralFeeVaultUpgradeable.sol lines 357-361: function rescueBalance(uint256 uuid, address token, uint256 amount, address recipient) external nonReentrant onlyRole(DE
- [ok] credit-role: updateBalances credits balances and only the exchange role can call it
    {"source": "0x22ac91ba36eec6cf53a026b263bc48034f7eada1", "file": "src/vaults/ReferralFeeVaultUpgradeable.sol", "line": 93, "has": "function updateBalances(UpdateInfo[] calldata updates) external whenNotPaused onlyRole(EXCHANGE_ROLE) {"}
    found: src/vaults/ReferralFeeVaultUpgradeable.sol lines 93-93: function updateBalances(UpdateInfo[] calldata updates) external whenNotPaused onlyRole(EXCHANGE_ROLE) {
- [ok] exchange: the exchange role is held at the block
    {"call": "0x2c9d75dc61ba8372aaf791a13fe3308149841270", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x28d62fc77014de57a1bbaa8212ff0979fa61ab00d377b4b8d9762048fb419961", "0x8d731ae4a51f854a609663fb63d341ac40499112"], "is": true}
    found: True
- [ok] excode: the exchange role holder is a contract
    {"code": "0x8d731ae4a51f854a609663fb63d341ac40499112", "is": "contract"}
    found: contract, 1,114 bytes

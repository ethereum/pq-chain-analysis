# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token sale refuses signed purchases if its validator key takes real code

Contract: ALPHA_IDO 0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xd92b8467f5a9053bc98683731680a94e4231991d#code)

Why this severity: Nothing breaks unless the validator's account takes real code, and the operator can replace that key first.

What happens: Signed purchases need an ECDSA signature from a stored validator key that the operator can replace. Its sale windows closed in July 2025, and the operator can reopen them. If the validator's account takes real code, signed purchases fail until the key is replaced; an EIP-7702 delegation still works.

What the team can do: Set a new validator key with setSignatureValidator before the current validator's account moves to real code.

Evidence:
- [verifySignature](https://etherscan.io/address/0xd92b8467f5a9053bc98683731680a94e4231991d#code) recovers the buyer's signature with ECDSA and compares it with the stored signatureValidator.
- [setSignatureValidator](https://etherscan.io/address/0xd92b8467f5a9053bc98683731680a94e4231991d#code) lets the [operator](https://etherscan.io/address/0xbedc6b8863ced24568967cdb08460fceefb5c4ae) set a new validator key.

# Sentences of What happens

- what-1: Signed purchases need an ECDSA signature from a stored validator key that the operator can replace.  (checks: recover, compare, gate, gateon, validator, setter, opmod, operator)
- what-2: Its sale windows closed in July 2025, and the operator can reopen them.  (checks: saleend, preend, saleperiod, preperiod, opmod, operator)
- what-3: If the validator's account takes real code, signed purchases fail until the key is replaced; an EIP-7702 delegation still works.  (checks: recover, compare, validatorcode)

# Other parts and their checks

- evidence-1: checks recover, compare, ecrecover
- evidence-2: checks setter, opmod, operator
- justification: checks recover, compare, setter, opmod, operator, operatornonce
- action: checks setter, opmod, operator
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the purchase signature is recovered with ECDSA
    {"source": "0xd92b8467f5a9053bc98683731680a94e4231991d", "file": "innmind/idoAlphaProdProxy.sol", "line": 2144, "has": "address signer = hash.toEthSignedMessageHash().recover(signature);"}
    found: innmind/idoAlphaProdProxy.sol lines 2144-2144: address signer = hash.toEthSignedMessageHash().recover(signature);
- [ok] compare: the recovered address must equal the stored validator key
    {"source": "0xd92b8467f5a9053bc98683731680a94e4231991d", "file": "innmind/idoAlphaProdProxy.sol", "line": 2145, "has": "return (signer == signatureValidator);"}
    found: innmind/idoAlphaProdProxy.sol lines 2145-2145: return (signer == signatureValidator);
- [ok] ecrecover: the ECDSA library recovers with the ecrecover precompile and has no ERC-1271 branch
    {"source": "0xd92b8467f5a9053bc98683731680a94e4231991d", "file": "innmind/idoAlphaProdProxy.sol", "line": 786, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: innmind/idoAlphaProdProxy.sol lines 786-786: address signer = ecrecover(hash, v, r, s);
- [ok] gate: purchases require the validator's signature while the check is enabled
    {"source": "0xd92b8467f5a9053bc98683731680a94e4231991d", "file": "innmind/idoAlphaProdProxy.sol", "line": 1211, "has": "if (signatureCheckEnabled) {"}
    found: innmind/idoAlphaProdProxy.sol lines 1211-1211: if (signatureCheckEnabled) {
- [ok] gateon: the signature check is enabled at the block
    {"call": "0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb", "fn": "signatureCheckEnabled()(bool)", "is": true}
    found: True
- [ok] validator: the stored validator key at the block
    {"call": "0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb", "fn": "signatureValidator()(address)", "is": "0x43cdccca6b24f45a8b52512b83dc1a4208f16671"}
    found: 0x43cdccca6b24f45a8b52512b83dc1a4208f16671
- [ok] validatorcode: the validator account has no code at the block, so its signatures count today
    {"code": "0x43cdccca6b24f45a8b52512b83dc1a4208f16671", "is": "empty"}
    found: empty, 0 bytes
- [ok] setter: setSignatureValidator stores a new validator key, callable by the operator
    {"source": "0xd92b8467f5a9053bc98683731680a94e4231991d", "file": "innmind/idoAlphaProdProxy.sol", "lines": [1416, 1420], "has": "signatureValidator = newValidator;"}
    found: innmind/idoAlphaProdProxy.sol lines 1416-1420: function setSignatureValidator(address newValidator) external onlyOperator { require(newValidator != address(0), "Zero a
- [ok] opmod: onlyOperator admits only the stored operator address
    {"source": "0xd92b8467f5a9053bc98683731680a94e4231991d", "file": "innmind/idoAlphaProdProxy.sol", "line": 1120, "has": "if (_msgSender() != operatorAddress) {"}
    found: innmind/idoAlphaProdProxy.sol lines 1120-1120: if (_msgSender() != operatorAddress) {
- [ok] operator: the operator that can replace the key and reopen the sale
    {"call": "0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb", "fn": "operatorAddress()(address)", "is": "0xbedc6b8863ced24568967cdb08460fceefb5c4ae"}
    found: 0xbedc6b8863ced24568967cdb08460fceefb5c4ae
- [ok] operatornonce: the operator account has sent 25 transactions, so it is a live key
    {"nonce": "0xbedc6b8863ced24568967cdb08460fceefb5c4ae", "is": 25}
    found: 25
- [ok] saleend: the sale ended on 2025-07-24
    {"call": "0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb", "fn": "saleEndTime()(uint64)", "is": 1753367400}
    found: 1753367400
- [ok] preend: the pre-order window ended on 2025-07-17
    {"call": "0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb", "fn": "preOrderEndTime()(uint64)", "is": 1752760800}
    found: 1752760800
- [ok] saleperiod: setSalePeriod (onlyOperator) sets a new sale window
    {"source": "0xd92b8467f5a9053bc98683731680a94e4231991d", "file": "innmind/idoAlphaProdProxy.sol", "lines": [1343, 1357], "has": "saleEndTime = _newSaleEndTime;"}
    found: innmind/idoAlphaProdProxy.sol lines 1343-1357: function setSalePeriod(uint64 _newSaleStartTime, uint64 _newSaleEndTime) external onlyOperator { // require( // _newSale
- [ok] preperiod: setPreOrderPeriod (onlyOperator) sets a new pre-order window
    {"source": "0xd92b8467f5a9053bc98683731680a94e4231991d", "file": "innmind/idoAlphaProdProxy.sol", "lines": [1319, 1332], "has": "preOrderEndTime = _newEndTime;"}
    found: innmind/idoAlphaProdProxy.sol lines 1319-1332: function setPreOrderPeriod(uint64 _newStartTime, uint64 _newEndTime) external onlyOperator { // require(_newStartTime < 
- [ok] diamb: the proxy holds 355,555,555 DiambraAI sale tokens, unpriced
    {"call": "0x403495a14aafa70136a7ae74c9ca67721069ce33", "fn": "balanceOf(address)(uint256)", "args": ["0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb"], "is": "355555555000000000000000000"}
    found: 355555555000000000000000000
- [ok] eth: the proxy holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb"], "is": 0}
    found: 0

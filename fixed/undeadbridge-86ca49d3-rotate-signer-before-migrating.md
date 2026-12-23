---
id: undeadbridge-86ca49d3-rotate-signer-before-migrating
format: 2
title: Bridge masters must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a master moves its account to real code, and the master admin can replace it
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86ca49d37015a8541642b1b5a90af0115ec61994'
  name: UndeadBridge
  code: verified
  code_url: https://etherscan.io/address/0x3af3a90c8d4e5b150ce2aba2138e71407d904202#code
  proxy_of: '0x3af3a90c8d4e5b150ce2aba2138e71407d904202'
  copies: 1
  upgradeable: 'yes'
  admin: '0x27e50106b10fe0a8be899025f2ccb42934b455cb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a master with fireMaster and hireMaster before moving that master's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3af3a90c8d4e5b150ce2aba2138e71407d904202'
  file: /contracts/UndeadBridge.sol
  line: 224
  has: address master = ECDSAUpgradeable.recover(digest_, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x3af3a90c8d4e5b150ce2aba2138e71407d904202'
  file: /contracts/UndeadBridge.sol
  line: 225
  has: require(hasRole(MASTER_ROLE, master), "no role");
  says: the recovered address must hold the master role
  for:
  - evidence-1
  - justification
  - what
- id: thresholds
  source: '0x3af3a90c8d4e5b150ce2aba2138e71407d904202'
  file: /contracts/UndeadBridge.sol
  lines:
  - 231
  - 232
  has: require(powerCount >= powersRequired, "need more powers");
  says: the signatures must reach masterRequired and powersRequired
  for:
  - evidence-1
  - what
- id: pay
  source: '0x3af3a90c8d4e5b150ce2aba2138e71407d904202'
  file: /contracts/UndeadBridge.sol
  lines:
  - 201
  - 207
  has: IERC20Upgradeable(_token).safeTransfer(sender, _amount - feeAmount);
  says: after the check swapOut pays ETH or the token to the caller
  for:
  - what
- id: hire
  source: '0x3af3a90c8d4e5b150ce2aba2138e71407d904202'
  file: /contracts/UndeadBridge.sol
  lines:
  - 129
  - 138
  has: function hireMaster(address _account, uint256 _power) external onlyRole(MASTER_ADMIN) {
  says: the master admin adds a master with a power
  for:
  - action
  - evidence-2
  - justification
- id: fire
  source: '0x3af3a90c8d4e5b150ce2aba2138e71407d904202'
  file: /contracts/UndeadBridge.sol
  lines:
  - 140
  - 150
  has: function fireMaster(address _account) external onlyRole(MASTER_ADMIN) {
  says: the master admin removes a master and its power
  for:
  - action
  - evidence-2
  - justification
- id: req
  call: '0x86ca49d37015a8541642b1b5a90af0115ec61994'
  fn: masterRequired()(uint256)
  is: 2
  says: two master signatures are required
  for:
  - evidence-1
  - what
- id: preq
  call: '0x86ca49d37015a8541642b1b5a90af0115ec61994'
  fn: powersRequired()(uint256)
  is: 10
  says: a power of 10 is required
  for:
  - evidence-1
  - what
- id: tm
  call: '0x86ca49d37015a8541642b1b5a90af0115ec61994'
  fn: totalMaster()(uint256)
  is: 2
  says: there are two masters
  for:
  - what
- id: tp
  call: '0x86ca49d37015a8541642b1b5a90af0115ec61994'
  fn: totalPower()(uint256)
  is: 10
  says: the masters hold a power of 10 in all
  for:
  - what
- id: enabled
  call: '0x86ca49d37015a8541642b1b5a90af0115ec61994'
  fn: swapOutEnabled()(bool)
  is: true
  says: withdrawals are enabled at the block
  for:
  - what
- id: madmin
  call: '0x86ca49d37015a8541642b1b5a90af0115ec61994'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0b43cb2c88b4e8fc5d4ac1352ba889b22584df0c58c4b5b589731a1c9f6f29d3'
  - '0xf8efb9fe5786644ee126bb841ef434a86f368810'
  is: true
  says: the Safe 0xf8ef...8810 holds MASTER_ADMIN
  for:
  - action
  - evidence-2
  - justification
- id: safe
  call: '0xf8efb9fe5786644ee126bb841ef434a86f368810'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 owner signatures
  for:
  - action
  - evidence-2
- id: owners
  call: '0xf8efb9fe5786644ee126bb841ef434a86f368810'
  fn: getOwners()(address[])
  is:
  - '0x626bc0872553994b0837e9513b0762072fb3afed'
  - '0x4aff0e159a30237bd8723efaab414c54e452d6ed'
  - '0x9b06ba89023ebae3621d4625c3476b9323d2594e'
  - '0x77e7f2445674defe276a047b02d4293b73786a32'
  - '0x211e71a96b5be19154194ee9b53c51e8a782e8ce'
  says: the Safe has five owners
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x86ca49d37015a8541642b1b5a90af0115ec61994'
  is: 0
  says: the bridge holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x86ca49d37015a8541642b1b5a90af0115ec61994'
  is: 0
  says: the bridge holds no WETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x86ca49d37015a8541642b1b5a90af0115ec61994'
  is: 0
  says: the bridge holds no USDC
  for:
  - what
- id: m1
  call: '0x86ca49d37015a8541642b1b5a90af0115ec61994'
  fn: masterPower(address)(uint256)
  args:
  - '0xcc0dce845887410fa8b7fcc5db45d9e19177efd3'
  is: 5
  says: one master, 0xcc0d...efd3, has power 5
  for:
  - notes
- id: m1code
  code: '0xcc0dce845887410fa8b7fcc5db45d9e19177efd3'
  is: empty
  says: that master has no code at the block
  for:
  - notes
- id: deposits
  call: '0x86ca49d37015a8541642b1b5a90af0115ec61994'
  fn: swapInId()(uint256)
  is: 73
  says: 73 deposits are recorded
  for:
  - notes
- id: pqadmin
  call: '0x27e50106b10fe0a8be899025f2ccb42934b455cb'
  fn: owner()(address)
  is: '0xf8efb9fe5786644ee126bb841ef434a86f368810'
  says: the same Safe owns the ProxyAdmin
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-86ca49d3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: UndeadBridge proxy swapOut needs master signatures reaching quorum; the MASTER_ADMIN
    Safe can fire and hire masters. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the code or the node at the block; the signer check, the fix path and the rating hold."
  claims: "070c256459fea91d785d13af781f220e84c707d43662e76fdd4e1fabbac94d88"
related: []
---

## What happens

This bridge pays out a withdrawal when ECDSA signatures from master accounts reach two signatures and a power of 10; its two masters hold 10 in all. A master whose account moves to real code stops counting; an EIP-7702 delegation keeps working. It holds no ETH, WETH or USDC.

## Evidence

- [swapOut](https://etherscan.io/address/0x3af3a90c8d4e5b150ce2aba2138e71407d904202#code) recovers each signature with ECDSA, requires the master role, two signatures and the required power.
- [hireMaster and fireMaster](https://etherscan.io/address/0x3af3a90c8d4e5b150ce2aba2138e71407d904202#code) add and remove masters; the master admin role is held by a 3-of-5 Safe.

## Reviewer notes

### Mechanism

The proxy runs UndeadBridge (implementation slot). swapOut checks swapOutEnabled (true at the block), the blacklist, a positive amount, an unused swap id and a signature time within receiveTime (86,400 s), then _verify (lines 212-233): each signature is recovered with ECDSAUpgradeable.recover, the recovered address must hold MASTER_ROLE, the signature bytes must be unused, and the count must reach masterRequired (2) and the summed masterPower powersRequired (10). It then transfers ETH or the token to the caller (lines 201-207). hireMaster and fireMaster (lines 129-150) are onlyRole(MASTER_ADMIN); hasRole(MASTER_ADMIN) is true for Safe 0xf8ef...8810 (1.3.0, threshold 3 of 5 owners, nonce 38), which also holds DEFAULT_ADMIN_ROLE and owns the ProxyAdmin 0x27e5...55cb. One master is 0xcc0dce845887410fa8b7fcc5db45d9e19177efd3 (HireMaster log at block 15,017,226 with power 5; masterPower 5 and the role at the block; no code, nonce 0); the signature in swapOut tx 0xcccebc0a...54d6 recovers to it under this contract's EIP-712 domain. The second master was not identified (it needs a longer log scan); the card does not name it. Deposits (swapIn) need no signature; 73 deposits are recorded, the last at timestamp 1692425411 (August 2023), 69 in ETH and 4 in USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code-size branch for masters with code: _verify has none (lines 212-233).
- Ruled out: a fixed gas amount: the recovery uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: an unused implementation: this proxy has its own state (2 masters, swapInId 73, swap-out enabled); the implementation 0x3af3a90c is not the subject of this card.
- Ruled out: the Safe that holds the master admin role has ECDSA owners; that is a wallet issue of its own and not folded into this notice.
- Ruled out: holdings beyond ETH, WETH and USDC were not listed; the deposits on record are only ETH and USDC, and the card says only that it holds none of those three.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

---
id: web3idoupgradeable-1bdc7944-rotate-signer-before-migrating
format: 2
title: IDO redemptions stop if the order-signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code, and the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bdc79446f6520dee24c4c1d8a0d7755658834d3'
  name: Web3IDOUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x9064c6e1ee2c0f6b1898c64bcbda249581d24815#code
  proxy_of: '0x9064c6e1ee2c0f6b1898c64bcbda249581d24815'
  copies: 3
  family: 0cba9713952874c8dc2fac958a09ab93
  upgradeable: 'yes'
  admin: '0x62e67a02d378afa308a97dc3642dfdd5714ccc7a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the idoAdmin key with setIdoAdmin before moving that account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9064c6e1ee2c0f6b1898c64bcbda249581d24815'
  file: contracts/Web3IDOUpgradeable.sol
  line: 149
  has: 'require(idoAdmin == orderSigHash.recover(orderInfo.adminSignature), "ERROR: invalid admin signature");'
  says: redeem requires the admin signature to recover with ECDSA to the stored idoAdmin
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9064c6e1ee2c0f6b1898c64bcbda249581d24815'
  file: contracts/Web3IDOUpgradeable.sol
  lines:
  - 105
  - 107
  has: function setIdoAdmin(address _idoAdmin) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin role can replace idoAdmin
  for:
  - action
  - evidence-2
  - justification
- id: offline-key
  source: '0x9064c6e1ee2c0f6b1898c64bcbda249581d24815'
  file: contracts/Web3IDOUpgradeable.sol
  line: 46
  has: address public idoAdmin;
  says: idoAdmin is the system's offline signing address, per the source comment
  for:
  - action
- id: idoadmin
  call: '0x1bdc79446f6520dee24c4c1d8a0d7755658834d3'
  fn: idoAdmin()(address)
  is: '0xdce5bcf873e10642a74136306fea01e42e7ccebf'
  says: the stored signing key at the block
  for:
  - what
- id: delegation
  code: '0xdce5bcf873e10642a74136306fea01e42e7ccebf'
  is: delegation
  target: '0x4a8736260498be5f429934d966ebc3de0c4498ea'
  says: the signing key's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: admin-role
  call: '0x1bdc79446f6520dee24c4c1d8a0d7755658834d3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc82612ba855d613eec5c3e42f81bf7133c025d43'
  is: true
  says: this account holds the default admin role that can call setIdoAdmin
  for:
  - action
  - evidence-2
  - justification
- id: admin-eoa
  nonce: '0xc82612ba855d613eec5c3e42f81bf7133c025d43'
  min: 11
  says: the admin account has sent transactions
  for:
  - evidence-2
- id: paused
  call: '0x1bdc79446f6520dee24c4c1d8a0d7755658834d3'
  fn: paused()(bool)
  is: false
  says: the sale is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1bdc7944, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if the signer moves its account to code, and the admin role
    can replace it with setIdoAdmin; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem requires ECDSA recovery to idoAdmin (Web3IDOUpgradeable.sol:149), setIdoAdmin (105-107) lets a live DEFAULT_ADMIN holder rotate it; not paused, delegation-only key"
  claims: "1aa84b8dc98ba76faf1b6826214c29709c43ca90ae8bfe36035e466014c4dfd6"
related: []
---

## What happens

This IDO sale lets a buyer redeem an order only with an ECDSA signature from the stored idoAdmin key. The sale is not paused. If that key's account takes real code, every redemption fails; its current EIP-7702 delegation keeps working.

## Evidence

- [redeem](https://etherscan.io/address/0x9064c6e1ee2c0f6b1898c64bcbda249581d24815#code) requires the order's admin signature to recover to the stored idoAdmin.
- [setIdoAdmin](https://etherscan.io/address/0x9064c6e1ee2c0f6b1898c64bcbda249581d24815#code) lets the default admin role replace the key; a live account holds that role.

## Reviewer notes

### Mechanism

The address is a transparent proxy running Web3IDOUpgradeable. redeem (lines 135-163) checks the deadline, marks the admin signature used, requires userAddress == msg.sender, then at line 149 requires that the order hash (eth-signed) recovers with ECDSA to the stored idoAdmin; only then does it take the buyer's payment and send the IDO token. idoAdmin is set in initialize and by setIdoAdmin (lines 105-107, onlyRole(DEFAULT_ADMIN_ROLE)). At the block idoAdmin is 0xdce5bcf873e10642a74136306fea01e42e7ccebf, an account with an EIP-7702 delegation (still recovers under EIP-8151), and 0xc82612ba855d613eec5c3e42f81bf7133c025d43, an account with no code and nonce 11, holds DEFAULT_ADMIN_ROLE. The source comment calls idoAdmin the system's offline signing address, so the team holds it. The contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for idoAdmin: redeem compares only the ECDSA recovery with idoAdmin (line 149).
- Ruled out: a key already broken: idoAdmin holds an EIP-7702 delegation, which still recovers, not real code.
- Ruled out: an unused implementation: this is the proxy, whose roles are set (hasRole reads true at the block).
- Ruled out: a direct path for buyers: claim (lines 121-132) settles orders without a signature, but only the MARKETER_ROLE (held by idoAdmin) can call it, not the buyer.
- Ruled out: the buyers' optional permit signatures on the base token are checked by the token, not by this contract; they are a separate issue of the token.
- Ruled out: activity and unpriced token holdings at the block were not read; the card states neither.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

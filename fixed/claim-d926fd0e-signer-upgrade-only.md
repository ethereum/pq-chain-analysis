---
id: claim-d926fd0e-signer-upgrade-only
format: 2
title: Claim payouts stop if a signer account moves to real code before an upgrade
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; adding a signer raises the count, so only an upgrade
  replaces a key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd926fd0e11cbec27648f32977e4cb0b5868f4a3d'
  name: Claim
  code: verified
  code_url: https://etherscan.io/address/0x9b0a2866f05cc131a0efc3c291d8eea82c21e874#code
  proxy_of: '0x9b0a2866f05cc131a0efc3c291d8eea82c21e874'
  copies: 1
  upgradeable: 'yes'
  admin: '0xed22134e4c28df9c76edaba40fb1512d437b9d4f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before any signer account takes real code, upgrade this proxy to code that can replace or remove a signer
  key.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9b0a2866f05cc131a0efc3c291d8eea82c21e874'
  file: contracts/Claim.sol
  line: 118
  has: address recovered = ecrecover(msgHash, v[i], r[i], s[i]);
  says: singleSendToken recovers each signature with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: count-check
  source: '0x9b0a2866f05cc131a0efc3c291d8eea82c21e874'
  file: contracts/Claim.sol
  lines:
  - 117
  - 121
  has: recovered > lastAdd && isSigner[recovered]
  says: each of requiredSigners signatures must recover a stored signer, in ascending order
  for:
  - evidence-1
  - what
- id: add-signer
  source: '0x9b0a2866f05cc131a0efc3c291d8eea82c21e874'
  file: contracts/Claim.sol
  lines:
  - 59
  - 67
  has: requiredSigners++;
  says: addNewSigner, owner only, adds a signer and raises the required count
  for:
  - evidence-2
  - justification
  - what
- id: count
  call: '0xd926fd0e11cbec27648f32977e4cb0b5868f4a3d'
  fn: requiredSigners()(uint256)
  is: '1'
  says: one signature is required at the block
  for:
  - justification
  - what
- id: impl-slot
  storage: '0xd926fd0e11cbec27648f32977e4cb0b5868f4a3d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009b0a2866f05cc131a0efc3c291d8eea82c21e874'
  says: the proxy runs the Claim implementation
  for:
  - what
- id: admin-slot
  storage: '0xd926fd0e11cbec27648f32977e4cb0b5868f4a3d'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ed22134e4c28df9c76edaba40fb1512d437b9d4f'
  says: the proxy's admin is the ProxyAdmin 0xed22134e
  for:
  - action
- id: upgrade
  source: '0xd926fd0e11cbec27648f32977e4cb0b5868f4a3d'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  lines:
  - 38
  - 42
  has: onlyOwner
  says: the ProxyAdmin's owner can upgrade the proxy
  for:
  - action
  - justification
  - what
- id: pa-owner
  call: '0xed22134e4c28df9c76edaba40fb1512d437b9d4f'
  fn: owner()(address)
  is: '0xdae9aafe3b4ba01ff5e94573608380e29e8695fa'
  says: the ProxyAdmin has a set owner
  for:
  - action
- id: owner-eoa
  code: '0xdae9aafe3b4ba01ff5e94573608380e29e8695fa'
  is: empty
  says: the upgrade owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xdae9aafe3b4ba01ff5e94573608380e29e8695fa'
  is: 24
  says: the upgrade owner has sent 24 transactions
  for:
  - notes
- id: claim-owner
  call: '0xd926fd0e11cbec27648f32977e4cb0b5868f4a3d'
  fn: owner()(address)
  is: '0xdae9aafe3b4ba01ff5e94573608380e29e8695fa'
  says: the same account owns the Claim and can add signers
  for:
  - notes
- id: no1271
  selector: '0x9b0a2866f05cc131a0efc3c291d8eea82c21e874'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd926fd0e11cbec27648f32977e4cb0b5868f4a3d'
  is: '0'
  says: the proxy holds no ETH
  for:
  - notes
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - what
- id: init-tx
  tx: '0xb9a8ae544a706ec33466c3796b39491b6d79e3a7668b83da178b29a1ef72bc82'
  ok: true
  says: the transaction that created the proxy and called initialize(1, [0xeecc0ff5...]) succeeded
  for:
  - evidence-3
  - what
- id: signer-set
  call: '0xd926fd0e11cbec27648f32977e4cb0b5868f4a3d'
  fn: isSigner(address)(bool)
  args:
  - '0xeecc0ff5ba8840fe0751cb528f78ce14b53a0617'
  is: 'true'
  says: 0xeecc0ff5 is a stored signer
  for:
  - evidence-3
  - what
- id: signer-eoa
  code: '0xeecc0ff5ba8840fe0751cb528f78ce14b53a0617'
  is: empty
  says: the signer has no code, not even an EIP-7702 delegation
  for:
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0xeecc0ff5ba8840fe0751cb528f78ce14b53a0617'
  is: 127
  says: the signer account has sent 127 transactions
  for:
  - evidence-3
- id: signer-caller
  call: '0xd926fd0e11cbec27648f32977e4cb0b5868f4a3d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x843c3a00fa95510a35f425371231fd3fe4642e719cb4595160763d6d02594b50'
  - '0xeecc0ff5ba8840fe0751cb528f78ce14b53a0617'
  is: 'true'
  says: the signer also holds CALLER_ROLE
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
- who: r-d926fd0e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17, issue signer-upgrade-only, a candidate: this Claim proxy pays out on a plain
    ecrecover signature from its one signer 0xeecc0ff5; addNewSigner only raises the count and nothing removes a
    signer, so only a ProxyAdmin upgrade can replace the key.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: singleSendToken needs requiredSigners ecrecover signers (Claim.sol 117-121), addNewSigner only raises the count (59-67), and the creation tx set signer 0xeecc0ff5"
  claims: "8d66cf2eadf6b71c88fa41fc6f25929f4ee25b45d9706c1d0266de3b5c50a694"
related: []
---

## What happens

This Claim proxy sends tokens when an allowed caller brings a signature from its one required signer, 0xeecc0ff5, which has no code. If a signer account takes real code, payouts stop; an EIP-7702 delegation still works. Adding a signer raises the count, so only an upgrade replaces a key.

## Evidence

- [singleSendToken](https://etherscan.io/address/0x9b0a2866f05cc131a0efc3c291d8eea82c21e874#code) recovers each signature with ecrecover and requires a stored signer, in ascending order.
- [addNewSigner](https://etherscan.io/address/0x9b0a2866f05cc131a0efc3c291d8eea82c21e874#code) adds a signer and raises the required count; no function removes one.
- The [proxy's creation](https://etherscan.io/tx/0xb9a8ae544a706ec33466c3796b39491b6d79e3a7668b83da178b29a1ef72bc82) set one signer, 0xeecc0ff5, an account with no code.

## Reviewer notes

### Mechanism

singleSendToken (Claim.sol 71-130) is onlyValidCaller (CALLER_ROLE or the owner, 27-33). It requires r, s and v to have exactly requiredSigners entries (80-91), then recovers each with plain ecrecover over a hash of the proxy address, uniqueId, token, recipient and amount (105-118), and requires each recovered address to be above the previous one and in isSigner (119-122), then transfers the token (129). requiredSigners is 1 at block 26438999; the creation transaction 0xb9a8ae54 called initialize(1, [0xeecc0ff5ba8840fe0751cb528f78ce14b53a0617]), and isSigner of that address is true at the block. It has no code and nonce 127, and also holds CALLER_ROLE. addNewSigner (59-68, onlyOwner) sets isSigner and increments requiredSigners; no function clears isSigner or lowers the count. So if a signer's account takes real code, every payout needs that signer and fails; adding a signer does not help. The proxy is a TransparentUpgradeableProxy whose admin slot holds ProxyAdmin 0xed22134e, whose upgradeAndCall is onlyOwner (ProxyAdmin.sol 38-42); its owner is 0xdae9aafe, an account with no code and nonce 24, which is also the Claim owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation's runtime code has no 0x1626ba7e selector, and singleSendToken calls ecrecover directly (line 118).
- Ruled out: rotation by addNewSigner: it increments requiredSigners (line 67), so a dead signer is still required; no function removes a signer.
- Ruled out: a dead upgrade admin: the ProxyAdmin owner is an account without code with nonce 24 at the block.
- Ruled out: a signer that already has code (which would stop payouts at activation): the one signer 0xeecc0ff5, set at creation, has no code at the block; requiredSigners is still 1, so addNewSigner was never used.

### Questions

- Whether the proxy holds any token or was used recently: it holds no ETH and has no totalClaimed for the priced tokens, but the tokens it was funded with are not known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

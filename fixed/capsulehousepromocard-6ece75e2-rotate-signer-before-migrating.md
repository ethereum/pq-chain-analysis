---
id: capsulehousepromocard-6ece75e2-rotate-signer-before-migrating
format: 2
title: Owner signing key must be handed over before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: mint compares the recovered address with owner(); the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ece75e2c2740520e3915f9b81509472035144c0'
  name: CapsuleHousePromoCard
  code: verified
  code_url: https://etherscan.io/address/0x909fef699f7124887f24e98b05451e49a1e62314#code
  proxy_of: '0x909fef699f7124887f24e98b05451e49a1e62314'
  copies: 2
  family: 1b7d6f68e1af418272b5ca8bc6c40e0b
  upgradeable: 'yes'
  admin: '0x38520654f0d2a44d5f17880d13079074e3c11342'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Hand ownership to a new key with transferOwnership before the owner's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x909fef699f7124887f24e98b05451e49a1e62314'
  file: contracts/CapsuleHousePromoCards.sol
  line: 12
  has: contract CapsuleHousePromoCard is ERC1155Upgradeable
  says: the contract is named CapsuleHousePromoCard
  for:
  - name
- id: mintfn
  source: '0x909fef699f7124887f24e98b05451e49a1e62314'
  file: contracts/CapsuleHousePromoCards.sol
  lines:
  - 24
  - 41
  has: require(_verify(hash, signature), "Signature invalid.");
  says: mint requires _verify to pass for the hash and signature given
  for:
  - justification
  - what
- id: verify
  source: '0x909fef699f7124887f24e98b05451e49a1e62314'
  file: contracts/CapsuleHousePromoCards.sol
  lines:
  - 78
  - 87
  has: return (_recover(signedHash, signature) == owner());
  says: _verify compares the recovered address with owner()
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x909fef699f7124887f24e98b05451e49a1e62314'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 74
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership is guarded by onlyOwner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x6ece75e2c2740520e3915f9b81509472035144c0'
  fn: owner()(address)
  is: '0x5a83cac3685d84a8057f87167a30b9781c4c887a'
  says: the owner address
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x5a83cac3685d84a8057f87167a30b9781c4c887a'
  is: empty
  says: the owner's account holds no code
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x5a83cac3685d84a8057f87167a30b9781c4c887a'
  is: 263
  says: the owner's account has sent 263 transactions
  for:
  - what
- id: paused
  call: '0x6ece75e2c2740520e3915f9b81509472035144c0'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6ece75e2c2740520e3915f9b81509472035144c0'
  is: 0
  says: the proxy's ETH balance reads 0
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
- who: r-0x6ece75e2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: mint compares the recovered address with owner(); the owner can hand ownership
    to a new key first. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each sentence is backed by a passing check; paused() false makes mint live and the unread claim mapping is a stated question of a candidate."
  claims: "5d16e5281e06f158af6c6a32f0a94f52ca9dd59a4321afe8e1c3c44e76b67b05"
related: []
---

## What happens

mint requires a signature on the caller's hash that recovers to owner(). The owner is an address with no code that has sent transactions; paused() reads false. The owner can call transferOwnership.

## Evidence

- [_verify](https://etherscan.io/address/0x909fef699f7124887f24e98b05451e49a1e62314#code) compares the recovered address with owner().

## Reviewer notes

### Mechanism

mintfn: mint is called with a hash, a signature and a time. verify: _verify recovers an address from the signature and returns whether it equals owner(). transfer: the owner can call transferOwnership. owner, ownercode, ownernonce, paused: the state read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The ETH balance of the proxy reads 0 (balance check).

### Questions

- Whether a given caller has already claimed is a per-caller mapping and the hash input is the caller's; neither is read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

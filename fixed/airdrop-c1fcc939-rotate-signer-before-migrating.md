---
id: airdrop-c1fcc939-rotate-signer-before-migrating
format: 2
title: Airdrop owner key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the owner's account takes real code; the owner can hand ownership to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1fcc939cfe4f5bd98f18f3671f62e70c8773d49'
  name: Airdrop
  code: verified
  code_url: https://etherscan.io/address/0xc1fcc939cfe4f5bd98f18f3671f62e70c8773d49#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ef1d40791bde47b9aabcacce7e7e052c7ed78de'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move ownership with transferOwnership to a new key before the owner's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xc1fcc939cfe4f5bd98f18f3671f62e70c8773d49'
  file: Airdrop.sol
  line: 306
  has: contract Airdrop is Ownable
  says: the contract declaration
  for:
  - what
- id: recover
  source: '0xc1fcc939cfe4f5bd98f18f3671f62e70c8773d49'
  file: Airdrop.sol
  lines:
  - 323
  - 342
  has: address signer = ECDSA.recover(message, signature);
  says: claimAirdrop recovers the signer from the signature
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xc1fcc939cfe4f5bd98f18f3671f62e70c8773d49'
  file: Airdrop.sol
  lines:
  - 323
  - 342
  has: if (signer == owner()) {
  says: claimAirdrop compares the recovered signer with owner() and transfers tokens on a match
  for:
  - evidence-1
  - justification
  - what
- id: xfer-guard
  source: '0xc1fcc939cfe4f5bd98f18f3671f62e70c8773d49'
  file: Airdrop.sol
  lines:
  - 299
  - 303
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership carries the onlyOwner modifier
  for:
  - action
  - justification
- id: owner
  call: '0xc1fcc939cfe4f5bd98f18f3671f62e70c8773d49'
  fn: owner()(address)
  is: '0x2ef1d40791bde47b9aabcacce7e7e052c7ed78de'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x2ef1d40791bde47b9aabcacce7e7e052c7ed78de'
  is: empty
  says: the owner account has no code at the block
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x2ef1d40791bde47b9aabcacce7e7e052c7ed78de'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: claimed
  source: '0xc1fcc939cfe4f5bd98f18f3671f62e70c8773d49'
  file: Airdrop.sol
  lines:
  - 323
  - 342
  has: require(!claimedAddrs[msg.sender], "Address already claimed airdrop");
  says: claimAirdrop requires the caller not to have claimed
  for:
  - what
- id: tok
  call: '0xc1fcc939cfe4f5bd98f18f3671f62e70c8773d49'
  fn: _token()(address)
  is: '0xce833222051740aa5427d089a46ff3918763107f'
  says: the token the contract pays from
  for:
  - what
- id: bal
  call: '0xce833222051740aa5427d089a46ff3918763107f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc1fcc939cfe4f5bd98f18f3671f62e70c8773d49'
  is: '8407994406596598900'
  says: the contract token balance at the block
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
- who: r-0xc1fcc939, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Claims stop if the owner''s account takes real code; the owner can hand
    ownership to another key first. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: recover/cmp read the ecrecover-to-owner() comparison in claimAirdrop, owner/owner-eoa the codeless owner, xfer-guard onlyOwner transferOwnership, tok/bal the balance as a number only."
  claims: "393c06c10eb89d0c2b42325adb5264d1f104f5c6e4b80f49e5c3f757e5de5a08"
related: []
---

## What happens

The Airdrop contract pays a claimant when the claim signature recovers to its owner. Its token balance reads 8407994406596598900; claimAirdrop requires the caller not to have claimed. The owner has no code; if it takes real code, its signatures stop recovering.

## Evidence

- [claimAirdrop](https://etherscan.io/address/0xc1fcc939cfe4f5bd98f18f3671f62e70c8773d49#code) recovers the signature and compares it with owner().

## Reviewer notes

### Mechanism

recover: ECDSA.recover wraps ecrecover; cmp: claimAirdrop compares the recovered address with owner(); xfer-guard: transferOwnership carries onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: owner-eoa and owner-nonce read the owner account at the block; recover and cmp show the comparison in claimAirdrop.

### Questions

- Whether a given caller has already claimed is per caller and not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

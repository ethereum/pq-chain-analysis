---
id: bakerscustomers-0478a811-rotate-signer-before-migrating
format: 2
title: NFT allowlist mint stops if its signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0478a811e923d8acd9c247f4e53ee4be8bca509a'
  name: BakersCustomers
  code: verified
  code_url: https://etherscan.io/address/0x0478a811e923d8acd9c247f4e53ee4be8bca509a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfeb338f9b1474a1a05689341c5b9a666fe2787b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: claim
  source: '0x0478a811e923d8acd9c247f4e53ee4be8bca509a'
  file: src/Customers.sol
  line: 90
  has: if (!checkHash(_hash, _signature, _SIGNER, _quantity)) {
  says: the allowlist claim passes the stored signer to checkHash
  for:
  - what
- id: recover
  source: '0x0478a811e923d8acd9c247f4e53ee4be8bca509a'
  file: src/Customers.sol
  line: 193
  has: return _hash.recover(signature) == _account;
  says: the signature is recovered with ECDSA and compared with the signer, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0478a811e923d8acd9c247f4e53ee4be8bca509a'
  file: src/Customers.sol
  lines:
  - 196
  - 198
  has: function setSigner(address _address) external onlyOwner {
  says: setSigner replaces the stored signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x0478a811e923d8acd9c247f4e53ee4be8bca509a'
  slot: '0x19'
  is: '0x000000000000000000000000feb338f9b1474a1a05689341c5b9a666fe2787b1'
  says: the stored signer is 0xfeb338f9b1474a1a05689341c5b9a666fe2787b1
  for:
  - evidence-1
  - what
- id: owner
  call: '0x0478a811e923d8acd9c247f4e53ee4be8bca509a'
  fn: owner()(address)
  is: '0xfeb338f9b1474a1a05689341c5b9a666fe2787b1'
  says: the owner is the same address as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xfeb338f9b1474a1a05689341c5b9a666fe2787b1'
  is: empty
  says: the owner and signer address holds no code at the block, so it can send the setSigner call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x0478a811e923d8acd9c247f4e53ee4be8bca509a'
  fn: paused()(bool)
  is: true
  says: the sale is paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0478a811, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT allowlist mint stops if its signer account moves to real code. BakersCustomers, an NFT sale,
    lets holders mint with an allowlist signature from one stored key. If that key''s account takes real code, its
    signatures stop counting; an EIP-7702 delegation keeps working. The sale is paused, and the owner can replace
    the key. Replace the signer with setSigner before moving the signer''s account to real code. INFORMATIONAL PQ-17
    (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

BakersCustomers, an NFT sale, lets holders mint with an allowlist signature from one stored key. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The sale is paused, and the owner can replace the key.

## Evidence

- [checkHash](https://etherscan.io/address/0x0478a811e923d8acd9c247f4e53ee4be8bca509a#code) recovers the signature with ECDSA and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0x0478a811e923d8acd9c247f4e53ee4be8bca509a#code) replaces the stored signer; only the owner, a plain account, can call it.

## Reviewer notes

### Mechanism

bakersClaim (line 86-95) and presalePurchase (97-118) call checkHash with the stored _SIGNER. checkHash (183-194) requires the hash to match msg.sender and quantity, then compares _hash.recover(signature) with _SIGNER; there is no ERC-1271 branch. _SIGNER (storage slot 25) is set only by setSigner (196-198, onlyOwner). At the block the signer and the owner are the same address, a plain account with nonce 551. The sale is paused and presale-only. The contract holds no ETH. The only transaction in the 90 days before the block was a setApprovalForAll, which recovers nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: checkHash has none (lines 183-194).
- Ruled out: a direct path: purchase (120-130) mints without a signature, but only once the owner sets presaleOnly to false and unpauses; the allowlist claim has no direct path.
- Ruled out: the owner's own account moving to code: setSigner is a direct call checked by msg.sender, not by ecrecover, so it still works.
- Ruled out: a break with nobody migrating: the recovery has no gas amount and nothing else fails under the change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.

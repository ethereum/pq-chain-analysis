---
id: madcanner-015aad28-rotate-signer-before-migrating
format: 2
title: Reserved MadCanner claims stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can hand ownership to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x015aad288957bbd0811432d47123ec7cc8c13531'
  name: MadCanner
  code: verified
  code_url: https://etherscan.io/address/0x015aad288957bbd0811432d47123ec7cc8c13531#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b89746d0bb4b51e5442838a1c837398a9f7522a'
value:
  usd: 217
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to an account without real code before the owner's account takes real code.
evidence_level: source
checks:
- id: range
  source: '0x015aad288957bbd0811432d47123ec7cc8c13531'
  file: MadCanner.sol
  line: 2295
  has: require(tokenId > 9500 && tokenId < 10001, "Token ID invalid");
  says: claimPermit takes only the reserved ids 9501 to 10000
  for:
  - what
- id: direct
  source: '0x015aad288957bbd0811432d47123ec7cc8c13531'
  file: MadCanner.sol
  line: 2296
  has: if (_msgSender() != owner()) {
  says: the owner itself claims without a signature
  for:
  - what
- id: ownercmp
  source: '0x015aad288957bbd0811432d47123ec7cc8c13531'
  file: MadCanner.sol
  line: 2298
  has: require(digst.recover(_signature) == owner(), "Permit Failure");
  says: a permit counts only if it recovers to the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x015aad288957bbd0811432d47123ec7cc8c13531'
  file: MadCanner.sol
  line: 2305
  has: _safeMint(_msgSender(), tokenId);
  says: the claimed token is minted to the caller
  for:
  - what
- id: ecrec
  source: '0x015aad288957bbd0811432d47123ec7cc8c13531'
  file: MadCanner.sol
  line: 924
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no other path
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x015aad288957bbd0811432d47123ec7cc8c13531'
  file: MadCanner.sol
  lines:
  - 1156
  - 1158
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can install a new owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x015aad288957bbd0811432d47123ec7cc8c13531'
  file: MadCanner.sol
  lines:
  - 2530
  - 2531
  has: function withdraw() external onlyOwner {
  says: the ETH the contract holds goes only to the owner
  for:
  - whose
- id: owner
  call: '0x015aad288957bbd0811432d47123ec7cc8c13531'
  fn: owner()(address)
  is: '0x1b89746d0bb4b51e5442838a1c837398a9f7522a'
  says: the owner whose key signs permits at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x1b89746d0bb4b51e5442838a1c837398a9f7522a'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x1b89746d0bb4b51e5442838a1c837398a9f7522a'
  is: 3
  says: the owner's account has sent transactions
  for:
  - notes
- id: oldowner
  call: '0x015aad288957bbd0811432d47123ec7cc8c13531'
  fn: owner()(address)
  is: '0x8eba5568b77986ba1e5f85e599b455867ab81245'
  at: 14498448
  says: the owner when token 9501 was claimed was another account
  for:
  - evidence-2
- id: tx
  tx: '0x3a2a1369ec44288446b9c0a743186b2399383b8b2d922804186fc229dda25ae5'
  to: '0x015aad288957bbd0811432d47123ec7cc8c13531'
  ok: true
  says: the transaction that claimed token 9501 succeeded
  for:
  - evidence-2
- id: claimed
  call: '0x015aad288957bbd0811432d47123ec7cc8c13531'
  fn: ClaimMap(uint256)(bool)
  args:
  - 9501
  is: true
  says: token 9501 is claimed
  for:
  - evidence-2
- id: open
  call: '0x015aad288957bbd0811432d47123ec7cc8c13531'
  fn: ClaimMap(uint256)(bool)
  args:
  - 9502
  is: false
  says: reserved token 9502 is still unclaimed, so the permit path is open
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-015aad28, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: claimPermit for reserved ids 9501-10000 accepts only a plain ecrecover match with owner(), with
    no ERC-1271; transferOwnership replaces the owner (live, no code), and token 9502 is unclaimed, so the path
    is open. INFORMATIONAL PQ-17 migration notice (was LOW); refuter agreed. Reader edit after the card check: evidence-2
    now says only that token 9501 was claimed under an earlier owner, which its checks show.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimPermit (MadCanner.sol:2298) accepts only ecrecover == owner(); transferOwnership (1156) rotates; owner is a codeless EOA and 9502 is unclaimed at the block"
  claims: "8963dfa29de5c2ac6b90e208d048d529aa0f7e2f102303f07b30840b9be6c6e4"
related: []
---

## What happens

MadCanner lets a caller claim a reserved token, 9501 to 10000, with an ECDSA permit from its owner; the owner can claim them itself without one. If the owner's account takes real code, permits fail until a new owner is set. An EIP-7702 delegation keeps working.

## Evidence

- [claimPermit](https://etherscan.io/address/0x015aad288957bbd0811432d47123ec7cc8c13531#code) accepts a permit only if it recovers to owner(); transferOwnership lets the owner set a new one.
- [Token 9501](https://etherscan.io/tx/0x3a2a1369ec44288446b9c0a743186b2399383b8b2d922804186fc229dda25ae5) was claimed while another account was owner; ownership has changed hands since.

## Reviewer notes

### Mechanism

claimPermit (lines 2294-2301) takes token ids 9501 to 10000. A caller other than the owner must give a signature over the EIP-712 Permit(from, tokenId) with from = the caller; ECDSA.recover (tryRecover, lines 901-929, a plain ecrecover) must return owner(). _claim (lines 2303-2325) refuses an id already in ClaimMap, mints the id to the caller and its parts to the contract. The owner calling claimPermit skips the signature and mints to itself. Under EIP-8151 ecrecover returns nothing for an owner account with real code, tryRecover returns InvalidSignature and recover reverts, so every permit fails. Ownable.transferOwnership (lines 1156-1159, onlyOwner) installs a new owner, which also hands over withdraw and setTimersLock. At the block the owner is 0x1b89...522a, an account without code with nonce 3; at block 14,498,448 the owner was 0x8eba...1245, so ownership has already been moved once. Token 9501 is claimed and 9502 is not.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: tryRecover (lines 901-929) calls only ecrecover, and claimPermit compares the result with owner() directly (line 2298).
- Ruled out: a fixed gas amount to the precompile: the recovery is Solidity's ecrecover, which forwards all gas; the scanner found no gas constant.
- Ruled out: a closed path: claimPermit has no pause, window or fee guard; ClaimMap(9502) is false at the block, and the owner is a live account without code.
- Ruled out: a direct call for the same act: the owner can claim a reserved token itself without a signature (line 2296) and transfer it, but a claimer cannot claim one without the owner's permit, so the claimers' path depends on the stored key.
- Ruled out: a replay: the dossier lists none for this code, and the study's 90-day read shows no call to the address before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

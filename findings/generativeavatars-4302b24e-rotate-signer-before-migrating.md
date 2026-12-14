---
id: generativeavatars-4302b24e-rotate-signer-before-migrating
format: 2
title: Avatar whitelist mint stops if the owner account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the whitelist sale breaks if the owner account takes real code; the owner can hand ownership
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  name: GenerativeAvatars
  code: verified
  code_url: https://etherscan.io/address/0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x887e50815a297822da63fe892b827fb1a10c87ba'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 45
impact: liveness
action: Transfer ownership to a key that keeps signing passes before the owner account takes real code, or use the
  public sale.
evidence_level: source
checks:
- id: name
  source: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  file: GenerativeAvatars.sol
  line: 1951
  has: contract GenerativeAvatars is ERC4907AQueryable, Ownable {
  says: the verified contract is named GenerativeAvatars
  for:
  - name
- id: ecdsa
  source: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  file: GenerativeAvatars.sol
  lines:
  - 2021
  - 2025
  has: require (owner() == ecrecover(
  says: the pass is recovered with ecrecover and must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: wlfn
  source: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  file: GenerativeAvatars.sol
  line: 2196
  has: onlyWhitelisted(_v, _r, _s)
  says: mintWhitelist runs the signature check
  for:
  - evidence-1
  - what
- id: wlgate
  source: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  file: GenerativeAvatars.sol
  line: 2197
  has: require(whitelistSaleActive, "Whitelist sale paused");
  says: mintWhitelist requires the whitelist sale flag
  for:
  - what
- id: wloff
  call: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  fn: whitelistSaleActive()(bool)
  is: false
  says: the whitelist sale is off at the block
  for:
  - what
- id: flip
  source: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  file: GenerativeAvatars.sol
  lines:
  - 2043
  - 2044
  has: whitelistSaleActive = !whitelistSaleActive;
  says: the owner can turn the whitelist sale on
  for:
  - what
- id: owner
  call: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  fn: owner()(address)
  is: '0x887e50815a297822da63fe892b827fb1a10c87ba'
  says: the owner, which is also the pass signer
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ownercode
  code: '0x887e50815a297822da63fe892b827fb1a10c87ba'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: ownernonce
  nonce: '0x887e50815a297822da63fe892b827fb1a10c87ba'
  min: 1089
  says: the owner account has sent 1,089 transactions, so it is live
  for:
  - what
- id: cap
  call: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  fn: MAX_NONFREE_NFTS_PLUS_1()(uint256)
  is: 3001
  says: the cap on paid mints is 3,000
  for:
  - what
- id: capnow
  storage: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  slot: 23
  is: '0x00000000000000000000000000000000000000000000000000000000000002f3'
  says: totalNonFree is 755, so paid mints remain under the cap
  for:
  - what
- id: transfer
  source: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  file: GenerativeAvatars.sol
  lines:
  - 1901
  - 1903
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the signing key, to another account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: public
  source: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  file: GenerativeAvatars.sol
  lines:
  - 2217
  - 2218
  has: function mintPublic(uint256 _numberOfTokens) public payable callerIsUser nonReentrant {
  says: mintPublic mints without a signature when the public sale is on
  for:
  - action
  - what
- id: flippub
  source: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  file: GenerativeAvatars.sol
  lines:
  - 2040
  - 2041
  has: publicSaleActive = !publicSaleActive;
  says: the owner can turn the public sale on
  for:
  - action
  - what
- id: withdraw
  source: '0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1'
  file: GenerativeAvatars.sol
  lines:
  - 2106
  - 2107
  has: function withdraw() external onlyOwner nonReentrant {
  says: only the owner withdraws the sale proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4302b24e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: opening the public sale does not make passes verify, and after a handover the passes
    already signed by the old key still fail; say: passes signed by the owner key fail; the owner can hand ownership
    to a new key, which must sign fresh passes, or sell through the public sale instead. (the card was edited after
    this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GenerativeAvatars: passes must be signed by the owner key; dormant (whitelist off). Refuter objected
    to what-3; rewritten: old passes fail, a new owner key signs fresh ones, or the public sale. PQ-17 INFORMATIONAL.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: GenerativeAvatars: whitelist passes must be signed by the owner key; dormant (whitelist off), the owner can reopen, hand over ownership or use the public sale. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "5f87863903329a737ca5f598a52a591b8bba9d4d3fd919a9674881a649fb2664"
related: []
---

## What happens

Whitelist mints need a pass signed by the owner key, checked with ECDSA. The path is dormant: the whitelist sale is off, and the owner, a live account, can turn it on. If the owner takes real code its passes fail; it can give ownership to a new key that signs fresh passes, or use the public sale.

## Evidence

- [onlyWhitelisted](https://etherscan.io/address/0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1#code) requires the owner to equal the address ECDSA recovers from the pass.
- [transferOwnership](https://etherscan.io/address/0x4302b24ea1010b4cb4f1f056341334ccd2efd3c1#code) lets the owner hand ownership, and with it the signing key, to another account.

## Reviewer notes

### Mechanism

mintWhitelist (lines 2193-2213) runs the onlyWhitelisted modifier (lines 2019-2027), which requires owner() to equal ecrecover of keccak256(this, msg.sender) under the eth_signed prefix. The signer is therefore the owner itself, replaceable by transferOwnership (line 1901, onlyOwner). Guards on the path at the block: whitelistSaleActive is false (flipWhitelistSaleActive, onlyOwner, reopens it); totalNonFree is 755 against MAX_NONFREE_NFTS_PLUS_1 of 3001, settable by setMaxNonFreeNfts; a per-buyer aux flag; callerIsUser. The owner 0x887e...87ba has no code and nonce 1089, so it is live. The path calls no other contract. Sale proceeds stay in the contract and only the owner can withdraw them (line 2106); the contract holds 0 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: onlyWhitelisted has none (lines 2019-2027).
- Ruled out: a closed path: the whitelist sale is off but the live owner can flip it on, and 2,245 non-free mints remain under the cap.
- Ruled out: a rated issue: no constant gas is given to the precompile (it is a plain ecrecover), and the dossier lists no replay failing under the change alone.
- Ruled out: a direct path for the same act: mintPublic and airDrop mint without a pass, but at the public price or for free by the owner, not the whitelist sale itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

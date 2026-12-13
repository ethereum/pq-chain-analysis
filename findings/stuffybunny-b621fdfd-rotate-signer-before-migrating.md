---
id: stuffybunny-b621fdfd-rotate-signer-before-migrating
format: 2
title: NFT claim passes stop working if the pass signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the pass signer's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb621fdfdda960d9007705ce6e56afa7b8ddf26e4'
  name: StuffyBunny
  code: verified
  code_url: https://etherscan.io/address/0xb621fdfdda960d9007705ce6e56afa7b8ddf26e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xefd6e29ed1b602b4d0410bf008bd667562df1013'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the pass signer with setSignerAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb621fdfdda960d9007705ce6e56afa7b8ddf26e4'
  file: contracts/StuffyBunny.sol
  line: 67
  has: address signer = ecrecover(
  says: the claim pass is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb621fdfdda960d9007705ce6e56afa7b8ddf26e4'
  file: contracts/StuffyBunny.sol
  line: 75
  has: return signer == _ClaimsPassSigner;
  says: the recovered address must equal the stored pass signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xb621fdfdda960d9007705ce6e56afa7b8ddf26e4'
  file: contracts/StuffyBunny.sol
  line: 122
  has: isWhitelisted(claimable, whitelistClaimPass)
  says: whitelistClaimMint requires a valid claim pass
  for:
  - evidence-1
  - what
- id: signer
  storage: '0xb621fdfdda960d9007705ce6e56afa7b8ddf26e4'
  slot: '0x1c'
  is: '0x000000000000000000000000c01ac67ba14f13af4fcd5b4ba3784f39a703cda0'
  says: the stored pass signer is 0xc01a...cda0
  for:
  - what
- id: signercode
  code: '0xc01ac67ba14f13af4fcd5b4ba3784f39a703cda0'
  is: empty
  says: the pass signer's account has no code at the block
  for:
  - what
- id: rotate
  source: '0xb621fdfdda960d9007705ce6e56afa7b8ddf26e4'
  file: contracts/StuffyBunny.sol
  lines:
  - 304
  - 305
  has: function setSignerAddress(address newSigner) external onlyOwner {
  says: the owner can replace the pass signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xb621fdfdda960d9007705ce6e56afa7b8ddf26e4'
  fn: owner()(address)
  is: '0xefd6e29ed1b602b4d0410bf008bd667562df1013'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xefd6e29ed1b602b4d0410bf008bd667562df1013'
  is: 589
  says: the owner is a live account that has sent 589 transactions
  for:
  - evidence-2
- id: closed
  call: '0xb621fdfdda960d9007705ce6e56afa7b8ddf26e4'
  fn: privateMintIsOpen()(bool)
  is: false
  says: the claim mint is closed at the block
  for:
  - evidence-2
  - what
- id: reopen
  source: '0xb621fdfdda960d9007705ce6e56afa7b8ddf26e4'
  file: contracts/StuffyBunny.sol
  lines:
  - 227
  - 228
  has: privateMintIsOpen = !privateMintIsOpen;
  says: the owner can reopen the claim mint
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0xb621fdfdda960d9007705ce6e56afa7b8ddf26e4'
  file: contracts/StuffyBunny.sol
  lines:
  - 114
  - 115
  has: payable(_ContractVault).transfer(address(this).balance);
  says: 'the ETH the contract holds is the operator''s: the owner sends it to the vault'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b621fdfd, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StuffyBunny: the claim-pass mint checks each pass with ECDSA only against the stored signer (slot
    0x1c), no ERC-1271 path; the mint is closed at the block (3,084 of 5,000 minted) but the owner, a live account,
    can reopen it and replace the signer with setSignerAddress. A key-rotation notice: re-rated from the study''s
    LOW to INFORMATIONAL (PQ-17). whose operator backed by withdraw. Refuter agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6ec4f2cd09028e03ba4071fbad52bae8d71403cfa6ffccbab6797d57b51fcfa5"
related: []
---

## What happens

StuffyBunny mints NFTs to holders of a claim pass that one stored key signs, checked with ECDSA only. The claim mint is closed at this block; the owner can reopen it. If the signer's account takes real code, passes stop working; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xb621fdfdda960d9007705ce6e56afa7b8ddf26e4#code) recovers each claim pass with ecrecover and accepts it only if it matches the stored signer.
- The [owner](https://etherscan.io/address/0xefd6e29ed1b602b4d0410bf008bd667562df1013) can replace the signer with setSignerAddress and reopen the closed claim mint.

## Reviewer notes

### Mechanism

whitelistClaimMint (lines 118-153) runs the isWhitelisted modifier (lines 78-89), which hashes (claimable, msg.sender) and calls _isVerifiedWhitelistClaimPass (lines 63-76): ecrecover on (v, r, s), compared with the private _ClaimsPassSigner (storage slot 28, 0xc01a...cda0 at the block, an account with no code and nonce 0). The mint also requires privateMintIsOpen, false at the block. setSignerAddress (lines 304-306, onlyOwner) replaces the signer; togglePresaleMint and setParams (onlyOwner) reopen the claim mint. The owner 0xefd6...1013 is an account with no code and nonce 589. Sale proceeds leave through withdraw (onlyOwner, to the vault) and the PaymentSplitter payees. The public openMint path needs no signature and is also closed at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _isVerifiedWhitelistClaimPass has none (lines 63-76).
- Ruled out: a closed path for good: privateMintIsOpen is false, but the owner is a live account (nonce 589) that can reopen it with togglePresaleMint.
- Ruled out: a rated issue: no fixed gas amount (plain ecrecover) and no signature another party already acted on; the owner can close the mint or replace the signer at any time.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

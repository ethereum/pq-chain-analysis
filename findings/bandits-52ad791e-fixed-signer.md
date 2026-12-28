---
id: bandits-52ad791e-fixed-signer
format: 2
title: Bandits private mint stops if its fixed signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the private mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  name: Bandits
  code: verified
  code_url: https://etherscan.io/address/0x52ad791ed49d4d8b0e2d029a381f703f57e37614#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf0492a8c289e9392e5c74af00825fc9ad7fde331'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
unfixed: third-party
action: Use reserveNft for any further whitelist mints if the signing key's account takes real code; that key cannot
  be replaced.
evidence_level: source
checks:
- id: ecr
  source: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  file: Bandits.sol
  line: 161
  has: address signatory = ecrecover(digest, v, r, s);
  says: the private mint recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  file: Bandits.sol
  line: 162
  has: require(signatory == admin, "Invalid signatory");
  says: the recovered address must equal the stored admin
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  file: Bandits.sol
  line: 44
  has: admin = _admin;
  says: admin is set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: decl
  source: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  file: Bandits.sol
  line: 27
  has: address private admin;
  says: admin is a private variable with no getter or setter of its own
  for:
  - action
  - evidence-1
  - justification
  - what
- id: adminslot
  storage: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  slot: '0xb'
  is: '0x000000000000000000000000449d685a27161c70e8994967152ba0af3bfc2b00'
  says: the signing key is 0x449d...2b00
  for:
  - what
- id: admincode
  code: '0x449d685a27161c70e8994967152ba0af3bfc2b00'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: priv
  call: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  fn: privateSale()(bool)
  is: false
  says: the private sale is off
  for:
  - what
- id: supply
  call: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  fn: totalSupply()(uint16)
  is: 3200
  says: 3,200 tokens are minted
  for:
  - what
- id: maxs
  call: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  fn: MAX_SUPPLY()(uint16)
  is: 3333
  says: the maximum supply is 3,333
  for:
  - what
- id: resv
  call: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  fn: RESEVE_AMOUNT()(uint16)
  is: 133
  says: 133 are reserved, so user mints are capped at 3,200
  for:
  - what
- id: capcheck
  source: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  file: Bandits.sol
  line: 141
  has: totalSupply() + _numberOfTokens <= MAX_SUPPLY - RESEVE_AMOUNT,
  says: a private mint must stay within the maximum supply less the reserve
  for:
  - what
- id: setpriv
  source: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  file: Bandits.sol
  line: 50
  has: function setPrivateSaleStatus(bool status) external onlyOwner
  says: the owner can turn the private sale on
  for:
  - evidence-2
  - what
- id: setcount
  source: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  file: Bandits.sol
  lines:
  - 62
  - 66
  has: MAX_SUPPLY = _max_supply;
  says: the owner can raise the maximum supply
  for:
  - evidence-2
  - what
- id: reserve
  source: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  file: Bandits.sol
  lines:
  - 172
  - 183
  has: _safeMint(account, tokenId);
  says: reserveNft, onlyOwner, mints to any account without a signature
  for:
  - action
  - evidence-2
- id: owner
  call: '0x52ad791ed49d4d8b0e2d029a381f703f57e37614'
  fn: owner()(address)
  is: '0xf0492a8c289e9392e5c74af00825fc9ad7fde331'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  nonce: '0xf0492a8c289e9392e5c74af00825fc9ad7fde331'
  min: 91
  says: the owner is a live account that has sent 91 transactions
  for:
  - action
  - evidence-2
  - what
- id: "who-sends"
  source: "0x52ad791ed49d4d8b0e2d029a381f703f57e37614"
  file: "Bandits.sol"
  line: 165
  has: "_safeMint(msg.sender, mintedCount + i);"
  says: "mintByUserPrivate acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-52ad791e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Bandits: mintByUserPrivate accepts a mint only if ecrecover returns the stored admin key, set only
    in the constructor; nothing replaces it. Moved to fixed-signer, PQ-17, INFORMATIONAL. Dormant at the block (private
    sale off, cap reached); the owner (account without code, 91 transactions) can reopen it and mints without a
    signature by reserveNft. Candidate: who holds the admin key is open. Refuter agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bandits.sol 161-162 requires ecrecover to return admin, written only in the constructor (line 44); priv and supply read the private sale off and its cap reached"
  claims: "05008b05d3b02f847e76ffa58f0aff91d1529a418a2768e0dc94d4c14415b57d"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The private mint is a refused act, dormant behind owner-only switches; reserveNft mints without a signature, so nobody is stranded; the signer is constructor-only; all 17 checks pass."
  claims: "c2eca44bfd28908b85d543feb6311fc281fe9b4ce8f4bcccbb5993c144b283d6"
related: []
---

## What happens

Bandits mints NFTs in its private sale only with an ECDSA signature of one admin key that no function can replace. If that account takes real code, private minting stops. Allowlisted buyers cannot make it vouch. The private sale is off and its cap reached; the owner can reopen both.

## Evidence

- [mintByUserPrivate](https://etherscan.io/address/0x52ad791ed49d4d8b0e2d029a381f703f57e37614#code) recovers the signer with ecrecover and requires it to equal admin, which only the constructor sets.
- The [owner](https://etherscan.io/address/0xf0492a8c289e9392e5c74af00825fc9ad7fde331) can turn the private sale on, raise the cap, and mint to any account with reserveNft without a signature.

## Reviewer notes

### Mechanism

mintByUserPrivate (Bandits.sol, lines 131-170) requires privateSale, one mint per sender, tx.origin == msg.sender and totalSupply + n <= MAX_SUPPLY - RESEVE_AMOUNT, builds an EIP-712 digest of (sender, n), recovers it with ecrecover and requires the result to equal the private variable admin (slot 11, 0x449d...2b00, an account without code at the block). admin is written only in the constructor (line 44); no function of the contract or its bases writes it, and the contract is not a proxy. At the block privateSale is false and totalSupply is 3,200 = 3,333 - 133, so both user mint paths are capped; the owner (an account without code, nonce 91) can call setPrivateSaleStatus and setCount to reopen them, and reserveNft mints to any account without a signature. Amended text: allowlisted buyers need the key's signature and lose the private mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: mintByUserPrivate has none (lines 161-162).
- Ruled out: a setter for admin: the name appears only at lines 27, 44 and 162 of the verified sources, so the row's claim that the key can be rotated through ownership is wrong: ownership moves the owner, not the signing key.
- Ruled out: a closed path: the private sale is off and the cap is reached, but the owner is a live account (nonce 91) and setPrivateSaleStatus and setCount are onlyOwner.
- Ruled out: the dossier lists 314 recoveries in 2022 (blocks 15,310,221 to 15,315,235), all of 0x449d...2b00, the stored admin; no replay or gas constant is listed, so nothing breaks under the change by itself.
- Who holds the signing key 0x449d…2b00 is not read. The finding doesn't rest on it: the buyer sends the mint, and the digest names that buyer (one mint per sender).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: #6036: the open question is answered as not needed, and moved to Checks.

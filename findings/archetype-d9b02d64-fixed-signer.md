---
id: archetype-d9b02d64-fixed-signer
format: 2
title: Bessarion referral mints fail if the fixed affiliate signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the affiliate signer takes real code; plain mints need no signature, and nothing replaces
  the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9b02d64fa09334e52f4778b43db7aa51d3efc48'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0x4a92f3f55e1eb33c01f04d98457297fc161621f6#code
  proxy_of: '0x4a92f3f55e1eb33c01f04d98457297fc161621f6'
  copies: 1
  admin: '0x84bd2dd1a477bbf1487a6cbd6aead7eb865e0ff2'
value:
  usd: 6
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the affiliate signer's account free of real code, or start a new collection with another signer; this
  one cannot change it.
evidence_level: source
checks:
- id: aff
  source: '0x4a92f3f55e1eb33c01f04d98457297fc161621f6'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 388
  - 401
  has: if (signer != affiliateSigner) {
  says: the recovered signer must be the stored affiliate signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: call
  source: '0x4a92f3f55e1eb33c01f04d98457297fc161621f6'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 191
  - 198
  has: if (args.affiliate != address(0)) {
  says: the check runs only when an affiliate is named
  for:
  - justification
  - what
- id: init
  source: '0x4a92f3f55e1eb33c01f04d98457297fc161621f6'
  file: contracts/Archetype.sol
  lines:
  - 61
  - 99
  has: config = config_;
  says: the one-time setup writes the configuration, the signer included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wd
  source: '0x4a92f3f55e1eb33c01f04d98457297fc161621f6'
  file: contracts/Archetype.sol
  lines:
  - 278
  - 280
  has: ArchetypeLogic.withdrawTokens(config, _ownerBalance, _affiliateBalance, owner(), tokens);
  says: what is held is the owner's, the platform's and the affiliates' balance
  for:
  - whose
- id: clone
  bytecode: '0xd9b02d64fa09334e52f4778b43db7aa51d3efc48'
  has: 363d3d373d3d3d363d734a92f3f55e1eb33c01f04d98457297fc161621f65af43d82803e903d91602b57fd5bf3
  says: the address delegates to a target fixed in its code
  for:
  - action
  - evidence-2
  - justification
- id: name
  call: '0xd9b02d64fa09334e52f4778b43db7aa51d3efc48'
  fn: name()(string)
  is: bessarion - songs for the terminally online
  says: the collection
  for:
  - what
- id: supply
  call: '0xd9b02d64fa09334e52f4778b43db7aa51d3efc48'
  fn: totalSupply()(uint256)
  is: 7
  says: 7 tokens are minted
  for:
  - what
- id: max
  call: '0xd9b02d64fa09334e52f4778b43db7aa51d3efc48'
  fn: maxSupply()(uint32[])
  is:
  - 400
  says: the cap is 400
  for:
  - what
- id: key
  call: '0xd9b02d64fa09334e52f4778b43db7aa51d3efc48'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000001200000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa938300000000000000000000000084bd2dd1a477bbf1487a6cbd6aead7eb865e0ff2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000043697066733a2f2f62616679626569656375323279336d36776d3764696b357470796979656f6871726333736b74716c72667870356a65683562756f6f6e74716e6f6d2f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  says: 'the configuration at the block: affiliate signer 0x1f285dd5, affiliate fee 0, affiliate discount 0'
  for:
  - what
- id: invite
  call: '0xd9b02d64fa09334e52f4778b43db7aa51d3efc48'
  data: '0xa5aa4aa40000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000649a1a6500000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000ffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the public list: 0.01 ETH, started, ends in 2106, 4 for each wallet'
  for:
  - what
- id: keycode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer has no code
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d9b02d64, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed; the list''s end and limit corrected in the notes'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter agreed; the list's end and limit corrected in the notes"
  claims: "0c6b369da5947f1adb72d2c80580d0d86b7fc8c24b53c0d6fbac73b1445de41b"
related: []
---

## What happens

This collection mints songs. A mint that names an affiliate needs a signature from one key, set at deployment. If that key's account takes real code, those mints revert, and the buyer cannot make it vouch. Mints that name no affiliate still work: the public list is open, with 7 of 400 minted.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x4a92f3f55e1eb33c01f04d98457297fc161621f6#code) reverts unless the signature over the affiliate's address recovers to the stored signer.
- [This address](https://etherscan.io/address/0xd9b02d64fa09334e52f4778b43db7aa51d3efc48#code) is a clone of fixed code; only its one-time setup writes the signer.

## Reviewer notes

### Mechanism

The address is a 45-byte clone of Archetype 0x4a92f3f5, so its code cannot change. mint, mintToken, mintTo and batchMintTo call ArchetypeLogic.validateMint; when the affiliate is not zero it calls validateAffiliate, which recovers the signer of the affiliate's address with solady's ECDSA and requires config.affiliateSigner. config is written whole in initialize (Archetype.sol lines 61-99, a one-time initializer); the owner's setters write other fields. The buyer sends the mint and cannot make the affiliate signer vouch: third-party.

State: open. The public list (key 0) costs 0.01 ETH, started in June 2023, allows 4 for each wallet and ends in 2106; 7 of 400 are minted. The affiliate fee and the affiliate discount are both 0 at the block, so a referral brings nobody money today; the owner can set both. The affiliate signer is the same account that other Archetype collections use (0x1f285dd5).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: a setter or upgrade for the key: config.affiliateSigner is written only by initialize; the clone's target is fixed.
- Ruled out: mints stopping: the check runs only when an affiliate is named.
- Ruled out: what a direct call can replace: a mint without an affiliate pays no affiliate, so it is a different act.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that uses it.
- Ruled out: a fixed gas amount: the recovery forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.

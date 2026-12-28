---
id: contract-8dd4bce3-fixed-signer
format: 2
title: RWAY free and presale mints stop if their fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the free or presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  code: bytecode
  code_url: https://etherscan.io/address/0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code; this contract cannot replace that key.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  has: 73e68be8d5788646a3c9fd61fec32c2df27e23fe46
  says: the code pushes the fixed signer address as a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: freemint-sel
  selector: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  fn: freeMint(address,uint32,uint256,uint8,bytes32,bytes32)
  says: the contract has the signed free-mint function
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 path
  for:
  - notes
- id: allgas
  bytecode: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  has: 5afa
  says: the static call to the precompile passes all remaining gas
  for:
  - notes
- id: signer-code
  code: '0xe68be8d5788646a3c9fd61fec32c2df27e23fe46'
  is: empty
  says: the fixed signer's account has no code at the block
  for:
  - action
  - what
- id: active
  call: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  fn: isFreeMintActive()(bool)
  is: 'false'
  says: free mint is off
  for:
  - what
- id: minted
  call: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  fn: FreeMintSupplyMinted()(uint256)
  is: '3'
  says: 3 free mints made
  for:
  - what
- id: cap
  call: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  fn: freeMintMaxSupply()(uint256)
  is: '3'
  says: free-mint cap is 3
  for:
  - what
- id: owner
  call: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  fn: owner()(address)
  is: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
  says: the owner
  for:
  - what
- id: owner-code
  code: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: toggle-owner
  call: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  data: '0xff12ec74'
  from: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
  is: 0x
  says: the owner can toggle free mint
  for:
  - what
- id: toggle-other
  call: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  data: '0xff12ec74'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can toggle it
  for:
  - what
- id: setcap-owner
  call: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  from: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
  says: the owner can raise the free-mint cap
  data: '0x76896d8c000000000000000000000000000000000000000000000000000000000000000a'
  is: 0x
  for:
  - what
- id: two-callers
  bytecode: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  has: 612a8e
  says: the verify routine at 0x2a8e is jumped to (two call sites)
  for:
  - what
- id: presale-sel
  bytecode: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  has: 63565a8acd
  says: the signed presale mint is in the dispatcher
  for:
  - what
- id: presale-off
  call: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  data: '0x565a8acd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Sorry, presale is not active
  says: presale mint is off
  for:
  - what
- id: mintday-owner
  call: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  data: '0xd7b4c4660000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
  is: 0x
  says: the owner can open the presale day
  for:
  - what
- id: mintday-other
  call: '0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a'
  data: '0xd7b4c4660000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner
  for:
  - what
- id: "who-sends"
  call: "0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a"
  data: "0x8764dfad000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Free mint is not active"
  says: "an account with no role is stopped only by the closed sale, not for who it is"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-8dd4bce3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title/what-2/what-3: the same fixed signer also gates the signed presale mint (0x565a8acd), off
    now (saleDay 0) but owner-reopenable via setMintDay; card should say free and presale mints stop (the card was
    edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified RWAY NFT: one verify routine (0x2a8e) compares the recovered signer with a constant
    in the code (0xe68be8d5, plain), recovered with all gas, no setter, no ERC-1271 path. Re-rated from MEDIUM to
    INFORMATIONAL PQ-17. The refuter''s objection is corrected: the card now names both signed mints, the free mint
    (cap of 3 reached) and the paid presale mint (off), which the live owner can reopen. Stays a candidate (bytecode
    only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer 0xe68b\u2026fe46 is a bytecode constant, no ERC-1271; freeMint and presale mint are off but owner-reopenable (node checks all ok); symbol() returns RWAY"
  claims: "181f97b635d4987525226d9761a91fc6a63bc0362e1b0b6211b0329b672fe2d1"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: freeMint 0x8764dfad and presale 0x565a8acd verify ecrecover against constant 0xe68be8d5 (bytecode), no setter or 1271; both off, owner can reopen; signer no code; buyers lose, unfixed third-party"
  claims: "884e4ea8fcb58ab9988a29f5bb246158f48c47cfa290ac474e93895afd16c97f"
related: []
---

## What happens

This NFT contract's free mint and paid presale mint accept a signature only from one address written into its code. If that account takes real code, both mints fail. Buyers cannot make it vouch. Both are off now (free mint's cap of 3 is reached); the owner can reopen them.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x8dd4bce33f4f9c8dccf28dbfa994f3829679b58a#code) holds the signer address as a constant beside the free-mint function.

## Reviewer notes

### Mechanism

Unverified bytecode. freeMint(address,uint32,uint256,uint8,bytes32,bytes32) (selector 0x8764dfad) builds a digest and the helper at pc 10894 pushes the constant 0xe68be8d5788646a3c9fd61fec32c2df27e23fe46, calls ecrecover through STATICCALL with all remaining gas (GAS before STATICCALL at pc 14005), and compares the result with EQ (pc 10993). No storage slot holds the signer, so no function replaces it. The owner (an EOA) can toggle free mint and set its supply caps. The same verify routine (0x2a8e) is also called from the paid presale mint (selector 0x565a8acd), which is off while saleDay is 0; the owner can open it with setMintDay (0xd7b4c466). Amended text: buyers need the key's signature and lose the free or presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the precompile call passes GAS (all remaining gas), not a constant.
- Ruled out: ERC-1271: no isValidSignature selector 0x1626ba7e in the code.
- Ruled out: path closed for good: free mint is inactive and its cap reached, but the owner can toggle it and raise the caps (simulated calls from the owner succeed).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

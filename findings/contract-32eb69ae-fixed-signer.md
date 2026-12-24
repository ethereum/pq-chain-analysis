---
id: contract-32eb69ae-fixed-signer
format: 2
title: Pilot NFT mints stop for good if the voucher signer takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32eb69ae538e1eec3a6cd0123352af23ae656e32'
  code: bytecode
  code_url: https://etherscan.io/address/0x32eb69ae538e1eec3a6cd0123352af23ae656e32#code
  copies: 4
  family: 05ce67fee499c1655e3f97edc5b963bd
  upgradeable: 'no'
  admin: '0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the voucher signer's account free of real code, or deploy a new contract with another signer before
  it migrates.
evidence_level: bytecode
checks:
- id: signer
  call: '0x32eb69ae538e1eec3a6cd0123352af23ae656e32'
  fn: signer()(address)
  is: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  says: the contract's voucher signer is 0xc90a…ef5f
  for:
  - action
  - justification
- id: immut
  bytecode: '0x32eb69ae538e1eec3a6cd0123352af23ae656e32'
  has: 7f000000000000000000000000c90a5663326637d6c852258400ca9643ca4aef5f16
  says: the signer is a constant pushed from the runtime code, not a storage value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x32eb69ae538e1eec3a6cd0123352af23ae656e32'
  has: '6662616420736967'
  says: a recovered address that differs from the signer reverts with "bad sig"
  for:
  - evidence-1
  - justification
  - what
- id: mint
  selector: '0x32eb69ae538e1eec3a6cd0123352af23ae656e32'
  fn: mintPilotNFT(uint256,string,uint256,bytes)
  says: the signed mint function is present
  for:
  - what
- id: no1271
  bytecode: '0x32eb69ae538e1eec3a6cd0123352af23ae656e32'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: eoa
  code: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  is: empty
  says: the signer has no code at the block
  for:
  - action
- id: allgas
  bytecode: '0x32eb69ae538e1eec3a6cd0123352af23ae656e32'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to precompile 1 is a STATICCALL with all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: "who-sends"
  call: "0x32eb69ae538e1eec3a6cd0123352af23ae656e32"
  data: "0x34b74c8100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000161000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "ECDSA: invalid signature"
  says: "any account can send mintPilotNFT: a plain one is stopped by the signature check, not by who it is"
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
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Metaero Pilot NFT: mintPilotNFT mints only on a voucher that recovers to an immutable
    signer (0xc90a5663, plain), no setter, proxy or ERC-1271; neither the owner contract nor the signer mints without
    a voucher (PQ-17, not PQ-19); minting can still run (no pause, holds one mint''s 250 METAR airdrop). Re-rated
    from MEDIUM to INFORMATIONAL PQ-17. The refuter was unsure only whether the recovery''s gas is fixed; reader
    addition: a bytecode check shows the STATICCALL to precompile 1 passes all remaining gas. Stays a candidate
    (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer 0xc90a\u2026ef5f is a PUSH32 constant compared before a \"bad sig\" revert, there is no 1626ba7e and the signer has no code; name() returns Metaero Pilot"
  claims: "39da16107826c20185f3c42cffed50bf069fbf157b1b9adfcf7d314bb3aa465b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "033b111bdb84b5767033c4562c199ce4532875779990cac9b8b9fb8123108bb2"
related: []
---

## What happens

This Metaero Pilot NFT contract mints a pilot NFT only with a voucher signed by one key fixed in its code. If that signer's account takes real code, every new mint is refused. Minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x32eb69ae538e1eec3a6cd0123352af23ae656e32#code) compares the recovered signer with a constant address and reverts with "bad sig".

## Reviewer notes

### Mechanism

mintPilotNFT(uint256,string,uint256,bytes) (selector 0x34b74c81) hashes its arguments as an Ethereum signed message, recovers the signer with OpenZeppelin ECDSA (STATICCALL to precompile 1 with all remaining gas), and requires it to equal the immutable 0xc90a5663326637d6c852258400ca9643ca4aef5f (PUSH32 at 0x853), else reverts "bad sig". It then mints to the caller and, when the contract holds at least airdropPerPilot METAR, sends that amount. signer() returns the same constant; there is no setter, no proxy and no DELEGATECALL, so only a new deployment changes the signer. The signer is an account with no code and 78 transactions at the block. The recovery's STATICCALL to precompile 1 passes GAS (all remaining gas), so EIP-8151's price alone breaks nothing. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 fallback for a signer with code: selector 0x1626ba7e is absent from the code.
- Ruled out: Fixed-gas recovery: the precompile call forwards GAS, not a constant.
- Ruled out: Direct call by the signer instead of a voucher: no caller check stands in for the signature in mintPilotNFT (decompiled reading).
- Ruled out: The owner 0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14 is a contract carrying the same signer as an immutable; it is a separate address and row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).

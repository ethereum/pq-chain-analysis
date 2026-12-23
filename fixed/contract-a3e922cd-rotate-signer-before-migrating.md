---
id: contract-a3e922cd-rotate-signer-before-migrating
format: 2
title: Punk pack claims stop if their signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  code: bytecode
  code_url: https://etherscan.io/address/0xa3e922cd803b0ea7b981e40de654155ea6803fff#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9682434bc17d9167fec337308be82fcd5d58bc85'
value:
  usd: 3
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the authorized signer with setAuthorizedSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: claim-sel
  selector: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  fn: claim(uint256,uint256[],uint256,bytes)
  says: the code has the claim function
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  has: 600f546001600160a01b03828116911614
  says: claim compares the recovered address with the signer kept in storage slot 15
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  fn: authorizedSigner()(address)
  is: '0x86d14C725B325eF61c84e8D0dE7835539ef2aa26'
  says: the stored signer is 0x86d1...aa26
  for:
  - what
- id: signer-slot
  storage: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  slot: '0xf'
  is: '0x00000000000000000000000086d14c725b325ef61c84e8d0de7835539ef2aa26'
  says: slot 15, the one claim compares with, holds the signer
  for:
  - notes
- id: punk-owner
  bytecode: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  has: 7f00000000000000000000000070dd7c326682d3d78be94c7bc5c4bf0be366abd26001600160a01b0316636352211e
  says: claim asks the punks contract who owns each punk id
  for:
  - what
- id: punks
  call: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  fn: punksContract()(address)
  is: '0x70dD7C326682D3d78BE94c7bc5c4bF0bE366abD2'
  says: the punks contract it checks
  for:
  - notes
- id: set-sel
  selector: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  fn: setAuthorizedSigner(address)
  says: the code has a function to replace the signer
  for:
  - action
  - evidence-2
- id: set-owner
  bytecode: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  has: 5b611ec161256a56
  says: setAuthorizedSigner first runs the owner check
  for:
  - action
  - evidence-2
  - justification
- id: set-write
  bytecode: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  has: 600f80546001600160a01b031916
  says: setAuthorizedSigner writes the new address into slot 15
  for:
  - action
  - evidence-2
  - justification
- id: only-owner
  bytecode: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  has: 5b6005546001600160a01b031633146110e757
  says: the owner check compares the caller with the owner in slot 5
  for:
  - notes
- id: owner
  call: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  fn: owner()(address)
  is: '0x9682434bC17d9167Fec337308be82FCd5D58bc85'
  says: the owner is 0x9682...bc85
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x9682434bc17d9167fec337308be82fcd5d58bc85'
  min: 467
  says: the owner has sent at least 467 transactions, so it is an account in use
  for:
  - evidence-2
  - justification
  - what
- id: pack1
  storage: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  slot: '0xbbc70db1b6c7afd11e79c0fb0051300458f1a3acb8ee9789d9b6b26c61ad9bca'
  is: '0x00000000000000000000000000000001000000006a3114a3000000006a2beaab'
  says: pack 1 has its claim flag set and a window from 2026-06-12 (0x6a2beaab) to 2026-06-16 (0x6a3114a3)
  for:
  - what
- id: window-start
  bytecode: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  has: 5b60038101546001600160401b0316421015
  says: claim reverts before the pack's start time
  for:
  - what
- id: window-end
  bytecode: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  has: 5b6003810154600160401b90046001600160401b03161580159061135d57506003810154600160401b90046001600160401b03164211
  says: claim reverts after a nonzero end time
  for:
  - what
- id: window-owner
  bytecode: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  has: 5b61180e61256a56
  says: setSaleWindow, which rewrites the start and end, first runs the owner check
  for:
  - what
- id: withdraw-owner
  bytecode: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  has: 5b61106e61256a56
  says: withdraw first runs the owner check
  for:
  - whose
- id: withdraw-send
  bytecode: '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  has: 5b6040515f90339047908381818185875af1
  says: withdraw sends the whole balance to the caller
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa3e922cd803b0ea7b981e40de654155ea6803fff'
  is: '1500000000000000'
  says: the contract holds 0.0015 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a3e922cd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: V0PunksWardrobePacks (unverified): claim takes a voucher only if ECDSA recovers it to the signer
    in slot 15; the live owner replaces it with setAuthorizedSigner and can reopen the ended claim windows. Candidate
    on bytecode. PQ-17, INFORMATIONAL (re-rated from LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: claim compares ecrecover result with slot 15 signer, no 1271 selector; owner-gated setAuthorizedSigner writes slot 15; pack 1 window ended 2026-06-16, setSaleWindow can reopen"
  claims: "aa080829c71b109517eec4661509d1524c565e1151bc9a181a9c4a4aa3db7e4a"
related: []
---

## What happens

Holders of V0 Punks claim packs here with a voucher from one stored key, checked with ECDSA. Claims are closed since the window ended in June 2026; the owner can reopen it. If the signer's account takes real code, no claim passes; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xa3e922cd803b0ea7b981e40de654155ea6803fff#code) recovers the voucher's signer with ECDSA and reverts unless it is the stored signer; it has no ERC-1271 path.
- [setAuthorizedSigner](https://etherscan.io/address/0xa3e922cd803b0ea7b981e40de654155ea6803fff#code) lets the owner, an account in use, replace the signer.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. claim(uint256,uint256[],uint256,bytes) (dispatch 0x04e9, body 0x1279): requires the pack configured (mapping slot 0x0b), its claim flag (pack struct slot 0x0a, word 3, bit 128), start <= now (0x12f6) and end == 0 or now <= end (0x1327). It hashes an EIP-712 struct (typehash 0x7c26d282...) over the pack id, the punk ids, an amount and CALLER, rejects a digest already used (mapping 0x11), recovers it with an OpenZeppelin-style ECDSA recover (0x2ccf -> precompile 1 with all gas at 0x3a32) and reverts unless the result is nonzero and equals slot 0x0f (authorizedSigner, 0x86d1...aa26) at 0x14e4. It then marks the digest used and requires the caller to own each punk id on the punks contract 0x70dd...abd2 (ownerOf). setAuthorizedSigner (0x1eb9) is onlyOwner (0x256a compares CALLER with slot 5) and writes slot 0x0f. setSaleWindow (0x1806) is onlyOwner and rewrites word 3's start and end. Pack 1 has its claim flag set and a window from 2026-06-12 to 2026-06-16, so claims are dormant at the block; the owner 0x9682...bc85 (an account with an EIP-7702 delegation and nonce 467) can reopen them. withdraw (0x1066) is onlyOwner and sends the whole balance to the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the bytecode holds no isValidSignature selector 1626ba7e.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL to precompile 1 with GAS (all gas), at 0x3a31.
- Ruled out: implementation code nobody uses: the address is not a proxy target in the dossier, and it is initialized itself (owner, signer and two packs set at the block).
- Ruled out: a voucher another party relies on: vouchers are bound to the caller who has not acted yet, and the owner can already void them all by replacing the signer, so migration adds nothing that changes this from a notice.
- Ruled out: other recovery paths: the recover routine (0x2ccf) is reached only from claim; mint and the owner's reservePacks give packs without a signature, so the sale itself does not depend on the key.
- Ruled out: pack 3: configured but its claim flag is off at the block, so only pack 1 is claimable once a window is reopened.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: pixelmonevolution-743776e5-rotate-signer-before-migrating
format: 2
title: Pixelmon evolution signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Evolution is off now, but the owner can set a new signer and replace it later.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x743776e5a345fe62d7d85282407c94e616a03176'
  name: PixelmonEvolution
  code: verified
  code_url: https://etherscan.io/address/0x743776e5a345fe62d7d85282407c94e616a03176#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeff2c736bd99e8c30e0e81099aebd893d8c71252'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: If evolution reopens, replace the signer with setSignerAddress before moving the signer's account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x743776e5a345fe62d7d85282407c94e616a03176'
  file: contracts/PixelmonEvolution/PixelmonEvolution.sol
  line: 316
  has: return ECDSA.recover(digest, signature);
  says: the signature is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: evolve-sig
  source: '0x743776e5a345fe62d7d85282407c94e616a03176'
  file: contracts/PixelmonEvolution/PixelmonEvolution.sol
  lines:
  - 221
  - 223
  has: if (signer != SIGNER) {
  says: evolvePixelmon reverts unless the recovered address equals SIGNER
  for:
  - evidence-1
  - what
  - whose
- id: burn
  source: '0x743776e5a345fe62d7d85282407c94e616a03176'
  file: contracts/PixelmonEvolution/PixelmonEvolution.sol
  line: 225
  has: SERUM_CONTRACT.safeBatchTransferFrom(msg.sender, BURNER_ADDRESS, serumIds, serumAmounts, "");
  says: the caller's Serum is sent to the burn address
  for:
  - what
  - whose
- id: setter
  source: '0x743776e5a345fe62d7d85282407c94e616a03176'
  file: contracts/PixelmonEvolution/PixelmonEvolution.sol
  lines:
  - 161
  - 163
  has: function setSignerAddress(address signer) external onlyOwner {
  says: the owner can replace SIGNER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x743776e5a345fe62d7d85282407c94e616a03176'
  fn: SIGNER()(address)
  is: '0x000000000000000000000000000000000000dEaD'
  says: the signer is the dead address at the block
  for:
  - justification
  - what
- id: owner
  call: '0x743776e5a345fe62d7d85282407c94e616a03176'
  fn: owner()(address)
  is: '0xeff2c736bd99e8c30e0e81099aebd893d8c71252'
  says: the owner that can set the signer
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0xeff2c736bd99e8c30e0e81099aebd893d8c71252'
  is: 989
  says: the owner is a live account that has sent 989 transactions
  for:
  - justification
- id: mint-refused
  call: '0x32973908faee0bf825a343000fe412ebe56f802a'
  fn: mintEvolvedPixelmon(address,uint256)
  args:
  - '0x743776e5a345fe62d7d85282407c94e616a03176'
  - '2'
  from: '0x743776e5a345fe62d7d85282407c94e616a03176'
  reverts_with: '0x4d638781'
  says: the Pixelmon collection refuses mints from this contract (UnauthorizedEvolution)
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-743776e5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PixelmonEvolution (verified): evolution needs an ECDSA signature from SIGNER, which the owner (a
    live account) replaces with setSignerAddress. Moved fixed-signer MEDIUM -> rotate-signer-before-migrating INFORMATIONAL
    PQ-17 (migration notice). Dormant: SIGNER is the dead address and the Pixelmon collection refuses this contract''s
    mints; its owners could reopen both. Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: evolvePixelmon requires ECDSA signer == SIGNER (PixelmonEvolution.sol:221,316), settable by owner (:161); SIGNER dead and mint refused on node"
  claims: "56fb21ee421ed0e695073fd2e57fdf66ac4eea6996159e4339b94304bcf1cb82"
related: []
---

## What happens

Holders evolve a Pixelmon by burning Serum with a permit the stored signer gives over ECDSA. The signer is now the dead address and the collection refuses mints from here, so evolution is off. If it reopens, a signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [evolvePixelmon](https://etherscan.io/address/0x743776e5a345fe62d7d85282407c94e616a03176#code) reverts unless the ECDSA-recovered address equals SIGNER, which the owner sets with setSignerAddress.

## Reviewer notes

### Mechanism

evolvePixelmon (lines 181-255) checks the caller's nonce, recovers an EIP-712 signature with OpenZeppelin ECDSA.recover (line 316) and reverts with InvalidSignature unless the recovered address equals SIGNER (line 221). It then burns the caller's Serum, mints evolved Pixelmon to the contract and stakes both. setSignerAddress (lines 161-163, onlyOwner) replaces SIGNER. At block 26,438,999 SIGNER is 0x...dEaD, so no signature passes, and the Pixelmon collection reverts mintEvolvedPixelmon from this contract with UnauthorizedEvolution. The owner is an account with no code and nonce 989, so it can still call setSignerAddress.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed-signer, the old root issue: SIGNER has an owner-only setter (lines 161-163) and the owner is a live account without code.
- Ruled out: an ERC-1271 path for a signer with code: recoverSignerFromSignature only calls ECDSA.recover (line 316).
- Ruled out: path closed for good: this contract's owner can set a new signer and the collection's owner (an account without code) may authorise this contract again; whether it will is unknown.
- Ruled out: claimPixelmonToken returns staked tokens by a direct call from the staker, with no signature (lines 259-270).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

---
id: flappiez-2bf83afc-rotate-signer-before-migrating
format: 2
title: 'Flappiez: replace a signer before its account moves to real code'
status: candidate
severity: INFORMATIONAL
justification: 'The collection is sold out at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2bf83afcaaac638ff259fa1cccb005da071d426b'
  name: Flappiez
  code: verified
  code_url: https://etherscan.io/address/0x2bf83afcaaac638ff259fa1cccb005da071d426b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe34172b778a14c779287b45ce331a5b20abcc37a'
value:
  usd: 36
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the signer's account moves to real code, have the owner name another key with setSignerPublicKey.
evidence_level: source
checks:
- id: recover
  source: '0x2bf83afcaaac638ff259fa1cccb005da071d426b'
  file: contracts/Flappiez.sol
  line: 69
  has: _recoverAddress(msg.sender, signature) == _signerPublicKey,
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2bf83afcaaac638ff259fa1cccb005da071d426b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2bf83afcaaac638ff259fa1cccb005da071d426b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2bf83afcaaac638ff259fa1cccb005da071d426b'
  file: contracts/Flappiez.sol
  lines: [178, 179]
  has: '_signerPublicKey = signerPublicKey_;'
  says: setSignerPublicKey, owner only, writes the signer
  for:
  - action
  - justification
  - what
- id: holder-rotates
  call: '0x2bf83afcaaac638ff259fa1cccb005da071d426b'
  data: '0x300617830000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11'
  from: '0xe34172b778a14c779287b45ce331a5b20abcc37a'
  is: '0x'
  says: the owner's direct call names a new signer at the block
  for:
  - action
  - justification
- id: stranger-refused
  call: '0x2bf83afcaaac638ff259fa1cccb005da071d426b'
  data: '0x300617830000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11'
  from: '0x7777777777777777777777777777777777777713'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account's call is refused
  for:
  - action
  - justification
- id: signer-code
  code: '0xcf51b6ed0f603a2df78b66ccdd192d5d0638b0af'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x2bf83afcaaac638ff259fa1cccb005da071d426b'
  file: 'Flappiez.sol'
  line: 66
  has: 'require(totalSupply() < maxSupply, "Sold out");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x2bf83afcaaac638ff259fa1cccb005da071d426b'
  fn: 'maxSupply()(uint256)'
  is: 3333
  says: 'maxSupply at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x2bf83afcaaac638ff259fa1cccb005da071d426b'
  file: 'Flappiez.sol'
  lines: [182, 183]
  has: 'function setMaxSupply(uint256 maxSupply_) external onlyOwner { maxSupply = maxSupply_;'
  says: 'the owner can raise the supply with setMaxSupply'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x2bf83afcaaac638ff259fa1cccb005da071d426b'
  fn: 'owner()(address)'
  is: '0xe34172b778a14c779287b45ce331a5b20abcc37a'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (maxSupply() read; Flappiez.sol:66); the owner can reopen it with setMaxSupply (line 182); recovery against the signer, no 1271 selector."
  claims: "ce413314734d4db23cc8a06a4603a5151396f9c2cd517c607e8aaf9be181c9e2"
related: []
---

## What happens

Flappiez's whitelistMint checks the stored signer's ECDSA signature, and at the block whitelistMint is shut: all 3,333 tokens are minted. The owner can raise the supply; then a signer that takes real code breaks whitelistMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x2bf83afcaaac638ff259fa1cccb005da071d426b#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- At the block all 3,333 tokens are minted; the owner can raise the supply with [setMaxSupply](https://etherscan.io/address/0x2bf83afcaaac638ff259fa1cccb005da071d426b#code).
- The address recovered in its latest signature check on record is [0xcf51…b0af](https://etherscan.io/address/0xcf51b6ed0f603a2df78b66ccdd192d5d0638b0af), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/Flappiez.sol, line 61) recovers a signer on line 69 and tests it on line 69 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setSignerPublicKey (contracts/Flappiez.sol, lines 178-179, onlyOwner) writes it; the owner's direct call succeeds at the block and another account's is refused. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() equals maxSupply(), 3,333, so whitelistMint reverts at line 66. The owner, an account without code that has sent transactions, can raise it with setMaxSupply (line 182); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: back from fixed/ (#6053): its action names a function that checks the signature, not one that replaces the signer.
- 2026-12-28: re-read: the action named the mint, not the setter; the owner's setSignerPublicKey replaces the signer by a direct call, so the card is covered and returns to fixed/.

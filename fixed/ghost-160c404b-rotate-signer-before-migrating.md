---
id: ghost-160c404b-rotate-signer-before-migrating
format: 2
title: 'Ghost: replace a signer before its account moves to real code'
status: candidate
severity: INFORMATIONAL
justification: 'The whitelist mint has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x160c404b2b49cbc3240055ceaee026df1e8497a0'
  name: Ghost
  code: verified
  code_url: https://etherscan.io/address/0x160c404b2b49cbc3240055ceaee026df1e8497a0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3143cd41b70b6a21538e20b7012a0757186d1afe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 439
impact: liveness
action: Before the signer's account moves to real code, have the owner name another key with setWLSigners.
evidence_level: source
checks:
- id: recover
  source: '0x160c404b2b49cbc3240055ceaee026df1e8497a0'
  file: contracts/Ghost.sol
  line: 189
  has: ).recover(signature),
  says: mintWL recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x160c404b2b49cbc3240055ceaee026df1e8497a0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x160c404b2b49cbc3240055ceaee026df1e8497a0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x160c404b2b49cbc3240055ceaee026df1e8497a0'
  file: contracts/Ghost.sol
  line: 194
  has: '!userToHasMintedPublicWL[msg.sender],'
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x160c404b2b49cbc3240055ceaee026df1e8497a0'
  file: contracts/Ghost.sol
  lines: [279, 280]
  has: 'wlSigner = signer;'
  says: setWLSigners, owner only, writes the mintWL signer
  for:
  - action
  - justification
  - what
- id: holder-rotates
  call: '0x160c404b2b49cbc3240055ceaee026df1e8497a0'
  data: '0xebbe43b00000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11'
  from: '0x3143cd41b70b6a21538e20b7012a0757186d1afe'
  is: '0x'
  says: the owner's direct call names a new signer at the block
  for:
  - action
  - justification
- id: stranger-refused
  call: '0x160c404b2b49cbc3240055ceaee026df1e8497a0'
  data: '0xebbe43b00000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11'
  from: '0x7777777777777777777777777777777777777713'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account's call is refused
  for:
  - action
  - justification
- id: shut-condition
  source: '0x160c404b2b49cbc3240055ceaee026df1e8497a0'
  file: 'Ghost.sol'
  lines: [201, 202]
  has: 'require( block.timestamp <= WL_STARTING_TIMESTAMP + 86400,'
  says: 'mintWL reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x160c404b2b49cbc3240055ceaee026df1e8497a0'
  fn: 'WL_STARTING_TIMESTAMP()(uint256)'
  is: 1651806000
  says: 'WL_STARTING_TIMESTAMP at the block: mintWL is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x160c404b2b49cbc3240055ceaee026df1e8497a0'
  file: 'Ghost.sol'
  lines: [300, 302]
  has: 'function setStartTime(uint256 startTime) external onlyOwner { DA_STARTING_TIMESTAMP = startTime; WL_STARTING_TIMESTAMP = startTime + 86400;'
  says: 'the owner can set a new start with setStartTime'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x160c404b2b49cbc3240055ceaee026df1e8497a0'
  fn: 'owner()(address)'
  is: '0x3143cd41b70b6a21538e20b7012a0757186d1afe'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: mintWL is shut at the block (WL_STARTING_TIMESTAMP() read; Ghost.sol:201); the owner can reopen it with setStartTime (line 300); recovery against the signer, no 1271 selector."
  claims: "8749bf310e0f9f2c02b249f7c65134405645776dada2f8dcf0f30be048cd50d4"
related: []
---

## What happens

Ghost's mintWL checks the stored signer's ECDSA signature, and at the block mintWL is shut: the whitelist day ended in May 2022. The owner can set a new start; then a signer that takes real code breaks mintWL. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintWL](https://etherscan.io/address/0x160c404b2b49cbc3240055ceaee026df1e8497a0#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setWLSigners](https://etherscan.io/address/0x160c404b2b49cbc3240055ceaee026df1e8497a0#code) lets the owner name another signer by a direct call.
- At the block the whitelist day ended in May 2022; the owner can set a new start with [setStartTime](https://etherscan.io/address/0x160c404b2b49cbc3240055ceaee026df1e8497a0#code).

## Reviewer notes

### Mechanism

mintWL (contracts/Ghost.sol, line 180) recovers a signer on line 189 and tests it on line 194 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setWLSigners (contracts/Ghost.sol, lines 279-280, onlyOwner) writes it; the owner's direct call succeeds at the block and another account's is refused. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: WL_STARTING_TIMESTAMP() plus a day ended in May 2022, so mintWL reverts at line 201. The owner, an account without code that has sent transactions, can set a new start with setStartTime (line 300); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: back from fixed/ (#6053): its action names a function that checks the signature, not one that replaces the signer.
- 2026-12-28: re-read: the action named the mint, not the setter; the owner's setWLSigners replaces the signer by a direct call, so the card is covered and returns to fixed/.

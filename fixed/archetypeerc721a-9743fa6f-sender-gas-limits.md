---
id: archetypeerc721a-9743fa6f-sender-gas-limits
format: 2
title: 'girlonline: affiliate mints sent with tight gas limits break under EIP-8151'
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the recovery gets all but 1/64 of the remaining gas, so a new estimate after
  activation fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  name: ArchetypeErc721a
  code: verified
  code_url: https://etherscan.io/address/0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1#code
  proxy_of: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  copies: 511
  family: b05115a9ece0061e7fb0a5e9845238ce
  admin: '0x59f2459a8d4bcd3a97897d5c2054ee226b10d846'
value:
  usd: 3524
  basis: held
activity:
  txs_90d: 123
impact: liveness
action: Have senders of affiliate mint, mintTo and batchMintTo calls, and any mint page setting their gas, re-estimate
  after EIP-8151 activates.
evidence_level: source
checks:
- id: clone-this
  bytecode: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  has: 363d3d373d3d3d363d73a4e86e9d918fb8bd642c1a1ea688b7aa557082b15af43d82803e903d91602b57fd5bf3
  says: this address is an EIP-1167 clone of 0xa4e86e9d...82b1
  for:
  - what
- id: name-this
  call: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  fn: name()(string)
  is: girlonline
  says: this clone's name() is girlonline
  for:
  - what
- id: lib-link
  bytecode: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  has: 3a769efc5d009eefc00817c5d101a51d6888b42d
  says: the implementation is linked to the library 0x3a769efc...b42d
  for:
  - what
- id: affiliate
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  line: 220
  has: if (args.affiliate != address(0)) {
  says: the signature is checked only when an affiliate is named
  for:
  - action
  - what
- id: validate
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  line: 226
  has: validateAffiliate(args.affiliate, signature, config.affiliateSigner);
  says: a mint naming an affiliate checks the affiliate signer's signature
  for:
  - action
  - evidence-1
  - what
- id: src-recover
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  line: 544
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the signer is recovered with ECDSA.recover
  for:
  - evidence-1
  - what
- id: lib-gas
  bytecode: '0x3a769efc5d009eefc00817c5d101a51d6888b42d'
  has: 6020600160806000855afa5191503d611e8957638baa579f
  says: the library's recovery is a STATICCALL to address 1 given GAS
  for:
  - evidence-1
  - justification
  - what
- id: tx-ff1a
  tx: '0xff1ac1a522d4b79ef9d97548a0ef819ed7b65213345c548ca660f127b3fd3176'
  to: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  ok: true
  says: the tight affiliate mint was sent straight here and succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0x445417d521379beefeeac3ede6c3699360d04c70'
  is: empty
  says: its sender has no code
  for:
  - what
- id: tx-0fbc
  tx: '0x0fbc80f479af7343431ba41cecce0ddb8b363fc9b68f2e00ae84e7171628d60c'
  to: '0x600203514801198bb5cb1cd0d79437edc67851c3'
  ok: true
  says: the row's replayed transaction went to 0x60020351...51c3, not here
  for:
  - notes
- id: name-6002
  call: '0x600203514801198bb5cb1cd0d79437edc67851c3'
  fn: name()(string)
  is: bitfaerie network
  says: that clone's name() is bitfaerie network
  for:
  - notes
- id: tx-99f8
  tx: '0x99f8c098f906bb45650e5b23d55fc979a8840f52a41c9f8714b644a8387e7252'
  to: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  ok: true
  says: a referral mint in the window was sent here and succeeded
  for:
  - notes
- id: tx-388c
  tx: '0x388c7ca3b81d6550cc3aa15b662c8e7d4dae00d32d04f3dfc825d84bac11f020'
  to: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  ok: true
  says: a second referral mint in the window was sent here
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9743fa6f-1b, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the gas limit (157,596) was not below what the recovery adds; its margin was. Write:
    ''A real affiliate mint sent here in December 2025 had a gas limit 710 above the least that passes, less than
    the 3,100 the dearer recovery adds.'' (eth_call bisect at block 23,920,287 from 0x445417d5...4c70, same calldata,
    value 0: 156,886 passes, 156,885 reverts). Back it with a call check at that block and say in the notes how
    the margin was measured.; action: name who sets the gas limit. Write: ''Sender (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ArchetypeErc721a clone girlonline (511 addresses): affiliate mints recover the affiliate signer through
    the linked library''s ECDSA (no fixed gas); affiliate mint 0xff1ac1a5 (2025-12-01), sent here by an account
    without code, had a limit 710 above the least that passes (refuter''s and author''s bisects), below the cold
    3,100. The affiliate path is still open. LOW PQ-18, liveness, candidate (no replay of 0xff1ac1a5). The author
    first removed it; a refuter found the tight mint; the author rewrote it; the same refuter''s wording fixes (margin,
    action addressee) were applied by the reader and resubmitted ACCEPTED.'
related: []
---

## What happens

girlonline accepts a mint that names an affiliate only if the affiliate signer's signature recovers, with no fixed gas amount given to ecrecover. A real affiliate mint sent here in December 2025 had a limit 710 above the least that passes, less than the 3,100 the dearer recovery adds.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1#code) recovers the affiliate signer with ECDSA.recover, which gives the precompile all but 1/64 of the remaining gas.
- [A real affiliate mint](https://etherscan.io/tx/0xff1ac1a522d4b79ef9d97548a0ef819ed7b65213345c548ca660f127b3fd3176) was sent here with a tight gas limit; no replay of it exists yet.

## Reviewer notes

### Mechanism

0x9743fa6f...4f97 (girlonline) is an EIP-1167 clone of ArchetypeErc721a 0xa4e86e9d...82b1, linked to the library 0x3a769efc...b42d, which runs by DELEGATECALL in the clone's context. mint, mintTo and batchMintTo call validateMint; when an affiliate is named (ArchetypeLogicErc721a.sol line 220) it calls validateAffiliate (line 226), which recovers the signer with solady ECDSA.recover (line 544): a STATICCALL to address 1 given GAS, reverting InvalidSignature on an empty answer. Mint 0xff1ac1a5...3176 (block 23,920,288, 2025-12-01, selector 0x4a21a2df) from 0x445417d521379beefeeac3ede6c3699360d04c70 (no code, nonce 132 at the block) names an affiliate (it logs a Referral event here); limit 157,596, gasUsed 152,834. Not re-runnable here: eth_call at block 23,920,287 from that sender with the same calldata and value 0 passes at 156,886 and reverts at 156,885, so the limit is 710 above the least that passes, below the 3,100 a cold recovery adds (the recovered signer is touched nowhere else). No replay of it is in the dossier, so its failure under EIP-8151 rests on that margin and on the recovery taking all gas. The two referral mints here in the study's window, 0x99f8c098...7252 and 0x388c7ca3...f020, had limits about 71,300 above the least that passes (the refuter's eth_call bisect at blocks 26,339,405 and 26,343,408: 140,572 and 140,584), so they would pass.

### Checks

- Header facts: this address alone, at block 26,438,999; 511 addresses run this code.
- Ruled out: a gas amount fixed in the code: solady ECDSA.recover passes gas() to the precompile.
- Ruled out: a bundled step that checks the same signer: the mint calls only this clone's code and its linked library; its receipt logs only this address's Transfer and Referral events.
- Ruled out: the row's replay 0x0fbc80f4 was sent to another clone of the same implementation, 0x600203514801198bb5cb1cd0d79437edc67851c3 (bitfaerie network), with a limit 291 above the least that passes (refuter's bisect); it is not cited here, and that clone should be its own row.
- Ruled out: breadth: the referral mints here in the study's window had ample margins; Referral logs in blocks 23,952,000-25,789,999 were not scanned.
- Ruled out: the affiliate signer's migration notice is the separate card archetypelogicerc721a-9743fa6f-fixed-signer, not folded here.

### Questions

- Replay 0xff1ac1a522d4b79ef9d97548a0ef819ed7b65213345c548ca660f127b3fd3176 with runs eip8151 and eip8151_more_gas: the dossier has no replay of it, so its failure under EIP-8151 and the extra gas it needs are not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.

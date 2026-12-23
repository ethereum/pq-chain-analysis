---
id: contract-0ef6ecf8-signed-shortcut-lost
format: 2
title: Trading contract's signed entry refuses senders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed entry needs a signature; listed senders keep the unsigned entry, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ef6ecf848e6a131b0134e75f89778258c3a9ee9'
  code: bytecode
  code_url: https://etherscan.io/address/0x0ef6ecf848e6a131b0134e75f89778258c3a9ee9#code
  copies: 2
  family: a02f06e7a1b93f3a9d0a6e06fbc9909c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1268
impact: liveness
action: Send trades through the unsigned entry for any listed sender that moves its account to real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x0ef6ecf848e6a131b0134e75f89778258c3a9ee9'
  has: 63cd0dd49a11610043578063cd0dd49a146100c3578063e8b5901f146100e3
  says: the code dispatches the two trade entries cd0dd49a and e8b5901f
  for:
  - justification
  - what
- id: unsigned
  bytecode: '0x0ef6ecf848e6a131b0134e75f89778258c3a9ee9'
  has: 5b6106173261069f565b61061f6147a1565b61062a81858561071756
  says: the unsigned entry checks tx.origin against the list and runs the trade routine 0x0717 with no signature
  for:
  - action
  - justification
  - what
- id: signed
  bytecode: '0x0ef6ecf848e6a131b0134e75f89778258c3a9ee9'
  has: 5b610273614762565b61027c3261069f565b428410156102a557
  says: the signed entry checks tx.origin against the list and a deadline
  for:
  - justification
  - what
- id: sig-is-origin
  bytecode: '0x0ef6ecf848e6a131b0134e75f89778258c3a9ee9'
  has: 60006106e632868686866112c9565b9050326001600160a01b0382161461071057
  says: the signed entry recovers a signature over a hash that includes tx.origin and requires the recovered address
    to equal tx.origin
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x0ef6ecf848e6a131b0134e75f89778258c3a9ee9'
  has: 6020604051602081039080840390855afa
  says: the recovery is a staticcall to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: listed-check
  bytecode: '0x0ef6ecf848e6a131b0134e75f89778258c3a9ee9'
  has: 6001600160a01b03811660009081526002602052604090205460ff1661060b57
  says: the list check reads a mapping at slot 2 keyed by the sender
  for:
  - what
- id: listed
  storage: '0x0ef6ecf848e6a131b0134e75f89778258c3a9ee9'
  slot: '0x6d3f04edb495bc77a6b3826eabddd36bac67d78f1175ace278da5b3ecc682ec3'
  is: 1
  says: the sender 0x050a6ef8e285a609177ee26d52abd201b4180788 is listed at the block
  for:
  - action
  - evidence-2
- id: latest-tx
  tx: '0x20ab0a9125ed17372e25da59d4b479d86933d7de27e8469bfeda840917b3876a'
  to: '0x0ef6ecf848e6a131b0134e75f89778258c3a9ee9'
  ok: true
  says: the latest call to this address in the dossier's window, selector cd0dd49a from the listed sender, succeeded
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-0ef6ecf8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified trading contract with two entries for approved senders: 0xcd0dd49a checks only the
    sender list, 0xe8b5901f also requires the sender''s own ECDSA signature (no ERC-1271 path, recovery forwards
    all gas). The old zkLink ChangePubKey note was a template and wrong. Re-rated LOW to INFORMATIONAL, PQ-19: only
    a sender whose account takes real code loses the signed entry, and the unsigned one keeps working. Holds nothing;
    whose left empty; candidate on bytecode. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has an unsigned and a signed entry for listed senders, signed one needs tx.origin recovery; checks re-run ok"
  claims: "ba13e3b0111ab59e864b42f892698130f3cbd19d5ce110af0c0dffd5eb3916fe"
related: []
---

## What happens

This unverified trading contract lets listed senders run a trade through two entries; one also needs the sender's own ECDSA signature. A sender whose account takes real code fails that check; the unsigned entry, used in the latest call, keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0x0ef6ecf848e6a131b0134e75f89778258c3a9ee9#code) recovers a signature and requires it to come from the transaction's sender.
- The [latest call](https://etherscan.io/tx/0x20ab0a9125ed17372e25da59d4b479d86933d7de27e8469bfeda840917b3876a) uses the unsigned entry from a listed sender and succeeds.

## Reviewer notes

### Mechanism

Selector 0xcd0dd49a jumps to 0x0258, which calls 0x060e: it requires tx.origin to be set in the mapping at slot 2 (0x069f, revert 'e:u1') and runs the trade routine 0x0717. Selector 0xe8b5901f jumps to 0x026b: the same mapping check on tx.origin, a deadline against the timestamp, then 0x06d7, which hashes tx.origin with the arguments (0x12c9), accepts a 65- or 64-byte signature, calls precompile 0x01 with all gas (0x13d1), and requires the recovered address to equal tx.origin (0x06e9-0x06f5) before running the same trade routine 0x0717. Under EIP-8151 a sender whose account has real code recovers nothing, so 0xe8b5901f reverts for it; 0xcd0dd49a asks no signature, and under EIP-8141 such an account is tx.origin of its own transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: wrong-code: the old note describes zkLink ChangePubKey from a template; the code here is an unverified trading contract with selectors cd0dd49a, e8b5901f, f3fef3a3, 4d33678a and 91dd7346, and its only recovery is the tx.origin check of e8b5901f.
- Ruled out: erc1271 / second path: there is no ERC-1271 call for the signer; the second path is the unsigned entry cd0dd49a, which runs the same trade routine for the same listed senders.
- Ruled out: breaks-by-itself: the recovery forwards all gas (GAS before STATICCALL at 0x13d0), so no fixed gas amount; the dossier lists no replays.
- Ruled out: key-state: the listed sender 0x050a6ef8e285a609177ee26d52abd201b4180788 is set in the mapping, has no code and nonce 1964 at the block; the owner in slot 1 (0xd7ee81c778e2a4d789b3ff19e2c0b3b00c4e79d6) is not listed. In the disassembly no SSTORE opcode appears, so the list cannot change after deployment.
- Ruled out: value: the address holds no ETH at the block, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

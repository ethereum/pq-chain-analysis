---
id: contract-41beb6b3-signed-shortcut-lost
format: 2
title: Signed swap intents stop working for traders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a trader who moves to real code loses the signed swap; the direct swap stays open to that trader.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41beb6b31f1e9d716fe7ce01a38f5561f6372776'
  code: bytecode
  code_url: https://etherscan.io/address/0x41beb6b31f1e9d716fe7ce01a38f5561f6372776#code
  proxy_of: '0x9e9e246d579bc4a7cd1fb6ff958437f36384a363'
  copies: 2
  family: e560ea112980fb0d20dfa8bf2b866962
  upgradeable: 'yes'
  admin: '0x4a9674bb471c7e44703b20f18afe1490ca208b38'
value:
  usd: 46
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell traders to swap by a direct call, not a signed intent, before their accounts take real code.
evidence_level: bytecode
checks:
- id: sel-intent
  bytecode: '0x9e9e246d579bc4a7cd1fb6ff958437f36384a363'
  says: the implementation has the signed intent function (its selector in the dispatcher)
  has: 63ac58a338
  for:
  - justification
  - what
- id: sel-direct
  bytecode: '0x9e9e246d579bc4a7cd1fb6ff958437f36384a363'
  says: the implementation has the direct swap function (its selector in the dispatcher)
  has: 63220a5199
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x9e9e246d579bc4a7cd1fb6ff958437f36384a363'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: tx-intent
  tx: '0x86a803f02fddcc8d257dceddcf53a6678af91c5eacb5747bb450b6588c47b2f2'
  to: '0x41beb6b31f1e9d716fe7ce01a38f5561f6372776'
  ok: true
  says: a relayer sent a signed intent to the router and it succeeded
  for:
  - evidence-1
  - what
- id: log-intent
  logs: '0x41beb6b31f1e9d716fe7ce01a38f5561f6372776'
  topic: '0xf564118348e2516aa1dcc376697073aaaf42058ef69bdf6d3c118e3878276c6b'
  from: 20875602
  to: 20875602
  has: d3fd4f95820a9aa848ce716d6c200eaefb9a2e49
  says: the swap in that intent is for the signer 0xd3fd4f95
  for:
  - evidence-1
  - what
- id: log-weth-from
  logs: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 20875602
  to: 20875602
  says: WETH moved from the signer to the router in that block
  has: d3fd4f95820a9aa848ce716d6c200eaefb9a2e49
  for:
  - evidence-1
  - what
- id: tx-direct
  tx: '0xa0cd5ed868eb7aa76d922e0fef53ca7efde7f23027cab1d4d000afff4a68ef5e'
  to: '0x41beb6b31f1e9d716fe7ce01a38f5561f6372776'
  ok: true
  says: a trader swapped by a direct call to the router
  for:
  - action
  - evidence-2
  - justification
  - what
- id: log-direct
  logs: '0x41beb6b31f1e9d716fe7ce01a38f5561f6372776'
  topic: '0xf564118348e2516aa1dcc376697073aaaf42058ef69bdf6d3c118e3878276c6b'
  from: 20893079
  to: 20893079
  has: a9014a7113e074a9943350b3df3f53d34f4f67c1
  says: the direct swap is for the trader that sent it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover-all-gas
  bytecode: '0x9e9e246d579bc4a7cd1fb6ff958437f36384a363'
  has: 60015afa
  says: the implementation calls the ecrecover precompile with all remaining gas (PUSH1 01 GAS STATICCALL)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-41beb6b3-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19), INFORMATIONAL: a swap router lets a relayer run a trader''s
    signed swap intent, and the same trader can swap by a direct call; there is no stored signer to rotate. A candidate
    on bytecode evidence. The card verifier found two claims in the Reviewer notes that the implementation''s code
    does not show (an expiry revert text and a used-intent mapping); they are removed, and a check for the recovery
    step is added.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Selectors 0xac58a338 (relayed intent) and 0x220a5199 (direct, sender is the recipient) confirmed on the cited txs; signer's WETH is pulled and the signer is the swap recipient; PQ-19 INFORMATIONAL fits the rules, and 7702 delegation still working is stated by the rules."
  claims: "b2563e560d67b9410245984a4e8902b312b481d267360a2f7259d068fe0ff15a"
related: []
---

## What happens

This swap router lets a relayer execute a trader's signed swap intent: the signer's tokens are pulled and swapped for the signer. A trader can also swap by calling the router directly. A trader whose account takes real code can no longer sign intents; an EIP-7702 delegation keeps working.

## Evidence

- [A relayed intent](https://etherscan.io/tx/0x86a803f02fddcc8d257dceddcf53a6678af91c5eacb5747bb450b6588c47b2f2) swaps the signer's WETH for that signer.
- [A direct swap](https://etherscan.io/tx/0xa0cd5ed868eb7aa76d922e0fef53ca7efde7f23027cab1d4d000afff4a68ef5e) by a trader from its own account, with no signature.

## Reviewer notes

### Mechanism

Unverified implementation 0x9e9e246d behind an EIP-1967 proxy. Function 0xac58a338 takes an intent and a 65-byte signature, recovers the signer with ecrecover (staticcall to 0x01 with all gas), pulls the signer's tokens with transferFrom and calls the router's own swap 0x220a5199 for that signer. Function 0x220a5199 is the same swap called directly by the trader. In tx 0x86a803f0 the recovered signer 0xd3fd4f95 is the address whose WETH is pulled and who is named in the swap event.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A stored signer to rotate: none; the recovered address is the trader whose tokens move, so the row's old root issue (rotate a signer) does not fit.
- Ruled out: An ERC-1271 path: the selector 0x1626ba7e is absent from the implementation's code.
- Ruled out: A fixed gas amount: the recovery staticcall passes GAS.

### Questions

- Whether anyone still submits intents: the dossier shows no call to this address in the 90 days to the block, and its last known recoveries are at block 20,887,595.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

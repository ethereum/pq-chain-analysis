---
id: phoenixburn-5caf53fe-rotate-signer-before-migrating
format: 2
title: 'PhoenixBurn: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'RiseFromTheAshes is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5caf53fe97a0e2e1568feac340d78f7a5b3dad1a'
  name: PhoenixBurn
  code: verified
  code_url: https://etherscan.io/address/0x5caf53fe97a0e2e1568feac340d78f7a5b3dad1a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x029e4c95c75eb16ef63ca4aace870d0bf444d909'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5caf53fe97a0e2e1568feac340d78f7a5b3dad1a'
  file: PhoenixBurn.sol
  line: 219
  has: return ECDSA.recover(digest, signature) == _signer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5caf53fe97a0e2e1568feac340d78f7a5b3dad1a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5caf53fe97a0e2e1568feac340d78f7a5b3dad1a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5caf53fe97a0e2e1568feac340d78f7a5b3dad1a'
  file: PhoenixBurn.sol
  line: 181
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x35575575fe6038c0d9867f181aa39a0b616481ab'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x5caf53fe97a0e2e1568feac340d78f7a5b3dad1a'
  file: 'PhoenixBurn.sol'
  line: 133
  has: 'if (!REBIRTH_CYCLE) revert BadTiming();'
  says: 'riseFromTheAshes reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x5caf53fe97a0e2e1568feac340d78f7a5b3dad1a'
  fn: 'REBIRTH_CYCLE()(bool)'
  is: false
  says: 'REBIRTH_CYCLE at the block: riseFromTheAshes is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x5caf53fe97a0e2e1568feac340d78f7a5b3dad1a'
  file: 'PhoenixBurn.sol'
  lines: [107, 108]
  has: 'function startRebirthCycle() public onlyOwner { REBIRTH_CYCLE = true;'
  says: 'the owner can turn it on with startRebirthCycle'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x5caf53fe97a0e2e1568feac340d78f7a5b3dad1a'
  fn: 'owner()(address)'
  is: '0x029e4c95c75eb16ef63ca4aace870d0bf444d909'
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
  note: "tools/verify_card.py, another model, from --prepare: riseFromTheAshes is shut at the block (REBIRTH_CYCLE() read; PhoenixBurn.sol:133); the owner can reopen it with startRebirthCycle (line 107); recovery against the signer, no 1271 selector."
  claims: "de78f22544c4d01568ce6d9973e9a9ffa06aa970daf181a239c6614063be82aa"
related: []
---

## What happens

PhoenixBurn's riseFromTheAshes checks the stored signer's ECDSA signature, and at the block riseFromTheAshes is shut: REBIRTH_CYCLE is off. The owner can turn it on; then a signer that takes real code breaks riseFromTheAshes. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0x5caf53fe97a0e2e1568feac340d78f7a5b3dad1a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and startRebirthCycle](https://etherscan.io/address/0x5caf53fe97a0e2e1568feac340d78f7a5b3dad1a#code) change the signer and reopen riseFromTheAshes, which is shut at the block.
- The address recovered in its latest signature check on record is [0x3557…81ab](https://etherscan.io/address/0x35575575fe6038c0d9867f181aa39a0b616481ab), an account without code.

## Reviewer notes

### Mechanism

verify (PhoenixBurn.sol, line 208) recovers a signer on line 219 and tests it on line 219 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (PhoenixBurn.sol, line 181) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: REBIRTH_CYCLE() is false at the block, so riseFromTheAshes reverts (line 133). The owner, an account without code that has sent transactions, can turn it on with startRebirthCycle (line 107); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.

---
id: contract-4890dcaa-sender-gas-limits
format: 2
title: Proposals here run close to their gas limit as signature recovery gets dearer
status: candidate
severity: LOW
justification: Any fix is a sender's gas limit or an upgrade by this contract's admin; whether EIP-8151 breaks a
  proposal is open.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4890dcaa8c59e102390ed6196acaf9968f6bd20a'
  code: bytecode
  code_url: https://etherscan.io/address/0x4890dcaa8c59e102390ed6196acaf9968f6bd20a#code
  proxy_of: '0x0c303bf2e117403563eea0dd4d3e6a1b603eb53f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc12e87b5905060592c6dcc7954bbc6cac6a5c8db'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of proposal transactions under EIP-8151 before activation.
evidence_level: bytecode
checks:
- id: tx
  tx: '0x845f3e09050920b092d408836abc87496159c73476906e8a74aa8ff3fa005488'
  to: '0x4890dcaa8c59e102390ed6196acaf9968f6bd20a'
  ok: true
  says: a real proposal sent to this contract succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: propose
  bytecode: '0x0c303bf2e117403563eea0dd4d3e6a1b603eb53f'
  has: 63015e3066
  says: the implementation dispatches selector 0x015e3066, the one real proposals call
  for:
  - what
- id: verifier
  storage: '0x4890dcaa8c59e102390ed6196acaf9968f6bd20a'
  slot: '0x65'
  is: '0xd7259ac28bfbc26555a5cbafac117af20fe0233b'
  says: this contract stores the enclave proof verifier's address
  for:
  - action
  - evidence-2
  - what
- id: ecall
  bytecode: '0x6a40efe72c9d51188604b4d83724fd3baf7d3589'
  has: 60019060a0016020604051602081039080840390855afa
  says: the verifier's recovery is a staticcall to precompile 1 with all remaining gas (GAS STATICCALL)
  for:
  - action
  - evidence-2
  - what
- id: callgas
  bytecode: '0x0c303bf2e117403563eea0dd4d3e6a1b603eb53f'
  has: 1580156124fa57600080fd5b505af1
  says: the implementation's outgoing call passes all remaining gas (GAS CALL)
  for:
  - notes
- id: gamegas
  bytecode: '0xb705b56b218a4f9d72f521f00d01e0efbb38e8d6'
  has: 5b505af1
  says: the game implementation's calls pass all remaining gas (GAS CALL)
  for:
  - notes
- id: game
  logs: '0x4890dcaa8c59e102390ed6196acaf9968f6bd20a'
  topic: '0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35'
  from: 26393745
  to: 26393745
  count: 1
  has: 691fd11139b8fce70cccca3f21f447f6dbde14a7
  says: in the proposal's block this contract logged one new game, clone 0x691f…14a7, with its root claim
  for:
  - evidence-1
  - what
- id: admin
  storage: '0x4890dcaa8c59e102390ed6196acaf9968f6bd20a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xc12e87b5905060592c6dcc7954bbc6cac6a5c8db'
  says: this proxy's EIP-1967 admin slot names an admin that can upgrade it
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4890dcaa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: this contract stores verifier proxy 0xd7259ac28bfbc26555a5cbafac117af20fe0233b, not
    0x6a40efe7; the bullet should link the proxy, or say the linked code is the implementation behind the verifier
    proxy this contract stores (the card was edited after this answer)'
- who: reader-19, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: LOW PQ-18 candidate: real proposals here run close to their gas limit (1,348,404 of 1,372,143) and
    the verifier the contract stores recovers signers with all remaining gas; whether EIP-8151 breaks a proposal
    stays an open question asking for an eip8151_more_gas replay, and the live proxy admin can upgrade. verify_card
    first rejected it as unproven, so the author moved the unbacked claims to questions. The refuter then objected
    that evidence-2 linked the verifier''s implementation instead of the stored proxy; the reader corrected the
    link and dropped an unexplained note, and verify_card accepted the final card.'
- who: "reader-19"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Receipt shows 1,348,404 of 1,372,143 gas; slot 0x65 holds proxy 0xd7259ac2, whose EIP-1967 impl 0x6a40efe7 does GAS STATICCALL to 0x01; failure is left open"
  claims: "cdcfdef3c1b029cefdcc438f548d7758c0b6a91691c248a92a0a2e3a8f8c3afe"
related: []
---

## What happens

This contract creates a game per proposed root and stores an enclave proof verifier whose code recovers ECDSA signers with all remaining gas. A real proposal used 1,348,404 of its 1,372,143 gas limit. Whether it reaches that recovery and fails under EIP-8151 is not yet shown.

## Evidence

- A [real proposal](https://etherscan.io/tx/0x845f3e09050920b092d408836abc87496159c73476906e8a74aa8ff3fa005488) to this contract succeeded using 1,348,404 of its 1,372,143 gas limit.
- This contract stores the [verifier proxy](https://etherscan.io/address/0xd7259ac28bfbc26555a5cbafac117af20fe0233b#code), whose implementation recovers the signer with all remaining gas.

## Reviewer notes

### Mechanism

This address is an EIP-1967 proxy (verified as Optimism's Proxy; admin 0xc12e…c8db in the admin slot) to unverified code 0x0c30…b53f, which dispatches selector 0x015e3066, the one transaction 0x845f…5488 (block 26,393,745, sender 0x37c7…8846) calls. In that block this contract logged a new game, clone 0x691f…14a7 (code 0xb705…e8d6). Slot 0x65 holds the SGX verifier 0xd725…233b (implementation 0x6a40…3589), whose recovery is a STATICCALL to precompile 1 with GAS. The checks show one GAS CALL in each of 0x0c30…b53f and 0xb705…e8d6; that the proposal path reaches the verifier, and what fails under EIP-8151, is not shown by a check here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: in a disassembly at block 26,438,999 every CALL and STATICCALL of 0x0c30…b53f and 0xb705…e8d6 is preceded by GAS; the checks back one call in each, not all of them. If a fixed amount were found, this contract is upgradeable by its admin, so the rating would still be LOW.
- Ruled out: the verifier 0xd725…233b as the card's contract: the transaction is sent to this address, whose sender sets the gas limit; the verifier's own row was settled as not affected, and its enclave-key notice is a separate card.

### Questions

- Does transaction 0x845f3e09050920b092d408836abc87496159c73476906e8a74aa8ff3fa005488 reach the verifier's recovery, and does it fail under EIP-8151 because of its sender's limit? The verifier 0xd7259ac2's dossier holds a replay of it (today: succeeds, 1,348,404 gas; eip8151: reverts, 1,352,981 gas) but this row's dossier does not, and no eip8151_more_gas run exists. Please add the replay to this row with an eip8151_more_gas run: success shows the sender's limit is the cause and gives the extra gas for the action; failure points at a fixed gas amount.
- Which team runs this contract (owner slot 0x33 holds 0xb083…fbc3, which also owns the verifier)? No verified source or on-chain name was found.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

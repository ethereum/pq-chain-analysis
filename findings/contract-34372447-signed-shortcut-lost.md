---
id: contract-34372447-signed-shortcut-lost
format: 2
title: Alley Coin permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only permit signatures stop for a holder that moves to real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3437244767ac5bd44c4673c683a7d945f5894450'
  code: bytecode
  code_url: https://etherscan.io/address/0x3437244767ac5bd44c4673c683a7d945f5894450#code
  copies: 2
  family: c52c2585de20c823bdcea48cbffed5e8
  upgradeable: 'no'
  admin: '0x8ef8f81d080c667601ef38e33181e5cca461e12a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call after moving an account to real code; permit signatures stop
  working.
evidence_level: bytecode
checks:
- id: token-name
  call: '0x3437244767ac5bd44c4673c683a7d945f5894450'
  fn: name()(string)
  is: Alley Coin
  says: the token's name is Alley Coin
  for:
  - what
- id: permit
  selector: '0x3437244767ac5bd44c4673c683a7d945f5894450'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: recover
  bytecode: '0x3437244767ac5bd44c4673c683a7d945f5894450'
  has: 5f6001888888886040515f8152602001604052
  says: the code prepares a call to the ECDSA recovery precompile at address 0x01
  for:
  - evidence-1
  - justification
  - what
- id: signer-match
  bytecode: '0x3437244767ac5bd44c4673c683a7d945f5894450'
  has: 73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610b3657808a6040517f4b800e46
  says: permit compares the recovered address with the holder and reverts with ERC2612InvalidSigner when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3437244767ac5bd44c4673c683a7d945f5894450'
  has: 1626ba7e
  absent: true
  says: the code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: approve
  selector: '0x3437244767ac5bd44c4673c683a7d945f5894450'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - justification
  - what
- id: not-paused
  call: '0x3437244767ac5bd44c4673c683a7d945f5894450'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: supply
  call: '0x3437244767ac5bd44c4673c683a7d945f5894450'
  fn: totalSupply()(uint256)
  is: '0'
  says: the total supply is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34372447, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; whose
    empty at usd 0; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d1d75a87349e84c147b2aa63f737eb820fb08018626fd9465711cd8ce489745f"
related: []
---

## What happens

The Alley Coin token accepts permit approvals signed with ECDSA and compares the recovered address with the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The token is not paused, but no tokens exist at the block.

## Evidence

- The [contract's code](https://etherscan.io/address/0x3437244767ac5bd44c4673c683a7d945f5894450#code) calls the ECDSA precompile in permit and reverts unless the signer is the holder; it never asks the holder's code.

## Reviewer notes

### Mechanism

Unverified code (hash 0x603dea74...2038, matching the dossier). permit (selector 0xd505accf) builds the EIP-712 digest, then at 0x0abe calls the recovery routine, which STATICCALLs address 0x01 with all remaining gas (0x176a-0x179d). At 0x0ac5-0x0af7 the recovered address is compared with the owner argument; on mismatch it reverts with ERC2612InvalidSigner (0x4b800e46); an expired deadline reverts with ERC2612ExpiredSignature (0x62791302). This is the OpenZeppelin v5 ERC20Permit shape. There is no ERC-1271 call (0x1626ba7e absent), so a holder with real code recovers to nothing under EIP-8151 and the permit reverts. approve (0x095ea7b3) stays open to the holder by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the only STATICCALL forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a proxy: the tool read no proxy and the code is not upgradeable.
- Ruled out: the flash-mint functions (0x5cffe9de, 0x613255ab, 0xd9d98ce4) take no signature.

### Questions

- The code is unverified; a second reading (verified source or a review) is needed before the card is confirmed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

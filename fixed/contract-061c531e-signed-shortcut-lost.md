---
id: contract-061c531e-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x061c531e3d7c589e8138958ad1573a5bad31d818'
  code: bytecode
  code_url: https://etherscan.io/address/0x061c531e3d7c589e8138958ad1573a5bad31d818#code
  copies: 27
  family: 9d7c6017b010234aaf88ad7b5fc0c924
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts run real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x061c531e3d7c589e8138958ad1573a5bad31d818'
  has: 7324616f1df1c737d11745286fe9330462937d7cc85af4
  says: the address delegates every call to the implementation 0x24616f1d…
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x24616f1df1c737d11745286fe9330462937d7cc8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - what
- id: recover
  bytecode: '0x24616f1df1c737d11745286fe9330462937d7cc8'
  has: 6020604051602081039080840390855afa15801561
  says: the permit path makes a STATICCALL for the recovery with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  call: '0x061c531e3d7c589e8138958ad1573a5bad31d818'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x1234567812345678123456781234567812345678123456781234567812345678'
  - '0x1234567812345678123456781234567812345678123456781234567812345678'
  reverts_with: '0x815e1d64'
  says: a permit whose signature does not recover the holder reverts with InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x24616f1df1c737d11745286fe9330462937d7cc8'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a holder's code through ERC-1271
  for:
  - what
- id: approve
  call: '0x061c531e3d7c589e8138958ad1573a5bad31d818'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder can approve a spender by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x061c531e3d7c589e8138958ad1573a5bad31d818'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens are in circulation at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-061c531e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; clone token permit is ECDSA only (InvalidSigner on a test permit,
    live), approve stays open. Bytecode, candidate; supply 0. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit rejects non-holder recovery (InvalidSigner on test, live), no 1271; approve direct; supply 0 stated"
  claims: "e51e6e698c629bd83e1d3c350fa5b63f5eb909155a3593def024fb4de0b47ba8"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No tokens are in circulation at the block.

## Evidence

- The [contract's code](https://etherscan.io/address/0x061c531e3d7c589e8138958ad1573a5bad31d818#code) runs a permit that rejects a signature not recovering the holder, and has a direct approve.

## Reviewer notes

### Mechanism

The address is a 111-byte clone that delegates every call to the unverified implementation 0x24616f1df1c737d11745286fe9330462937d7cc8 and appends immutable arguments. The implementation is an ERC-20 with permit (selector 0xd505accf): it hashes the permit message, calls the ecrecover precompile with all remaining gas, and reverts with InvalidSigner (0x815e1d64) when the recovered address is zero or not the owner. approve(address,uint256) sets the allowance for msg.sender with no signature. Name 'Tokenized (PEPEUSD/USDC)^1.5', symbol APE-8, 6 decimals, total supply 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 27 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the implementation has no isValidSignature selector 0x1626ba7e.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL takes GAS, all remaining gas.
- Ruled out: a closed path: permit is callable at the block (a bad signature reaches the signer check and reverts InvalidSigner, not a deadline or pause error).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

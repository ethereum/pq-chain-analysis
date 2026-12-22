---
id: contract-0a6d3307-signed-shortcut-lost
format: 2
title: SweepnFlip LP permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a6d3307e31dc95fc6a35e196871ae0d02ddd351'
  code: bytecode
  code_url: https://etherscan.io/address/0x0a6d3307e31dc95fc6a35e196871ae0d02ddd351#code
  copies: 3
  family: 4458fd0031d9ce061d2b16c01601e0ab
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit for any account holding these LP tokens before it moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0a6d3307e31dc95fc6a35e196871ae0d02ddd351'
  fn: name()(string)
  is: SweepnFlip LPs
  says: the token names itself SweepnFlip LPs
  for:
  - what
- id: permit-ecdsa
  bytecode: '0x0a6d3307e31dc95fc6a35e196871ae0d02ddd351'
  has: 60019060a0016020604051602081039080840390855afa
  says: permit calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  bytecode: '0x0a6d3307e31dc95fc6a35e196871ae0d02ddd351'
  has: 6001600160a01b0381161580159061163e5750886001600160a01b0316816001600160a01b0316145b61168a57
  says: permit requires the recovered address to be non-zero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  bytecode: '0x0a6d3307e31dc95fc6a35e196871ae0d02ddd351'
  has: 7f53776565706e466c69703a20494e56414c49445f5349474e4154555245000000
  says: 'a failed comparison reverts with SweepnFlip: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: approve
  bytecode: '0x0a6d3307e31dc95fc6a35e196871ae0d02ddd351'
  has: 610a44338484611b2f56
  says: approve calls the same internal approval as permit with the caller as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0a6d3307e31dc95fc6a35e196871ae0d02ddd351'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: supply
  call: '0x0a6d3307e31dc95fc6a35e196871ae0d02ddd351'
  fn: totalSupply()(uint256)
  is: '1000'
  says: 1,000 LP units exist
  for:
  - what
- id: zero-holds
  call: '0x0a6d3307e31dc95fc6a35e196871ae0d02ddd351'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all 1,000 units are held by the zero address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a6d3307, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SweepnFlip LP token: permit ecrecover only, approve stays; PQ-19 INFORMATIONAL, candidate on
    bytecode. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The SweepnFlip LP permit is ecrecover-only and approve stays open. PQ-19 INFORMATIONAL; bytecode evidence and the whose question keep it a candidate."
  claims: "0d40729d1a61a598f2966b5444a97ebbcde4ab00423232b84d24702a833589ec"
related: []
---

## What happens

This SweepnFlip LP token lets a holder approve a spender by a permit signed with ECDSA, or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. Its 1,000 LP units all sit at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x0a6d3307e31dc95fc6a35e196871ae0d02ddd351#code) recovers the signer with ecrecover and reverts with INVALID_SIGNATURE unless it equals the owner.
- [approve](https://etherscan.io/address/0x0a6d3307e31dc95fc6a35e196871ae0d02ddd351#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. permit (0xd505accf, body at 0x148b) checks the deadline, builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71edae... and the stored nonce, calls the ecrecover precompile (address 1) with all remaining gas (0x15e1-0x15f7), then requires recovered != 0 and recovered == owner (0x1616-0x163d), else reverts with 'SweepnFlip: INVALID_SIGNATURE'; on success it calls the internal _approve at 0x1b2f with (owner, spender, value). approve (0x095ea7b3, body at 0x0a37) calls the same _approve at 0x1b2f with CALLER as owner. Under EIP-8151 ecrecover returns nothing for an owner with real code, so its permit reverts; approve is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery call passes GAS (all remaining gas), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: verified source: neither Sourcify nor Blockscout has source for this address at review time; the card stays at bytecode evidence.
- Ruled out: the dossier lists no copies, dependents, replays or recoveries for this address; the two other addresses in its code family were not opened.

### Questions

- Whose value is at stake: totalSupply is 1,000 and balanceOf(0x0) is 1,000, so no account holds LP tokens and the reserves (1 WNFT and 1 wei WETH) are owned by no holder at the block. Should whose be users (future LP holders) or left empty?
- The code is unverified: a second check (a review of the bytecode or a replay of a permit) is needed before this card is confirmed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

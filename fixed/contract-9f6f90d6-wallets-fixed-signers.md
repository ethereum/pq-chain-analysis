---
id: contract-9f6f90d6-wallets-fixed-signers
format: 2
title: Two-of-three fixed-owner wallet locks once two owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f6f90d6553299512bdb187e44713e5bdefeb6ad'
  code: decompiled
  code_url: code/0x81d1ac4aa660edc6772e72342b6d8c097c6c7fd77d1511b0858bd91982afbb5c.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves to real code, have two owners sign the ETH out to an account that accepts a
  2,300-gas transfer.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x9f6f90d6553299512bdb187e44713e5bdefeb6ad'
  has: 60806040526004361061008e576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff16806301173672146100de57
  says: the dispatcher's first selector is 0x01173672
  for:
  - what
- id: owners
  call: '0x9f6f90d6553299512bdb187e44713e5bdefeb6ad'
  fn: getOwners()(address[])
  is:
  - '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  - '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  - '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  says: the wallet has 3 owners
  for:
  - action
  - justification
  - what
- id: req
  call: '0x9f6f90d6553299512bdb187e44713e5bdefeb6ad'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: reqc
  bytecode: '0x9f6f90d6553299512bdb187e44713e5bdefeb6ad'
  has: 600254875110151515610f1b576000
  says: fewer signatures than the stored requirement (slot 2) revert
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x9f6f90d6553299512bdb187e44713e5bdefeb6ad'
  has: 60206040516020810390808403906000865af11580156110
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x9f6f90d6553299512bdb187e44713e5bdefeb6ad'
  has: 60002060009054906101000a900460ff16151561120a57600080fd5b
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - justification
  - what
- id: xfer2300
  bytecode: '0x9f6f90d6553299512bdb187e44713e5bdefeb6ad'
  has: 166108fc859081150290604051600060405180
  says: 'the ETH payout CALL gets gas iszero(value)*2300: a 2,300-gas transfer'
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9f6f90d6553299512bdb187e44713e5bdefeb6ad'
  is: '900000000000000'
  says: the wallet's ETH balance
  for:
  - what
- id: no1271a
  bytecode: '0x9f6f90d6553299512bdb187e44713e5bdefeb6ad'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x9f6f90d6553299512bdb187e44713e5bdefeb6ad'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: c0
  code: '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: c2
  code: '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-9f6f90d6, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-3 wallet (0.0009 ETH): three stored owners, two signatures; ETH leaves by a 2,300-gas
    transfer or compoundAction''s mint call, both needing two owner signatures. Locks once two owners take real
    code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection (second refuter after a refused
    session).'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend or compoundAction after calling each signing owner''s account first, whose code vouches for that signature; the 2,300-gas transfer pays a destination the owners name in what they sign, and compoundAction sends the ETH with 250,000 gas to a contract the signed call names, so nothing else locks'
related: []
---

## What happens

This wallet spends ETH or tokens on ECDSA signatures from two of its 3 owners, fixed in its code; anyone can relay them. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, its 0.0009 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x9f6f90d6553299512bdb187e44713e5bdefeb6ad#code) recovers each signature with ecrecover and requires each to be a stored owner.

## Reviewer notes

### Mechanism

Unverified Ownbit-style multisig (with extra Compound functions), read from the disassembly and decompiler. getOwners returns 3 owners, getRequired 2 (slot 2). The spend functions check that the signature count lies between the requirement and the owner count, recover each signature with the precompile (CALL with all remaining gas) over an eth_sign-prefixed hash, and require each recovered address to be flagged as an owner. The only SSTOREs in the runtime increment the nonce in slot 3, so owners and requirement cannot change; there is no DELEGATECALL or SELFDESTRUCT, and the CALLER opcode does not appear, so no function checks who calls. ETH leaves through a 2,300-gas transfer. All owners are empty accounts at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the CALLER opcode does not appear in the runtime (disassembly).
- Ruled out: a way to replace owners or the requirement: the only SSTOREs increment the nonce in slot 3; no DELEGATECALL or SELFDESTRUCT (disassembly).
- Ruled out: the earlier HIGH rating: funds lock only if owners move their own accounts to real code, which is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

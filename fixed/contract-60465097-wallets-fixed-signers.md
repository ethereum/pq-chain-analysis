---
id: contract-60465097-wallets-fixed-signers
format: 2
title: Two-of-three fixed-owner wallet locks its ETH once two owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; before that, two owners can sign the ETH
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  code: decompiled
  code_url: code/0x6bcade7cd4954af7df6cc86273d3119f8930a03a7af9198bf0d67df53c807a26.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner takes real code, have two owners sign the 0.01 ETH out to an account with no code
  (it accepts 2,300 gas).
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  has: 00000000000000000000000000000000000060003504166385b2566a81146100a2578063a0e67e2b1461017d578063c6a2a9f1146101e2578063d0590bad14610209578063d74f8edd1461022d57
  says: the dispatcher lists five functions; 0x85b2566a is the only one that spends
  for:
  - what
- id: ecrec
  bytecode: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  has: 60ff9095168582015260608501939093526080840152
  says: the signature's v, r and s are laid out for the recovery call
  for:
  - evidence-1
  - what
- id: ecrec2
  bytecode: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  has: 865af11580
  says: the recovery precompile is called with all remaining gas
  for:
  - what
- id: reqc
  bytecode: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  has: 02548751101561040757600080fd5b
  says: fewer signatures than the threshold in slot 2 revert
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  has: 00205460ff16151561066657600080fd
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - what
- id: distinct
  bytecode: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  has: 1614156106bf57600080fd
  says: a recovered address equal to another one is rejected
  for:
  - evidence-1
  - what
- id: xfer
  bytecode: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  has: 600380546001019055604051600160a060020a0386169085156108fc029086906000818181858888f1
  says: after the nonce increment the ETH is sent with a 2,300-gas stipend
  for:
  - action
  - what
- id: owners
  call: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  fn: getOwners()(address[])
  is:
  - '0x291785f92848580a7bb23458e2ba084fc120814a'
  - '0x90368039fab760283768946674c3e6f0c641a851'
  - '0x4db4504a834abc823bd6b1db010fd6e7f3c4ab85'
  says: the wallet has three owners
  for:
  - action
  - justification
  - what
- id: cnt
  storage: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  slot: 1
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the stored owner count is three
  for:
  - justification
  - what
- id: req
  storage: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  slot: 2
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: c0
  code: '0x291785f92848580a7bb23458e2ba084fc120814a'
  is: empty
  says: owner 1 has no code
  for:
  - justification
- id: c1
  code: '0x90368039fab760283768946674c3e6f0c641a851'
  is: empty
  says: owner 2 has no code
  for:
  - justification
- id: c2
  code: '0x4db4504a834abc823bd6b1db010fd6e7f3c4ab85'
  is: empty
  says: owner 3 has no code
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  is: '10000000000000000'
  says: the wallet holds 0.01 ETH
  for:
  - action
  - what
- id: payout
  tx: '0x89e7fb3c76e99e005e85b84804ab4d8f592bc9d009cc89b8336ec1a41da15b70'
  to: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  ok: true
  says: a signed spend on this wallet succeeded
  for:
  - evidence-2
- id: no1271a
  bytecode: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-60465097, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-3 wallet (0.01 ETH): three fixed owners, the only SSTORE is the nonce; payouts
    are 2,300-gas transfers, so the action names a recipient with no code. Locks once two owners take real code.
    Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s account first in the same transaction, whose code vouches for that signature; the 2,300-gas transfer pays the destination the owners name in what they sign, so they can name an account that accepts the stipend, and nothing else locks'
related: []
---

## What happens

This wallet pays out ETH only on ECDSA signatures of two of its three stored owners, with a 2,300-gas transfer; no function changes the owners. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, its 0.01 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c#code) recovers each signature with ecrecover and requires two distinct stored owners.
- [A signed spend](https://etherscan.io/tx/0x89e7fb3c76e99e005e85b84804ab4d8f592bc9d009cc89b8336ec1a41da15b70) on this wallet succeeded.

## Reviewer notes

### Mechanism

Unverified older Ownbit-style code read from the disassembly. The only spend function, 0x85b2566a, requires the amount to be at most the balance, then a validation routine requires the signature count to be at most slot 1 (owner count, 3) and at least slot 2 (threshold, 2), recovers each signature with a precompile call with all remaining gas, and requires each recovered address to be flagged in the owner mapping (slot 0) and all to be distinct. It then increments slot 3 (the spend nonce) and sends the ETH with a 2,300-gas transfer. The runtime has one SSTORE (that nonce increment), no CALLER, no DELEGATECALL, CALLCODE or SELFDESTRUCT, so owners and threshold are fixed and the caller never counts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the runtime never reads CALLER.
- Ruled out: a way to replace owners or the threshold: the only SSTORE increments slot 3; no DELEGATECALL (disassembly).
- Ruled out: owners already with real code: all three owners are empty accounts at the block.
- Ruled out: a token exit: the only spend function sends ETH; the wallet holds no priced tokens per the tool.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

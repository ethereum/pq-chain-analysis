---
id: contract-a6e72190-wallets-fixed-signers
format: 2
title: Ownbit-style wallet locks its ETH once either of its two fixed owners migrates
status: candidate
severity: INFORMATIONAL
justification: spend never checks who calls it; both owners must sign with ECDSA, and no function replaces an owner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6e7219077d88d8a3f07e81f72aa76b2f031beef'
  code: decompiled
  code_url: code/0xffc3639c72355eef4304634a43cb5aa9fbb21674e4c3ad072011f08136fb6ce4.sol
  copies: 112
  family: 7036816f502b0f2c7202873164685b96
  upgradeable: 'no'
value:
  usd: 77
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before either owner moves its account to real code, have both owners sign the ETH out to a wallet whose
  owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xa6e7219077d88d8a3f07e81f72aa76b2f031beef'
  has: 6000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680631398a5f6146100c857806385b2566a146100f3578063a0e67e2b14610209578063c6a2a9f114610275578063d0590bad146102a0578063d74f8edd14610309
  says: 'the dispatcher lists exactly six selectors: getRequired, spend, getOwners, the spend counter, generateMessageToSign,
    MAX_OWNER_COUNT'
  for:
  - evidence-1
- id: spend
  selector: '0xa6e7219077d88d8a3f07e81f72aa76b2f031beef'
  fn: spend(address,uint256,uint8[],bytes32[],bytes32[])
  says: spend is the only state-changing, value-paying function
  for:
  - justification
  - what
- id: ecrec
  bytecode: '0xa6e7219077d88d8a3f07e81f72aa76b2f031beef'
  has: 206040516020810390808403906000865af1
  says: each signature is recovered by a call to precompile 1 forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: member
  bytecode: '0xa6e7219077d88d8a3f07e81f72aa76b2f031beef'
  has: 5260200190815260200160002060009054906101000a900460ff16151561090757600080fd5b
  says: each recovered address must be flagged in the owner mapping (slot 0)
  for:
  - evidence-1
  - justification
  - what
- id: req
  call: '0xa6e7219077d88d8a3f07e81f72aa76b2f031beef'
  fn: getRequired()(uint256)
  is: 2
  says: both owner signatures are required
  for:
  - action
  - justification
  - what
- id: owners
  call: '0xa6e7219077d88d8a3f07e81f72aa76b2f031beef'
  fn: getOwners()(address[])
  is:
  - '0xeb11de3c4af9688f0b7855f1fdbb37a9efb44c71'
  - '0xf849a9bbc3c7b6c306d1971c99d07db758e7ff10'
  says: the two fixed owners
  for:
  - action
  - justification
  - what
  - whose
- id: c0
  code: '0xeb11de3c4af9688f0b7855f1fdbb37a9efb44c71'
  is: empty
  says: owner 0 has no code
  for:
  - action
- id: c1
  code: '0xf849a9bbc3c7b6c306d1971c99d07db758e7ff10'
  is: empty
  says: owner 1 has no code
  for:
  - action
- id: no1271
  selector: '0xa6e7219077d88d8a3f07e81f72aa76b2f031beef'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setters
  bytecode: '0xa6e7219077d88d8a3f07e81f72aa76b2f031beef'
  has: 6000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680631398a5f6146100c857806385b2566a146100f3578063a0e67e2b14610209578063c6a2a9f114610275578063d0590bad146102a0578063d74f8edd14610309
  says: the six exposed selectors are exhaustive; none of them writes the owner mapping
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa6e7219077d88d8a3f07e81f72aa76b2f031beef'
  is: '42938000000000000'
  says: the wallet holds 0.043 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-a6e72190, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title/what-2: required equals the two stored owners and signers must be distinct, so the ETH
    locks once EITHER owner takes real code, not once both; action: move the ETH before either owner migrates (not
    ''before a second''); spend pays by a 2,300-gas transfer, so send it to an account that accepts one (the card
    was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Ownbit-style 2-owner wallet (0.043 ETH; 112 copies, the card is this address): spend
    needs getRequired() = 2 distinct owners'' ECDSA signatures, equal to the owner count, and never reads the caller;
    no setter, no inactivity rule. Re-rated HIGH to INFORMATIONAL, PQ-17. The refuter showed it locks once either
    owner takes real code, not both; the reader corrected the title, what-2 and action.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; spend (0x85b2566a) reads no caller, so an owner or a helper contract sends the transaction, calls each migrated owner's wallet first to vouch, then calls spend; its 2,300-gas transfer goes to the destination the owners sign, so they name an account that accepts it."
related: []
---

## What happens

This wallet pays out its 0.043 ETH only when both of its two fixed owners sign with ECDSA; spend never reads who calls it. An owner whose account takes real code can no longer sign; a delegation still works. Once either owner takes real code, the ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xa6e7219077d88d8a3f07e81f72aa76b2f031beef) recovers each signature with ecrecover and checks it against a stored owner flag; six selectors, none sets an owner.

## Reviewer notes

### Mechanism

Unverified code (heimdall decompile). The dispatcher exposes six selectors: getRequired() (0x1398a5f6, returns storage slot 2), spend(address,uint256,uint8[],bytes32[],bytes32[]) (0x85b2566a), getOwners() (0xa0e67e2b), a view at slot 3 that counts completed spends (0xc6a2a9f1, currently 3), generateMessageToSign (0xd0590bad), and MAX_OWNER_COUNT() (0xd74f8edd, a constant). spend takes parallel v/r/s arrays, requires the signature count to meet getRequired() (2 at this block, equal to the owner count), recovers each signer with a STATICCALL to precompile 1 forwarding all remaining gas, and requires each recovered address to be flagged in the owner mapping (slot 0) before paying out with a raw CALL and incrementing the spend counter. The dispatcher's body before the first JUMPDEST contains no CALLER opcode, and none of the six function bodies reads msg.sender either, so spend has no direct-call path for an owner. No selector among the six writes the owner mapping, the required count, or the owners array.

### Checks

- Header facts: this address alone, at block 26,438,999; 112 addresses run this code.
- Ruled out: a direct path for an owner: no function body reads CALLER; only the recovered signatures are checked.
- Ruled out: an ERC-1271 path for an owner with code: the only function with signature arguments is spend, which only ever uses ecrecover.
- Ruled out: a way to replace an owner or the required count: the six selectors are getRequired, spend, getOwners, the spend counter, generateMessageToSign and MAX_OWNER_COUNT; none writes the owner mapping or slot 2.
- Ruled out: owners already with code: both owners are empty accounts at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas (GAS immediately before the STATICCALL), not a fixed amount.
- Ruled out: the other 111 addresses running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

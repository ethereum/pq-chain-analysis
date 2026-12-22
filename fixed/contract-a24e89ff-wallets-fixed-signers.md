---
id: contract-a24e89ff-wallets-fixed-signers
format: 2
title: Two-of-two fixed-owner wallet locks once one owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; before that, the two owners can sign the
  funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa24e89ffa7de1c1810d613833864d4d83b928b77'
  code: decompiled
  code_url: code/0x66a33e55490927eb7604b9b6e1174da74079813fb789193f0d1524b4c504fc25.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before an owner moves to real code, have both owners sign a spend of the ETH to an account that accepts
  a 2,300-gas transfer.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xa24e89ffa7de1c1810d613833864d4d83b928b77'
  has: 806301173672146100d35780631398a5f61461020957806385b2566a14610234578063a0e67e2b1461034a578063c6a2a9f1146103b6578063d0590bad146103e1578063d74f8edd1461044a57
  says: the dispatcher lists seven functions; none sets owners
  for:
  - what
- id: reqc
  bytecode: '0xa24e89ffa7de1c1810d613833864d4d83b928b77'
  has: 60018054905087511115151561091f57600080fd5b60025487511015151561093157600080fd
  says: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xa24e89ffa7de1c1810d613833864d4d83b928b77'
  has: 6020810390808403906000865af115
  says: each signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0xa24e89ffa7de1c1810d613833864d4d83b928b77'
  has: ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff161515610c1c57600080fd
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - what
- id: distinct
  bytecode: '0xa24e89ffa7de1c1810d613833864d4d83b928b77'
  has: 161415610c9057600080fd
  says: a recovered address equal to another one is rejected
  for:
  - evidence-1
  - what
- id: nonce
  bytecode: '0xa24e89ffa7de1c1810d613833864d4d83b928b77'
  has: 5b6001600354016003819055
  says: a spend increments the nonce in slot 3
  for:
  - what
- id: xfer
  bytecode: '0xa24e89ffa7de1c1810d613833864d4d83b928b77'
  has: 73ffffffffffffffffffffffffffffffffffffffff166108fc
  says: spend pays ETH with a 2,300-gas transfer
  for:
  - action
- id: no1271a
  bytecode: '0xa24e89ffa7de1c1810d613833864d4d83b928b77'
  has: 1626ba7e
  says: the code never asks an owner through ERC-1271
  absent: true
  for:
  - what
- id: no1271b
  bytecode: '0xa24e89ffa7de1c1810d613833864d4d83b928b77'
  has: 20c13b0b
  says: nor through the legacy ERC-1271 selector
  absent: true
  for:
  - what
- id: owners
  call: '0xa24e89ffa7de1c1810d613833864d4d83b928b77'
  fn: getOwners()(address[])
  is:
  - '0x7f516beae16135e4aa9a96e2492de23c99c4ad5d'
  - '0x0310700b77ae39be9f576c2e394b85be4e58dce1'
  says: the wallet has two owners
  for:
  - action
  - justification
  - what
- id: req
  call: '0xa24e89ffa7de1c1810d613833864d4d83b928b77'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa24e89ffa7de1c1810d613833864d4d83b928b77'
  is: '500000000000000'
  says: the wallet holds 0.0005 ETH
  for:
  - action
  - what
- id: c0
  code: '0x7f516beae16135e4aa9a96e2492de23c99c4ad5d'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x0310700b77ae39be9f576c2e394b85be4e58dce1'
  is: empty
  says: owner 2 has no code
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
- who: r-a24e89ff, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-2 wallet (0.0005 ETH): getOwners() = 2, getRequired() = 2, the only SSTOREs hit
    the nonce, both state-changing selectors revert on a direct owner call without signatures; ETH leaves by a 2,300-gas
    transfer. Locks once either owner takes real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with
    no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s account first in the same transaction, whose code vouches for that signature; the 2,300-gas transfer pays the destination the owners name in what they sign, so they can name an account that accepts the stipend, and nothing else locks'
related: []
---

## What happens

This wallet spends only on ECDSA signatures of both of its owners, which no function can change; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner takes real code, its 0.0005 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xa24e89ffa7de1c1810d613833864d4d83b928b77#code) recovers each signature with ecrecover and requires as many distinct stored owners as getRequired, which is two.

## Reviewer notes

### Mechanism

Unverified older Ownbit code, read from the disassembly. The dispatcher lists spend, spendERC20, getOwners, getRequired, getSpendNonce, generateMessageToSign and MAX_OWNER_COUNT. Both spend functions require the signature count to be at most the owner count (slot 1) and at least the required count (slot 2, 2 at the block), recover each signature by a CALL to the precompile forwarding all remaining gas, and revert unless every recovered address is flagged in the owner mapping (slot 0) and all differ. The only SSTOREs increment the spend nonce (slot 3). No CALLER opcode, no DELEGATECALL. spend pays ETH with a 2,300-gas transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the code never reads CALLER.
- Ruled out: a way to replace owners or the required count: the only SSTOREs write the nonce in slot 3; no DELEGATECALL.
- Ruled out: owners already with code: both owners are empty accounts at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

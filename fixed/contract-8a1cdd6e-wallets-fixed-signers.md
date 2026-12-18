---
id: contract-8a1cdd6e-wallets-fixed-signers
format: 2
title: Two-of-two fixed-owner wallet locks once one owner moves to real code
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
  address: '0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20'
  code: decompiled
  code_url: code/0x98362588c5f9ba5372d948f53753d634e96c0ea1a419897462a08f7654ece649.sol
  copies: 3
  family: 4fd38facf607485828b394a797e45d33
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before either owner moves to real code, have two owners sign the ETH out to an account that accepts a 2,300-gas
  transfer.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20'
  has: 608060405260043610610078576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680631398a5f6146100c857
  says: the dispatcher starts with getRequired (0x1398a5f6)
  for:
  - what
- id: owners
  call: '0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20'
  fn: getOwners()(address[])
  is:
  - '0x234d65767f634234f0b3b94c75d5bab33f8041da'
  - '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  says: the wallet has 2 owners
  for:
  - action
  - justification
  - what
- id: req
  call: '0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: reqc
  bytecode: '0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20'
  has: 60025487511015151561091757600080fd5b
  says: fewer signatures than the stored requirement (slot 2) revert
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20'
  has: 60206040516020810390808403906000865af1158015610a
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20'
  has: 60002060009054906101000a900460ff161515610c0257600080fd5b
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - justification
  - what
- id: xfer2300
  bytecode: '0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20'
  has: 166108fc859081150290604051600060405180
  says: 'the ETH payout CALL gets gas iszero(value)*2300: a 2,300-gas transfer'
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20'
  is: '1013900000000000'
  says: the wallet's ETH balance
  for:
  - what
- id: no1271a
  bytecode: '0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: c0
  code: '0x234d65767f634234f0b3b94c75d5bab33f8041da'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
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
- who: r-8a1cdd6e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-2 wallet (0.001 ETH): both owners fixed in storage, no setter, no ERC-1271, no
    direct-call bypass. Locks once either owner takes real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter
    agreed with no objection (second refuter after a refused session).'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s account first in the same transaction, whose code vouches for that signature; the 2,300-gas transfer pays the destination the owners name in what they sign, so they can name an account that accepts the stipend, and nothing else locks'
related: []
---

## What happens

This wallet spends ETH or tokens on ECDSA signatures from two of its 2 owners, fixed in its code; anyone can relay them. An owner whose account takes real code can no longer sign; a delegation still works. Once one owner takes real code, its 0.0010139 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20#code) recovers each signature with ecrecover and requires each to be a stored owner.

## Reviewer notes

### Mechanism

Unverified Ownbit-style multisig, read from the disassembly and decompiler. getOwners returns 2 owners, getRequired 2 (slot 2). The spend functions check that the signature count lies between the requirement and the owner count, recover each signature with the precompile (CALL with all remaining gas) over an eth_sign-prefixed hash, and require each recovered address to be flagged as an owner. The only SSTOREs in the runtime increment the nonce in slot 3, so owners and requirement cannot change; there is no DELEGATECALL or SELFDESTRUCT, and the CALLER opcode does not appear, so no function checks who calls. ETH leaves through a 2,300-gas transfer. All owners are empty accounts at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the CALLER opcode does not appear in the runtime (disassembly).
- Ruled out: a way to replace owners or the requirement: the only SSTOREs increment the nonce in slot 3; no DELEGATECALL or SELFDESTRUCT (disassembly).
- Ruled out: the earlier HIGH rating: funds lock only if owners move their own accounts to real code, which is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

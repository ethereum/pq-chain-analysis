---
id: contract-ce2c9338-wallets-fixed-signers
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
  address: '0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60'
  code: bytecode
  code_url: https://etherscan.io/address/0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before two of the three owners move their accounts to real code, have two owners sign the USDT out to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60'
  has: 6301173672146100de5780630940a279146102145780631398a5f6146102aa5780631a2fe48e146102d557806385b2566a14610415578063a0e67e2b1461052b578063c6a2a9f114610597578063d74f8edd146105c257
  says: the dispatcher lists eight functions; none sets owners
  for:
  - what
- id: reqc
  bytecode: '0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60'
  has: 600254875110151515610f5a57600080fd
  says: the signature count must be at least the required count (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60'
  has: 5060206040516020810390808403906000865af1
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60'
  has: 200190815260200160002060009054906101000a900460ff16151561
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - what
  - whose
- id: distinct
  bytecode: '0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60'
  has: 73ffffffffffffffffffffffffffffffffffffffff1614156112c157600080fd
  says: a recovered address equal to an earlier one is rejected
  for:
  - evidence-1
  - what
- id: nonce
  bytecode: '0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60'
  has: '6001600354016003819055'
  says: the spends increment the nonce in slot 3
  for:
  - what
- id: owners
  call: '0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60'
  fn: getOwners()(address[])
  is:
  - '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  - '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  - '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  says: the wallet has three owners
  for:
  - action
  - justification
  - what
  - whose
- id: req
  call: '0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60'
  data: '0x1398a5f6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60'
  is: 100000
  says: the wallet holds 0.1 USDT
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: no1271a
  bytecode: '0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60'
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-ce2c9338, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the wallet has no Compound deposits (spend nonce 0, no cETH/cUSDT/cDAI); say it can also
    deposit to Compound, or drop ''its Compound deposits'' (the card was edited after this answer)'
- who: reader-18, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified 2-of-3 wallet: moving funds, Compound actions included, needs ECDSA signatures
    from two of three fixed owners; no function changes the owners or the threshold, there is no ERC-1271 path,
    and the recovery gets all remaining gas. Re-rated from HIGH to INFORMATIONAL (PQ-17, migration notice): funds
    lock only once two owners move their accounts to real code. It holds 0.1 USDT and no ETH and has never made
    a signed spend. The refuter''s one objection holds: the wallet has no Compound deposits (spend nonce 0, no cTokens),
    so I changed the first sentence of What happens from ''including its Compound deposits'' to ''and can deposit
    to Compound''. The refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact holds on the node. The disassembly checks show a 2-of-3 ECDSA wallet with fixed owners, no ERC-1271 path and an all-gas recovery; the owners have no code, so it is a migration notice (INFORMATIONAL, PQ-17). The holdings sentence matches the USDT balance read, and the wording now says the wallet can deposit to Compound, not that it holds deposits."
  claims: "24a5980ccf0ac61f0187c1b06d0f7fe4064933cf72295dbe8b7dffa5348abdb8"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet moves funds, and can deposit to Compound, only on ECDSA signatures of two of its three owners, which no function can change. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners have real code, its 0.1 USDT locks.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xce2c93380cbd0152ec1dc836bbb7eba85ddbcd60#code) recovers each signature with ecrecover and requires getRequired (two) distinct stored owners.

## Reviewer notes

### Mechanism

Unverified older Ownbit-style code with Compound actions, read from the disassembly. The dispatcher lists eight functions: three signed spends (0x85b2566a for ETH, 0x01173672 and 0x1a2fe48e for tokens and Compound mint/redeem), generateMessageToSign, getRequired, getOwners, the spend nonce getter and MAX_OWNER_COUNT (9). Every one of the six value-moving branches first requires the shared signature check at 0x0f0c, then increments the nonce (slot 3) and calls out. The check requires equal v, r, s lengths, a count of at most the owner count (slot 1, three) and at least the required count (slot 2, two), recovers each signature with the precompile forwarding all remaining gas over an Ethereum-signed-message hash, requires each recovered address to be flagged in the owner mapping (slot 0) and rejects duplicates. All six SSTOREs write slot 3; there is no CALLER, DELEGATECALL or SELFDESTRUCT opcode, so no function changes owners or the required count and the caller never counts as an owner. The three owners are empty accounts at the block; the spend nonce is 0. Under EIP-8151 an owner with real code no longer recovers, so once two owners have real code no spend can reach two signatures.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a way to replace owners or the required count: all six SSTOREs write the nonce in slot 3; the disassembly has no DELEGATECALL or SELFDESTRUCT.
- Ruled out: a direct call by an owner instead of a signature: the disassembly has no CALLER opcode.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas.
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: other holdings: no ETH, and no balance in cETH, cUSDT, cDAI, cUSDC, DAI or USDC at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

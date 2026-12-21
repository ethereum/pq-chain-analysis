---
id: contract-01229270-wallets-fixed-signers
format: 2
title: Three-of-three fixed-owner wallet locks once one owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; before that, the three owners can sign the
  funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  code: decompiled
  code_url: code/0xa606c087d4d94b996be57c72c8d763a2957245a8bcce7629a771adf6da3eff42.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before any owner moves its account to real code, have all three owners sign a transfer of the USDT to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  has: 60806040526004361061007e575f3560e01c8063c6a2a9f11161004d578063c6a2a9f11461017b578063cc79f97b146101a5578063d74f8edd146101cf578063f23a6e61146101f95761007f565b80631398a5f6146100c3578063150b7a02146100ed5780637c99df4a14610129578063a0e67e2b146101515761007f56
  says: the dispatcher lists eight functions; none sets owners
  for:
  - what
- id: spendsel
  selector: '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  fn: spend(address,uint256,uint8[],bytes32[],bytes32[],bytes)
  says: spend is in the dispatcher
  for:
  - what
- id: reqc
  bytecode: '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  has: 60018054905085511115610530575f80fd5b6002548551101561053f575f80fd
  says: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  has: 602081039080840390855afa158015
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  has: ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff166107db575f915050610883
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - what
- id: distinct
  bytecode: '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  has: '160361085657'
  says: a recovered address equal to another one is rejected
  for:
  - evidence-1
  - what
- id: sstore
  bytecode: '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  has: 5b600160035461037891906110e8565b6003819055
  says: the spend increments the nonce in slot 3
  for:
  - what
- id: owners
  call: '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  fn: getOwners()(address[])
  is:
  - '0xe85ebd1541c0e48ef5fee688ecd253ea9ed6ce95'
  - '0xf7ea3791af4fbd6501babe051b3930241a866395'
  - '0xdc6ccd020ce65caf5436bcd8c929eef1b48b4f5b'
  says: the wallet has three owners
  for:
  - action
  - justification
  - what
- id: req
  call: '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  fn: getRequired()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: payout
  tx: '0x158d59f94d097ebf10d800e2013d52a68250b457ba9afaad71d780600751bad9'
  to: '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  ok: true
  says: a signed spend on this wallet succeeded
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  is: 1812213
  says: the wallet holds 1.81 USDT
  for:
  - action
  - what
- id: no1271a
  bytecode: '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x01229270e0ccc1c1236771f47d870cd8119f0b13'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: c0
  code: '0xe85ebd1541c0e48ef5fee688ecd253ea9ed6ce95'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0xf7ea3791af4fbd6501babe051b3930241a866395'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: c2
  code: '0xdc6ccd020ce65caf5436bcd8c929eef1b48b4f5b'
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
- who: r-01229270, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 3-of-3 wallet (1.81 USDT): three stored owners, all three signatures needed, the only
    storage write is the spend counter, spending never checks the caller. Locks once any one owner takes real code.
    Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s wallet first in the same transaction, whose code vouches for that signature; the payout is a general call with no fixed gas, so nothing else locks'
related: []
---

## What happens

This wallet spends only on ECDSA signatures of all three of its owners, which no function can change; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner takes real code, its 1.81 USDT is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x01229270e0ccc1c1236771f47d870cd8119f0b13#code) recovers each signature with ecrecover and requires as many distinct stored owners as getRequired, which is three.
- [A signed spend](https://etherscan.io/tx/0x158d59f94d097ebf10d800e2013d52a68250b457ba9afaad71d780600751bad9) on this wallet succeeded.

## Reviewer notes

### Mechanism

Unverified Ownbit-style code, read from the disassembly. The dispatcher lists eight functions; the spend function 0x7c99df4a (spend(address,uint256,uint8[],bytes32[],bytes32[],bytes)) requires the v, r and s arrays to have equal length, the signature count to be at most the owner count (slot 1) and at least the required count (slot 2, 3 at the block), then recovers each signature with the precompile forwarding all remaining gas, and requires every recovered address to be flagged in the owner mapping (slot 0) and all recovered addresses to differ. The only storage write in the runtime is the spend nonce (slot 3); there is no delegatecall. msg.sender appears only in the event for received ETH. getOwners returns three owners and getRequired returns 3.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: CALLER is read only in the receive event, never in the spend checks.
- Ruled out: a way to replace owners or the required count: the only SSTORE writes the nonce in slot 3; no delegatecall.
- Ruled out: owners already with code: all three owners are empty accounts at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

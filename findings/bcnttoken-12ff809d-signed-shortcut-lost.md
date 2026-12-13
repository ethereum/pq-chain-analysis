---
id: bcnttoken-12ff809d-signed-shortcut-lost
format: 2
title: Signed transfer stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed transfer recovers its signer with ECDSA only; the holder's direct transfer is unaffected.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12ff809d4653fc4ca8387a44b922508239424214'
  name: BCNTToken
  code: verified
  code_url: https://etherscan.io/address/0x12ff809d4653fc4ca8387a44b922508239424214#code
  copies: 2
  family: 6045fac482b107c2f0fafb2879f21495
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: send with transfer instead of a signed transfer before moving your account to real code.'
evidence_level: source
checks:
- id: tps
  source: '0x12ff809d4653fc4ca8387a44b922508239424214'
  file: BCNTToken.sol
  line: 349
  has: address from = ECRecovery.recover(hashedTx, _signature);
  says: the signed transfer takes the sender from the recovered address
  for:
  - action
  - evidence-1
  - what
- id: rec
  source: '0x12ff809d4653fc4ca8387a44b922508239424214'
  file: BCNTToken.sol
  line: 44
  has: return ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x12ff809d4653fc4ca8387a44b922508239424214'
  file: BCNTToken.sol
  line: 92
  has: function transfer(address _to, uint256 _value) public returns (bool) {
  says: a holder can move tokens with a direct transfer
  for:
  - action
  - justification
  - what
- id: nolast
  bytecode: '0x12ff809d4653fc4ca8387a44b922508239424214'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - justification
  - what
- id: nolast2
  selector: '0x12ff809d4653fc4ca8387a44b922508239424214'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: no isValidSignature function
  for:
  - what
- id: live
  call: '0x12ff809d4653fc4ca8387a44b922508239424214'
  fn: transferPreSigned(bytes,address,uint256,uint256,uint256,uint256)(bool)
  args:
  - '0x95ed8c28700c82490a46b630d521910e875fcc31515f66727cf4eb915193df7266c1433841ddb6e1bb3dc18ff16c372d8b05709f0897af867422d669c0f027941b'
  - '0x00000000000000000000000000000000000000b1'
  - 1
  - 0
  - 1
  - 99999999
  is: true
  override:
    '0x12ff809d4653fc4ca8387a44b922508239424214':
      stateDiff:
        '0xb36a56a3e0e31891f2bc0dc5abde80e923f8160f8a87fde890d7a2754a437b6e': '0x0000000000000000000000000000000000000000000000000000000000000064'
  says: with a throwaway key's balance set, its signature moves tokens
  for:
  - what
- id: bad
  call: '0x12ff809d4653fc4ca8387a44b922508239424214'
  fn: transferPreSigned(bytes,address,uint256,uint256,uint256,uint256)(bool)
  args:
  - '0x95ed8c28700c82490a46b630d521910e875fcc31515f66727cf4eb915193df7266c1433841ddb6e1bb3dc18ff16c372d8b05709f0897af867422d669c0f027941b'
  - '0x00000000000000000000000000000000000000b1'
  - 2
  - 0
  - 1
  - 99999999
  reverts: true
  override:
    '0x12ff809d4653fc4ca8387a44b922508239424214':
      stateDiff:
        '0xb36a56a3e0e31891f2bc0dc5abde80e923f8160f8a87fde890d7a2754a437b6e': '0x0000000000000000000000000000000000000000000000000000000000000064'
  says: the same signature over other terms reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12ff809d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BCNTToken (verified, immutable, no owner): transferPreSigned takes its sender from a plain ecrecover,
    no ERC-1271 selector (bytecode and selector checks), the holder''s direct transfer is unaffected, and a throwaway
    key''s signature moves tokens while one over other terms reverts. PQ-19, INFORMATIONAL (a holder breaks it only
    by moving its own account to code; was LOW); holders send with transfer instead. Author''s draft unchanged by
    the reader; the refuter agreed with no objections. A second address runs the same code: its card is the copies''
    (listed on the task).'
- who: "reader-64"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferPreSigned (BCNTToken.sol:349) takes its signer from plain ecrecover (line 44), no ERC-1271; live/bad checks show the path runs; transfer (line 92) stays direct."
  claims: "1becefd16af0c10cd12b2d67f7acc38a8436953aa4d8943767388eafe8fdaeb1"
related: []
---

## What happens

A holder moves tokens by a direct transfer, or by a signed transfer a relayer sends. The signed transfer recovers its signer with ECDSA and asks no ERC-1271 contract, so holders whose accounts take real code lose it. The signed path runs: a valid signature moves tokens; one over other terms reverts.

## Evidence

- The [token's code](https://etherscan.io/address/0x12ff809d4653fc4ca8387a44b922508239424214#code) takes the signer from an ECDSA recovery in its signed transfer.

## Reviewer notes

### Mechanism

tps shows the signed transfer takes its sender from the recovery in rec; nolast and nolast2 show no ERC-1271 selector; direct shows the holder's own transfer; live and bad show the signed path runs and rejects other terms.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a pause, cap or sale flag on the signed transfer: tps shows only the zero-address, unused-signature and expiry requires; live runs it at the block.
- Ruled out: an ERC-1271 path: nolast and nolast2 find none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

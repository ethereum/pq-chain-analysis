---
id: gearingtokenwitherc20v2-03e459d9-signed-shortcut-lost
format: 2
title: Delegate-by-signature stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed path is lost for such a holder; the direct setDelegate still works. Dormant: total
  supply is 0.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03e459d9c3a9bc22219cad16fa59052e273960c7'
  name: GearingTokenWithERC20V2
  code: verified
  code_url: https://etherscan.io/address/0x0f19d1dad6a9fc6620ffab1623570722543f4789#code
  proxy_of: '0x0f19d1dad6a9fc6620ffab1623570722543f4789'
  copies: 20
  family: f86d8ea327c30fba8b38bdd0be96876d
  upgradeable: 'no'
  admin: '0x73f628ff318500fb4209dac396de6fc80051d0d9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setDelegate from the account itself instead of signing, once that account takes real code.
evidence_level: source
checks:
- id: ecr
  source: '0x0f19d1dad6a9fc6620ffab1623570722543f4789'
  file: contracts/v2/lib/DelegateAble.sol
  line: 83
  has: address recoveredAddress = ecrecover(digest, signature.v, signature.r, signature.s);
  says: the signature is recovered with ecrecover and the result is compared with the delegator
  for:
  - evidence-1
  - justification
  - what
- id: sig
  source: '0x0f19d1dad6a9fc6620ffab1623570722543f4789'
  file: contracts/v2/lib/DelegateAble.sol
  line: 72
  has: function setDelegateWithSignature(
  says: the signed path is setDelegateWithSignature
  for:
  - evidence-1
  - what
- id: guard
  source: '0x0f19d1dad6a9fc6620ffab1623570722543f4789'
  file: contracts/v2/lib/DelegateAble.sol
  line: 80
  has: require(params.deadline >= block.timestamp, InvalidSignature());
  says: the only guards on the signed path are the deadline and the nonce (lines 80-81)
  for:
  - what
- id: direct
  source: '0x0f19d1dad6a9fc6620ffab1623570722543f4789'
  file: contracts/v2/lib/DelegateAble.sol
  line: 56
  has: function setDelegate(address delegatee, bool isDelegate_) external virtual {
  says: setDelegate lets the caller set its own delegate directly
  for:
  - action
- id: live
  call: '0x03e459d9c3a9bc22219cad16fa59052e273960c7'
  data: '0x21e439ef0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000d100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c82c240a749436441c9b5f612f2e19e89fe3a23e913012a3997b277c4b4812c3a4caec0c191355d46699c5626103c19e4b81b688459eb08f6b820e8e4e6ef7ff6'
  is: 0x
  says: a valid signature by the delegator is accepted at the block (call does not revert)
  for:
  - notes
- id: nostub
  call: '0x03e459d9c3a9bc22219cad16fa59052e273960c7'
  data: '0x21e439ef0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000d100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c79ba6e14f2cd06e88078ceeaa0b23cb05c356e01faa39738f922d1dee1a8e0e34ff8aa858a7ea901f13e2b7553a3a414ba8788bc6e0606fb2cdc90fd52ae20c9'
  reverts_with: '0x8baa579f'
  says: a signature by another key is refused with InvalidSignature
  for:
  - notes
- id: stub
  call: '0x03e459d9c3a9bc22219cad16fa59052e273960c7'
  data: '0x21e439ef0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000d100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c79ba6e14f2cd06e88078ceeaa0b23cb05c356e01faa39738f922d1dee1a8e0e34ff8aa858a7ea901f13e2b7553a3a414ba8788bc6e0606fb2cdc90fd52ae20c9'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x8baa579f'
  says: with ERC-1271-answering code at the delegator the same call is still refused
  for:
  - justification
  - what
- id: magic
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub at the delegator answers the ERC-1271 magic value
  for:
  - notes
- id: directok
  call: '0x03e459d9c3a9bc22219cad16fa59052e273960c7'
  fn: setDelegate(address,bool)()
  args:
  - '0x00000000000000000000000000000000000000d1'
  - true
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: []
  says: the account itself can set a delegate by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x03e459d9c3a9bc22219cad16fa59052e273960c7'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0 at the block, so nobody holds a position
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x03e459d9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: contract is a matured market (maturity 2025-09-29) with totalSupply 0 at the block; delegation
    has no position to act on; card calls the path live without stating dormancy (the card was edited after this
    answer)'
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed delegate call recovers the signer with ecrecover only (no ERC-1271
    branch), the direct setDelegate still works; dormant (total supply 0, the market matured); the refuter''s one
    objection (the card called the path live) was fixed by the author.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DelegateAble.sol:83 recovers with ecrecover only; stub vs nostub refuse the same call with and without ERC-1271 code; direct setDelegate (line 56) and supply 0 settle the rest"
  claims: "1f9b60e8970945c870d8efa25d5a72c4c676a41603873e1ddcd69d2470185df8"
related: []
---

## What happens

setDelegateWithSignature recovers the signer with ecrecover and requires it to be the delegator, with no ERC-1271 branch. A holder whose account takes real code can no longer use it; setDelegate called by the account itself still works. Dormant: total supply is 0, so nobody holds a position.

## Evidence

- [setDelegateWithSignature](https://etherscan.io/address/0x0f19d1dad6a9fc6620ffab1623570722543f4789#code) checks the signer with ecrecover only.

## Reviewer notes

### Mechanism

ecr and sig: the signed path recovers the signer with ecrecover and compares it with the delegator. guard: deadline and nonce are the only guards. stub vs nostub: the same call is refused with and without ERC-1271-answering code (magic) at the delegator, so no ERC-1271 branch. direct and directok: the direct call works. supply: total supply is 0, so the path is dormant.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 path for delegators with code: stub refuses the same call that nostub refuses, and magic shows the stub answers.
- Ruled out: a pause or sale guard on the signed path: guard lists only the deadline and nonce checks; supply shows it is dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

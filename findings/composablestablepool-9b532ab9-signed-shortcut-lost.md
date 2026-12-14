---
id: composablestablepool-9b532ab9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; the holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b532ab955417afd0d012eb9f7389457cd0ea712'
  name: ComposableStablePool
  code: verified
  code_url: https://etherscan.io/address/0x9b532ab955417afd0d012eb9f7389457cd0ea712#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve, not permit, before moving an account to real code.
evidence_level: source
checks:
- id: name
  source: '0x9b532ab955417afd0d012eb9f7389457cd0ea712'
  file: contracts/ComposableStablePool.sol
  line: 51
  has: contract ComposableStablePool is
  says: the contract's name
  for:
  - name
- id: supply
  call: '0x9b532ab955417afd0d012eb9f7389457cd0ea712'
  fn: totalSupply()(uint256)
  is: 2596148429267413834646553179468752
  says: total supply of the pool token is above 0, so it has holders
  for:
  - what
- id: rec
  source: '0x9b532ab955417afd0d012eb9f7389457cd0ea712'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 88
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
- id: cmp
  source: '0x9b532ab955417afd0d012eb9f7389457cd0ea712'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 91
  has: return (recoveredAddress != address(0) && recoveredAddress == account);
  says: the recovered address is compared with the owner, and nothing else is asked
  for:
  - evidence-1
  - what
- id: permit
  source: '0x9b532ab955417afd0d012eb9f7389457cd0ea712'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 51
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
  says: permit checks the signature this way
  for:
  - evidence-1
  - what
- id: approve
  source: '0x9b532ab955417afd0d012eb9f7389457cd0ea712'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 53
  has: _approve(owner, spender, value);
  says: a valid permit approves the spender
  for:
  - notes
- id: good
  call: '0x9b532ab955417afd0d012eb9f7389457cd0ea712'
  data: '0xd505accf00000000000000000000000023979d441c41bc60e84c318cd918ed914bee4c73000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b0666ec5070a96bd9aab266c8bf27ecda91c2cb7880a7295c0c018fdee22f4c1816b1a8ffe6eaf0ed21c5415d01603d8e501c565f530bed54c34e9b6dffaa4d70'
  is: 0x
  says: a permit signed by a throwaway key for its own address is accepted
  for:
  - what
- id: bad
  call: '0x9b532ab955417afd0d012eb9f7389457cd0ea712'
  data: '0xd505accf00000000000000000000000023979d441c41bc60e84c318cd918ed914bee4c73000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b8f06b26e72224a89fcf4eced7e52a7a3b6aa7dcfbccd5a463def7732c18f0d3d280d5c47abedd0e9ca6cb680754c7a7ebb91d90b124234ca0f04126ebc9d411b'
  reverts_with: BAL#504
  says: the same permit with a bad signature reverts
  for:
  - notes
- id: badstub
  call: '0x9b532ab955417afd0d012eb9f7389457cd0ea712'
  data: '0xd505accf00000000000000000000000023979d441c41bc60e84c318cd918ed914bee4c73000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b8f06b26e72224a89fcf4eced7e52a7a3b6aa7dcfbccd5a463def7732c18f0d3d280d5c47abedd0e9ca6cb680754c7a7ebb91d90b124234ca0f04126ebc9d411b'
  override:
    '0x23979d441c41bc60e84c318cd918ed914bee4c73':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: BAL#504
  says: with code answering the ERC-1271 magic value at the owner, the bad signature still reverts
  for:
  - what
- id: direct
  call: '0x9b532ab955417afd0d012eb9f7389457cd0ea712'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - 1000
  from: '0x23979d441c41bc60e84c318cd918ed914bee4c73'
  override:
    '0x23979d441c41bc60e84c318cd918ed914bee4c73':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the same address, given that code, can still approve directly
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9b532ab9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's _ensureValidSignature uses ecrecover == owner only (EOASignaturesValidator.sol:88,91); good permit accepted, bad reverts BAL#504 even with ERC-1271 stub; approve works; supply > 0 so live."
  claims: "447570185fc25b696a98d6c7cefaeee4ce65b10a1bd897672828f578a3081617"
related: []
---

## What happens

The pool token's permit accepts a valid ECDSA signature from a holder; total supply is above 0. It never asks the account through ERC-1271, so an account that takes real code can no longer sign; direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x9b532ab955417afd0d012eb9f7389457cd0ea712#code) recovers the signer with ecrecover and compares it with the owner.

## Reviewer notes

### Mechanism

permit (check permit) recovers the signer with ecrecover and compares it to the owner (rec, cmp). good is accepted; bad reverts with or without ERC-1271-answering code at the owner (bad, badstub). direct shows approve from that address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: badstub reverts even with code answering the magic value at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

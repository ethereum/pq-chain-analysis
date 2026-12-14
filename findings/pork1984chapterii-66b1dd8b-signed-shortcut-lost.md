---
id: pork1984chapterii-66b1dd8b-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder's signed relayed call is refused once the holder's account takes real code, while calling
  directly still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66b1dd8b17849e270075229b901ba9ef5dc3a8dc'
  name: Pork1984ChapterII
  code: verified
  code_url: https://etherscan.io/address/0x66b1dd8b17849e270075229b901ba9ef5dc3a8dc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdca119ab841e632f8bc9aa003dccdeba9c6d2907'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call the contract directly from the account instead of relaying a signed call, once the account moves to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x66b1dd8b17849e270075229b901ba9ef5dc3a8dc'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 98
  has: signer ==
  says: the signer must equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: valid-sig
  call: '0x66b1dd8b17849e270075229b901ba9ef5dc3a8dc'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x5147127279839B3FB0aF4264EA21Ce99D2270edE'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xcc3941415ecc0884de0626031c4f7d48df5d660678aaf1717a15306325690b79'
  - '0x0db89f2dd3a1e7d63984542dee3927f6f925b19c3cc6ffccb543bdf7108efe33'
  - '27'
  is: 0x
  says: a right signature by a throwaway key is accepted and the relayed call succeeds
  for:
  - what
- id: bad-sig-stub
  call: '0x66b1dd8b17849e270075229b901ba9ef5dc3a8dc'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x5147127279839B3FB0aF4264EA21Ce99D2270edE'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xcc3941415ecc0884de0626031c4f7d48df5d660678aaf1717a15306325690b79'
  - '0x0db89f2dd3a1e7d63984542dee3927f6f925b19c3cc6ffccb543bdf7108efe33'
  - '28'
  reverts_with: Signer and signature do not match
  override:
    '0x5147127279839b3fb0af4264ea21ce99d2270ede':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with ERC-1271-answering code at the holder, a wrong signature is still refused
  for:
  - justification
  - what
- id: bad-sig-plain
  call: '0x66b1dd8b17849e270075229b901ba9ef5dc3a8dc'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x5147127279839B3FB0aF4264EA21Ce99D2270edE'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xcc3941415ecc0884de0626031c4f7d48df5d660678aaf1717a15306325690b79'
  - '0x0db89f2dd3a1e7d63984542dee3927f6f925b19c3cc6ffccb543bdf7108efe33'
  - '28'
  reverts_with: Signer and signature do not match
  says: the same wrong signature is refused with no code at the holder
  for:
  - justification
  - what
- id: supply
  call: '0x66b1dd8b17849e270075229b901ba9ef5dc3a8dc'
  fn: totalSupply()(uint256)
  args: []
  is: '1936'
  says: total supply reads 1936
  for:
  - what
- id: paused
  call: '0x66b1dd8b17849e270075229b901ba9ef5dc3a8dc'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the pause flag reads false
  for:
  - what
- id: direct
  call: '0x66b1dd8b17849e270075229b901ba9ef5dc3a8dc'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 'true'
  from: '0x5147127279839B3FB0aF4264EA21Ce99D2270edE'
  says: the holder's direct call runs
  is: 0x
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
- who: r-0x66b1dd8b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction verifies only signer == ecrecover (NativeMetaTransaction.sol:98), no ERC-1271; valid-sig succeeds, bad-sig-stub refuses, direct setApprovalForAll runs."
  claims: "6126a976fe228fccc380d407950b448172cdec7d2b796d6c1cc184d1b3de15a6"
related: []
---

## What happens

A relayed call runs only if the holder's signature recovers to the holder with ECDSA; no ERC-1271 contract is asked. The path is live: total supply is 1936 and the pause flag reads false. The holder can still call directly.

## Evidence

- [verify](https://etherscan.io/address/0x66b1dd8b17849e270075229b901ba9ef5dc3a8dc#code) accepts a relayed call only if the recovered address equals the holder.

## Reviewer notes

### Mechanism

recover shows the signer compared with ecrecover's result. bad-sig-stub and bad-sig-plain refuse a wrong signature alike, with and without ERC-1271-answering code at the holder. valid-sig accepts a right signature. direct runs the same function from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: bad-sig-stub refuses the wrong signature like bad-sig-plain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

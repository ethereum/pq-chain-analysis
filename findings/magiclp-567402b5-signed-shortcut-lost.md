---
id: magiclp-567402b5-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for holders whose accounts take real code; the holder's own approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x567402b5e442e0a631aab1e69adc9747bfea1561'
  name: MagicLP
  code: verified
  code_url: https://etherscan.io/address/0x567402b5e442e0a631aab1e69adc9747bfea1561#code
  copies: 4
  family: 7933bba71d2bc3fa81736de501e36f83
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x567402b5e442e0a631aab1e69adc9747bfea1561'
  fn: totalSupply()(uint256)
  is: '20000000000000000000'
  says: the contract's token has a total supply of 20 tokens (18 decimals), so holders exist
  for:
  - what
- id: clone
  bytecode: '0x567402b5e442e0a631aab1e69adc9747bfea1561'
  has: 363d3d37363d736c843d25a2b0ee3e8844492e891dc7257645023a5af43d3d93803e602a57fd5bf3
  says: the code at this address forwards every call to the implementation 0x6c843d25a2b0ee3e8844492e891dc7257645023a
  for:
  - name
- id: recover
  source: '0x6c843d25a2b0ee3e8844492e891dc7257645023a'
  file: lib/solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: the implementation's permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x6c843d25a2b0ee3e8844492e891dc7257645023a'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 355
  - 360
  has: if iszero(eq(mload(returndatasize()), owner))
  says: permit reverts InvalidPermit unless the recovered address equals owner
  for:
  - evidence-1
  - justification
  - what
- id: live
  call: '0x567402b5e442e0a631aab1e69adc9747bfea1561'
  says: permit accepts a valid signature of an account with no code (a throwaway key at nonce 0, deadline at its
    maximum), so the signed path runs
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b6703882ed20cccaee1e9ebd400984c685b7631218af705111e7b5f635aeed03879a4d2a7c3cf9f6bd84fea4b74b90269232dfb005fbb2295340689217a45e56e'
  is: 0x
  for:
  - what
- id: badplain
  call: '0x567402b5e442e0a631aab1e69adc9747bfea1561'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x6703882ed20cccaee1e9ebd400984c685b7631218af705111e7b5f635aeed038'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: the same permit with an invalid signature reverts InvalidPermit
  for:
  - notes
- id: badstub
  call: '0x567402b5e442e0a631aab1e69adc9747bfea1561'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x6703882ed20cccaee1e9ebd400984c685b7631218af705111e7b5f635aeed038'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same invalid signature still reverts when the owner has code answering the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x567402b5e442e0a631aab1e69adc9747bfea1561'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: the holder's own approve call succeeds
  for:
  - action
  - justification
  - what
- id: name
  source: '0x6c843d25a2b0ee3e8844492e891dc7257645023a'
  file: src/mimswap/MagicLP.sol
  line: 25
  has: contract MagicLP is ERC20, ReentrancyGuard, Owned {
  says: the implementation this clone forwards to declares contract MagicLP
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit accepts the owner''s
    ECDSA signature only and an ERC-1271 stub changes nothing, approve works; the refuter was unsure only because
    no replay is listed for this code family (no objection to a claim).'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (solady ERC20.sol:351-360) recovers via ecrecover and requires owner; no isValidSignature anywhere; badstub reverts, live accepts, supply 20e18, approve works"
  claims: "e13861733623daa9a183cb910863811924217e0a5423c24601f2e48fa9a4a7b6"
related: []
---

## What happens

Total supply is 20 tokens, and permit accepts a valid ECDSA signature. The signature is recovered with ecrecover and compared with the owner; the owner's code is never asked. A holder whose account takes real code can no longer approve by signature, but approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x6c843d25a2b0ee3e8844492e891dc7257645023a#code) recovers the signer with ecrecover and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

Calls to this address are forwarded to the implementation (clone). Its permit recovers the signer with the precompile and requires it to equal owner (recover, compare). badplain and badstub show the owner's code is not asked; live shows the path runs; approve shows the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: badstub reverts with the same error as badplain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

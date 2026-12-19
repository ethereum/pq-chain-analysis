---
id: reciprocalusd-86ec3b9a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; approve from the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86ec3b9a7206d647d3ac380c1f9fcce2459c092b'
  name: ReciprocalUSD
  code: verified
  code_url: https://etherscan.io/address/0x86ec3b9a7206d647d3ac380c1f9fcce2459c092b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve from the holder's own account instead of permit before moving that account to real code.
evidence_level: source
checks:
- id: name
  source: '0x86ec3b9a7206d647d3ac380c1f9fcce2459c092b'
  file: src/core/ReciprocalUSD.sol
  line: 6
  has: contract ReciprocalUSD is ERC20, ERC20Permit {
  says: the contract is ReciprocalUSD and inherits ERC20Permit
  for:
  - what
- id: recover
  source: '0x86ec3b9a7206d647d3ac380c1f9fcce2459c092b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x86ec3b9a7206d647d3ac380c1f9fcce2459c092b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 62
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: approvesrc
  source: '0x86ec3b9a7206d647d3ac380c1f9fcce2459c092b'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 120
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call by the holder
  for:
  - action
  - what
- id: supply
  call: '0x86ec3b9a7206d647d3ac380c1f9fcce2459c092b'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: valid
  call: '0x86ec3b9a7206d647d3ac380c1f9fcce2459c092b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000b1'
  - 1000
  - 4000000000
  - 27
  - '0x46d380742ad2a8ad978ae971cd8bb756aba710f75f99dcf0109f7a9ad1920e9e'
  - '0x3daa0e2552fb2a261a69d2f2e65123d153ceb60a7d7bac87686ff6dc940e50b1'
  says: a permit signed by the owner's own key is accepted
  is: 0x
  for:
  - what
- id: stubrej
  call: '0x86ec3b9a7206d647d3ac380c1f9fcce2459c092b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x00000000000000000000000000000000000000b1'
  - 1000
  - 4000000000
  - 27
  - '0x46d380742ad2a8ad978ae971cd8bb756aba710f75f99dcf0109f7a9ad1920e9e'
  - '0x3daa0e2552fb2a261a69d2f2e65123d153ceb60a7d7bac87686ff6dc940e50b1'
  says: a signature by another key is refused for an owner address whose code answers the ERC-1271 magic value
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  for:
  - justification
  - what
- id: plain
  call: '0x86ec3b9a7206d647d3ac380c1f9fcce2459c092b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x00000000000000000000000000000000000000b1'
  - 1000
  - 4000000000
  - 27
  - '0x46d380742ad2a8ad978ae971cd8bb756aba710f75f99dcf0109f7a9ad1920e9e'
  - '0x3daa0e2552fb2a261a69d2f2e65123d153ceb60a7d7bac87686ff6dc940e50b1'
  says: the same call with no code at that owner reverts the same way
  reverts_with: '0x4b800e46'
  for:
  - what
- id: approvestub
  call: '0x86ec3b9a7206d647d3ac380c1f9fcce2459c092b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b1'
  - 1000
  from: '0x00000000000000000000000000000000000000a1'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve from an account that holds that code succeeds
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
- who: r-0x86ec3b9a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and reverts unless signer == owner (ERC20Permit.sol:59-62); stubrej/plain revert identically, valid accepted, approvestub succeeds, supply 0."
  claims: "6361c0268a3350d9462195f2f15070a42a57a4c02564551d9ad00ba440029f9f"
related: []
---

## What happens

Reciprocal USD's permit accepts only an ECDSA signature that recovers to the owner; it never asks the owner's account. A holder whose account takes real code can no longer permit, but approve from that account still works. Permit runs today: a valid signature is accepted, and total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x86ec3b9a7206d647d3ac380c1f9fcce2459c092b#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

recover and compare read permit's recovery and its comparison with the owner. stubrej and plain give the same signature to an owner address with and without code that answers the ERC-1271 magic value; both revert the same way, so no ERC-1271 branch runs. valid shows a signature by the owner's own key passes. approvesrc and approvestub show approve needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: stubrej reverts although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

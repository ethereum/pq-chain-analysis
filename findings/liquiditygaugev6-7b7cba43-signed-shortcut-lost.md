---
id: liquiditygaugev6-7b7cba43-signed-shortcut-lost
format: 2
title: LiquidityGaugeV6 permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b7cba43df4295c468969b737523c2b09364fea4'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x7b7cba43df4295c468969b737523c2b09364fea4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: source
checks:
- id: code-here
  code: '0x7b7cba43df4295c468969b737523c2b09364fea4'
  is: contract
  bytes: 10735
  says: the address runs its own 10,735 bytes of gauge code
  for:
  - notes
- id: permit-fn
  selector: '0x7b7cba43df4295c468969b737523c2b09364fea4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0x7b7cba43df4295c468969b737523c2b09364fea4'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x7b7cba43df4295c468969b737523c2b09364fea4'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: writes
  source: '0x7b7cba43df4295c468969b737523c2b09364fea4'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: permit then writes the allowance it was signed for
  for:
  - notes
- id: approve-fn
  selector: '0x7b7cba43df4295c468969b737523c2b09364fea4'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: approve-body
  source: '0x7b7cba43df4295c468969b737523c2b09364fea4'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x7b7cba43df4295c468969b737523c2b09364fea4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x7b7cba43df4295c468969b737523c2b09364fea4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0x7b7cba43df4295c468969b737523c2b09364fea4'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge token's supply is zero at this block
  for:
  - what
- id: killed
  call: '0x7b7cba43df4295c468969b737523c2b09364fea4'
  fn: is_killed()(bool)
  is: true
  says: the gauge is killed at this block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b7cba43, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve LiquidityGaugeV6 (Vyper): permit (LiquidityGaugeV6.vy lines 534-579) hashes the EIP-2612 Permit
    struct with the owner nonce and the contract''s domain separator, asserts ecrecover of the digest equals the
    owner (line 573), then writes the allowance and increments the nonce (575-576); approve (514-530) writes msg.sender''s
    own allowance. PQ-19, INFORMATIONAL (the row was LOW): a holder whose account takes real code loses permit,
    approve keeps working, so nothing is locked. The gauge is killed with zero supply at the block and neither path
    reads the flag. The refuter agreed with no objection and executed a permit and an approve; it asked for the
    killed/zero-supply state to be stated, which the card now says.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the permit hashes the EIP-2612 Permit struct with the owner nonce, recovers with ECDSA and requires the signer to equal the owner, then writes the allowance; approve sets the caller's own allowance with no signature. The row is a migration notice: a holder whose account takes real code loses permit, approve still works, so nothing is locked and INFORMATIONAL fits. Value 0 and the supply state do not change the rating; the address is in use."
  claims: "570162fa55a2f06d814bf9ae1b07d655dabc02d8e76f75fba3deb6aa0cedf6dd"
related: []
---

## What happens

The gauge sets a spender allowance by signed permit or by approve. The permit recovers with ecrecover and requires the signer to equal the owner. A holder whose account takes real code loses permit; approve works. It is killed with nothing staked at this block; permit has no pause.

## Evidence

- [permit](https://etherscan.io/address/0x7b7cba43df4295c468969b737523c2b09364fea4#code) recovers the signature with ecrecover and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x7b7cba43df4295c468969b737523c2b09364fea4#code) sets the same allowance from msg.sender with no signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, line 534) hashes the EIP-2612 Permit struct with the owner nonce and the contract's domain separator, asserts ecrecover of the digest equals the owner (line 573), then writes the allowance and increments the nonce (lines 575-576). approve (line 514) writes msg.sender's own allowance with no signature. The source declares an ERC1271 interface but never calls it, and the code holds neither isValidSignature selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: Vyper's ecrecover is the precompile call, which gets the gas the frame has.
- Ruled out: A stored signer compared with the recovered address: the comparison is against the owner argument of the same call.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the source declares the interface at line 27 but no function calls it, and the bytecode holds neither selector.
- Ruled out: Another signed function: ecrecover appears only in permit in the source.
- Ruled out: A pause or kill switch on the signed path: is_killed is true at the block but neither permit nor approve reads it, so the signed path is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

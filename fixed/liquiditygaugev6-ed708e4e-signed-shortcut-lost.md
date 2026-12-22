---
id: liquiditygaugev6-ed708e4e-signed-shortcut-lost
format: 2
title: Curve FRAXUSDV gauge permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only when the signing account takes real code; approve sets the same allowance
  with no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed708e4ea54a525142db0a991c5b0112727541a0'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xed708e4ea54a525142db0a991c5b0112727541a0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xed708e4ea54a525142db0a991c5b0112727541a0'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose recovered signer equals the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: owner-nonzero
  source: '0xed708e4ea54a525142db0a991c5b0112727541a0'
  file: LiquidityGaugeV6.vy
  line: 558
  has: assert _owner != empty(address)
  says: permit requires the owner to be a non-zero address, so an empty recovery can never match it
  for:
  - what
- id: approve
  source: '0xed708e4ea54a525142db0a991c5b0112727541a0'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-eoa
  call: '0xed708e4ea54a525142db0a991c5b0112727541a0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xb5979f5bbd979ee47d144097c82ca3bde40d2477'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000000000000000000'
  - 1893456000
  - 27
  - '0xab108c666666dd57abae666bfb34c80cf2432d15ec3c9a7e8b6c2a700f6e8724'
  - '0x79cc9253dc17f9711ebc8e7c3855a250f5bf73948e108f7b6122da45acc19b83'
  is: true
  says: 'a signed permit from a fresh account without code succeeds at the block: the signed path is live'
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: under the change a recovery returns the address only for empty code or a 7702 delegation indicator, else
    empty output
  for:
  - action
  - justification
  - what
- id: ec-real
  call: '0x0000000000000000000000000000000000000001'
  data: '0x544aa52b346781bd147b2937cf58fe08e38db445819789031ab46088c1ee84bc000000000000000000000000000000000000000000000000000000000000001bab108c666666dd57abae666bfb34c80cf2432d15ec3c9a7e8b6c2a700f6e872479cc9253dc17f9711ebc8e7c3855a250f5bf73948e108f7b6122da45acc19b83'
  is: '0x000000000000000000000000b5979f5bbd979ee47d144097c82ca3bde40d2477'
  says: for the demo's permit digest the precompile returns the signing account's address
  for:
  - notes
- id: ec-zero
  call: '0x0000000000000000000000000000000000000001'
  data: '0x544aa52b346781bd147b2937cf58fe08e38db445819789031ab46088c1ee84bc000000000000000000000000000000000000000000000000000000000000001bab108c666666dd57abae666bfb34c80cf2432d15ec3c9a7e8b6c2a700f6e870479cc9253dc17f9711ebc8e7c3855a250f5bf73948e108f7b6122da45acc19b83'
  is: 0x
  says: with one bit of the signature's r changed, the precompile returns nothing, which permit's equality assert
    can never accept
  for:
  - what
- id: ec-wrong
  call: '0x0000000000000000000000000000000000000001'
  data: '0x544aa52b346781bd147b2937cf58fe08e38db445819789031ab46088c1ee84bc000000000000000000000000000000000000000000000000000000000000001bab108c666666dd57abae666bfb34c80cf2432d15ec3c9a7e8b6c2a700f6e872579cc9253dc17f9711ebc8e7c3855a250f5bf73948e108f7b6122da45acc19b83'
  is: '0x000000000000000000000000de80aaa3f760b84283203e39ce9d813ca87ef435'
  says: another one-bit neighbour of r that is a curve point recovers a different address rather than nothing
  for:
  - notes
- id: no-1271
  bytecode: '0xed708e4ea54a525142db0a991c5b0112727541a0'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xed708e4ea54a525142db0a991c5b0112727541a0'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
- id: team
  source: '0xed708e4ea54a525142db0a991c5b0112727541a0'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: supply
  call: '0xed708e4ea54a525142db0a991c5b0112727541a0'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - evidence-3
  - what
- id: killed
  call: '0xed708e4ea54a525142db0a991c5b0112727541a0'
  fn: is_killed()(bool)
  is: true
  says: the gauge is killed at the block
  for:
  - evidence-3
  - what
- id: killed-rate
  source: '0xed708e4ea54a525142db0a991c5b0112727541a0'
  file: LiquidityGaugeV6.vy
  lines:
  - 241
  - 243
  has: 'if gauge_is_killed: rate = 0'
  says: killing the gauge only zeroes its CRV emission rate
  for:
  - what
- id: symbol
  call: '0xed708e4ea54a525142db0a991c5b0112727541a0'
  fn: symbol()(string)
  is: FRAXUSDV-gauge
  says: the gauge's token is the FRAXUSDV gauge deposit
  for:
  - notes
- id: lpheld
  call: '0x63b546f3860a75f732efde9ff8eb1a6ba96b5c64'
  fn: balanceOf(address)(uint256)
  args:
  - '0xed708e4ea54a525142db0a991c5b0112727541a0'
  is: 0
  says: the gauge holds none of its LP token at the block
  for:
  - notes
- id: owner-code
  code: '0xb5979f5bbd979ee47d144097c82ca3bde40d2477'
  is: empty
  says: the demo signing account has no code at the block
  for:
  - notes
- id: setkilled
  source: '0xed708e4ea54a525142db0a991c5b0112727541a0'
  file: LiquidityGaugeV6.vy
  line: 758
  has: assert msg.sender == Factory(self.factory).admin()
  says: set_killed needs the gauge factory's admin, so the kill can be lifted
  for:
  - notes
- id: factory-admin
  call: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  fn: admin()(address)
  is: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
  says: the gauge factory's admin at the block, which can lift the kill
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ed708e4e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — permit''s sole signature path is the ecrecover==owner assert (line
    573) with neither ERC-1271 selector in the runtime code, approve sets the caller''s own allowance with no signature,
    and an EIP-7702 delegation keeps permit working under the change; the gauge is killed (the kill only zeroes
    the CRV rate, liftable by the factory admin) with zero supply and none of its LP token held, so nothing is locked:
    a migration notice. No objections from the refuter.'
- who: "reader-102"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block: permit's sole signature path is the ecrecover==owner assert (line 573), no ERC-1271 selector in 10,725 bytes of runtime code, approve needs no signature, a fresh codeless account's permit succeeds, one flipped r bit returns empty and a neighbouring flip recovers a wrong signer, and the gauge is killed with zero supply so nothing is locked. PQ-19 is a migration notice: INFORMATIONAL, approve remains."
  claims: "63a33ebbcd133f92668998a38cd7004e6971d6d5a86a60b6c5260b41ae6c557b"
related: []
---

## What happens

This Curve gauge lets a holder set a spender's allowance with an ECDSA permit signature or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. No gauge tokens exist at this block and the gauge is killed.

## Evidence

- [permit](https://etherscan.io/address/0xed708e4ea54a525142db0a991c5b0112727541a0#code) accepts only an ECDSA signer equal to the named owner; the code holds no ERC-1271 path.
- [approve](https://etherscan.io/address/0xed708e4ea54a525142db0a991c5b0112727541a0#code) sets the caller's own allowance with no signature.
- [The gauge](https://etherscan.io/address/0xed708e4ea54a525142db0a991c5b0112727541a0#readContract) is killed and no gauge tokens exist at the block.

## Reviewer notes

### Mechanism

permit (lines 534-579) checks the deadline, builds the EIP-2612 digest from the gauge's domain separator and the owner's next nonce, and asserts ecrecover(digest, _v, _r, _s) == _owner (line 573) after asserting the owner is not the zero address (line 558); it then sets allowance[_owner][_spender] (line 575). Under EIP-8151 the precompile returns empty output unless the recovered account's code is empty or a 7702 delegation indicator, so the assert fails for an owner whose account takes real code and permit stops for that owner; a delegation keeps recovering. approve (lines 514-530) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call. A signed permit from a fresh key whose account has no code succeeds at the block, and the same digest with one bit of r changed recovers nothing while another nearby bit recovers a different address. At block 26,438,999 totalSupply is 0, the gauge holds none of its LP token, is_killed is true (the killed state only zeroes the CRV rate, lines 241-243) and the study's 90-day read holds one call to the gauge.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the permit docstring (line 547) says it supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); the runtime code holds neither ERC-1271 selector and the interface at lines 27-28 is declared and never called.
- Ruled out: a failure with nobody migrating: the recovery is Vyper's ecrecover builtin (line 573), which forwards gas rather than a fixed amount, the scan of this code records no fixed gas constant, and the study's replay record lists no transaction for this address; a plain account's signed permit succeeds at the block.
- Ruled out: an unused or retired copy: the gauge is initialized (its name, symbol and LP token are set at the block), one call reached it in the study's 90-day window, and the tool read it as no proxy and not upgradeable.
- Ruled out: a rechecked signature (a rated issue beside this notice): permit checks the signature in the same call that sets the allowance, and no other party holds it first.
- Ruled out: a path closed by the kill: permit and approve do not read is_killed, and set_killed needs the gauge factory's admin (line 758), which is set at the block, so the kill can be lifted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

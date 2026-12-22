---
id: pendleaurawethstafiethsy-35be8614-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers an ECDSA signature and compares it with the owner; the direct approve is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35be86140eec53da42c265ae764e547df13891c3'
  name: PendleAuraWethStafiEthSY
  code: verified
  code_url: https://etherscan.io/address/0x35be86140eec53da42c265ae764e547df13891c3#code
  copies: 2
  family: 825f376c82cf3da703d2d34db6e7d617
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x35be86140eec53da42c265ae764e547df13891c3'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/BalancerStable/PendleAuraWethStafiEthSY.sol
  says: the contract's declaration line
  line: 8
  has: contract PendleAuraWethStafiEthSY is PendleAuraBalancerStableLPSYV2 {
  for:
  - name
- id: hdr
  source: '0x35be86140eec53da42c265ae764e547df13891c3'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  says: the permit function's header line
  line: 36
  has: function permit(
  for:
  - what
- id: body
  source: '0x35be86140eec53da42c265ae764e547df13891c3'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  says: the whole permit function recovers the signature with ECDSA and then approves
  lines:
  - 36
  - 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x35be86140eec53da42c265ae764e547df13891c3'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  says: permit requires the recovered address to equal the owner argument
  line: 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0x35be86140eec53da42c265ae764e547df13891c3'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  says: permit approves the spender for the owner
  line: 56
  has: _approve(owner, spender, value);
  for:
  - what
- id: dl
  source: '0x35be86140eec53da42c265ae764e547df13891c3'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  says: permit's deadline guard
  line: 45
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  for:
  - notes
- id: twin-hdr
  source: '0x35be86140eec53da42c265ae764e547df13891c3'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  says: the direct approve function's header line
  line: 135
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) {
  for:
  - notes
- id: twin-act
  source: '0x35be86140eec53da42c265ae764e547df13891c3'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  says: the direct approve approves for the caller
  lines:
  - 135
  - 139
  has: _approve(owner, spender, amount);
  for:
  - justification
- id: no1271
  says: the runtime code has no isValidSignature(bytes32,bytes) selector
  selector: '0x35be86140eec53da42c265ae764e547df13891c3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  for:
  - notes
- id: supply
  call: '0x35be86140eec53da42c265ae764e547df13891c3'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: name-call
  call: '0x35be86140eec53da42c265ae764e547df13891c3'
  fn: name()(string)
  is: SY Stafi rETH-WETH_BalancerLP Aura
  says: name() reads this string
  for:
  - notes
- id: valid
  call: '0x35be86140eec53da42c265ae764e547df13891c3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x626a9936E67c5911aA1618c94a4C196661BDC7BD'
  - '0x00000000000000000000000000000000000000b1'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x0efe1e24073576e20c2a7ce3739efb27703d3aa9b53a357a0bf97efba76be5d0'
  - '0x20c15d6a337c57705dd470e45b94117710de9e0fd7d503f7d26b490e800cc311'
  says: a permit signed by the owner's own key (an address with no code) does not revert
  is: []
  for:
  - notes
- id: stub-bad
  call: '0x35be86140eec53da42c265ae764e547df13891c3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000c0de'
  - '0x00000000000000000000000000000000000000b1'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xb34712cea4bf93c77b822f38244b0ad5bba316d545dd16f79b25e416ddf66dd4'
  - '0x7630280dc3d74d76caba7d5634fc3321db6ee3adc0e89e499ac5023015355147'
  says: with ERC-1271-answering code at the owner address, a signature from another key reverts
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  for:
  - what
- id: ctl-bad
  call: '0x35be86140eec53da42c265ae764e547df13891c3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000c0de'
  - '0x00000000000000000000000000000000000000b1'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xb34712cea4bf93c77b822f38244b0ad5bba316d545dd16f79b25e416ddf66dd4'
  - '0x7630280dc3d74d76caba7d5634fc3321db6ee3adc0e89e499ac5023015355147'
  says: the same call without that code reverts the same way
  reverts_with: 'ERC20Permit: invalid signature'
  for:
  - what
- id: direct
  call: '0x35be86140eec53da42c265ae764e547df13891c3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b1'
  - '1'
  from: '0x000000000000000000000000000000000000c0de'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: a direct approve called from an address holding code returns true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x35be8614, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers an ECDSA signature and compares it with the owner; the direct
    approve is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: body/cmp/act show permit recovers+checks+approves, twin-hdr/twin-act show direct approve, stub-bad vs ctl-bad rule out ERC-1271, valid shows the signed path is live."
  claims: "740d3125f275981a0fd2bf30cb059f91db7b2f141724bb2d4d5af4e025d2b293"
related: []
---

## What happens

permit recovers the signature with ECDSA and requires the recovered address to equal the owner, then approves. With code answering ERC-1271 at the owner, a signature from another key still reverts. A direct approve from an address holding code returns true. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x35be86140eec53da42c265ae764e547df13891c3#code) recovers with ECDSA and requires the owner to match.

## Reviewer notes

### Mechanism

body: permit recovers with ECDSA; cmp: the recovered address must equal owner; act: then _approve. no1271 and stub-bad against ctl-bad: the bytecode has no 1626ba7e and code at the owner answering the magic value changes nothing. twin-hdr, twin-act: approve approves for the caller; direct: it returns true from an address holding code. valid: a signature of the owner's own key passes.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 branch: no1271 and stub-bad against ctl-bad show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

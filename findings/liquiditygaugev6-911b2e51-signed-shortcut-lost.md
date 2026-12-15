---
id: liquiditygaugev6-911b2e51-signed-shortcut-lost
format: 2
title: Curve cvcrvUSD gauge permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x911b2e51dfd752545bd74e990d01d9920e33f508#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to set allowances with approve from their own account; permit stops once the account takes
  real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: permit sets the owner's allowance after the signature check
  for:
  - notes
- id: deadline
  source: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit requires the deadline not to have passed
  for:
  - notes
- id: approve-src
  source: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - what
  - whose
- id: team
  source: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
  - what
- id: doc
  source: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  file: LiquidityGaugeV6.vy
  line: 547
  has: Supports smart contract wallets which implement ERC1271
  says: the permit docstring claims ERC-1271 support
  for:
  - notes
- id: iface
  source: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  file: LiquidityGaugeV6.vy
  lines:
  - 27
  - 28
  has: interface ERC1271
  says: the source declares an ERC-1271 interface
  for:
  - notes
- id: supply
  call: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at this block
  for:
  - evidence-2
  - what
- id: lp
  call: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  fn: symbol()(string)
  is: cvcrvUSD-gauge
  says: the gauge token's symbol names the cvcrvUSD vault
  for:
  - evidence-2
  - what
- id: lptoken
  call: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  fn: lp_token()(address)
  is: '0xd56398470586c91aa3b47f46a77cfcdd5b9dcaf9'
  says: the gauge stakes the cvcrvUSD vault token
  for:
  - what
- id: lpheld
  call: '0xd56398470586c91aa3b47f46a77cfcdd5b9dcaf9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  is: 0
  says: the gauge holds none of its lp token
  for:
  - evidence-2
- id: killed
  call: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed
  for:
  - what
- id: rewards
  call: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  fn: reward_count()(uint256)
  is: 0
  says: no reward tokens are configured
  for:
  - notes
- id: factory
  call: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  fn: factory()(address)
  is: '0x34024ba3b6edaf5cdd1c24fefe1df5d03041f38c'
  says: the gauge's factory is the OneWayLendingFactory
  for:
  - notes
- id: gauge
  call: '0x34024ba3b6edaf5cdd1c24fefe1df5d03041f38c'
  fn: gauge_for_vault(address)(address)
  args:
  - '0xd56398470586c91aa3b47f46a77cfcdd5b9dcaf9'
  is: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  says: the factory registers this address as the gauge for the cvcrvUSD vault
  for:
  - notes
- id: gaugeimpl
  call: '0x34024ba3b6edaf5cdd1c24fefe1df5d03041f38c'
  fn: gauge_impl()(address)
  is: '0x62191ef48bf8fd7a0e10ecb066b0350e6a9c18a9'
  says: the shared gauge implementation is a different address
  for:
  - notes
- id: impl-slot
  storage: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: gas
  bytecode: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  has: 602061024060806101c060015afa
  says: the only call to the precompile forwards GAS, not a fixed amount
  for:
  - notes
- id: no-1271
  bytecode: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - evidence-1
- id: permit-fn
  selector: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - notes
- id: valid
  call: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x0d5be2e49a0c5d399510ece4105224d185c817f26f94085fd1683053703a5c37'
  - '0x059229af2d08bc07b25b1201543009f3e5932307dcfc8d2663b3b78c4619c115'
  is: true
  says: a valid permit signature from a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  says: a junk signature is refused when the owner has no code
  for:
  - notes
- id: stub
  call: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x911b2e51dfd752545bd74e990d01d9920e33f508'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: true
  says: approve from the holder itself is accepted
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
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-911b2e51, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the signed path is not dormant; permit succeeds at the block with a valid signature,
    is_killed is false and deposit is open (only a non-zero recipient is asserted, and a deposit call succeeds),
    so the card should say totalSupply is 0 and the gauge is live but empty (not killed, deposits open), not that
    the path is dormant. (the card was edited after this answer)'
- who: reader-121, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This cvcrvUSD LiquidityGaugeV6 has an ECDSA-only permit (ecrecover == _owner, no ERC-1271 call,
    an ERC-1271 stub still reverts) beside a direct approve, so a holder whose account takes real code loses only
    the signed path: migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The refuter objected
    that the card called the path dormant: it corrected the draft to say what the block shows, that totalSupply
    is 0, the gauge is not killed (is_killed false) and deposits are open, so the permit path is live but empty;
    I made that correction, review.submit accepted it, and the objection is resolved. Ruled out: not an unused implementation
    (the factory''s gauge_for_vault(cvcrvUSD) returns this address and gauge_impl is a different address), no ERC-1271
    path, no fixed gas. The fix is a notice: use approve directly once the account takes real code.'
- who: "reader-121"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner with no ERC-1271 call (LiquidityGaugeV6.vy 573), approve sets the caller's allowance, totalSupply is 0 and is_killed is false so the path is live but empty."
  claims: "631eacfe0e30945d2f6169f3a81e7a5e053eb1344c243c6cfa8bceecf4ad030c"
related: []
---

## What happens

This Curve gauge for cvcrvUSD lets a holder set an allowance with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation too. No gauge tokens exist at the block; the gauge is not killed and deposits are open.

## Evidence

- [permit](https://etherscan.io/address/0x911b2e51dfd752545bd74e990d01d9920e33f508#code) requires the ECDSA signer to equal the owner and has no ERC-1271 path; approve sets the caller's allowance.
- [The gauge](https://etherscan.io/address/0x911b2e51dfd752545bd74e990d01d9920e33f508#readContract) has no tokens in circulation at this block: totalSupply is 0 and it holds none of its cvcrvUSD token.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-580) builds the EIP-2612 digest from the domain separator and the owner, spender, value, nonce and deadline, asserts ecrecover(digest, v, r, s) == _owner (line 573) and then sets allowance[_owner][_spender] (line 575). The runtime code has one call to the precompile at 0x01, and it forwards GAS, so no fixed gas amount is set. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the assert fails; an EIP-7702 delegation still recovers. approve (lines 514-531) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call. The ERC1271 interface is declared (line 28) and the permit docstring says it supports ERC-1271 wallets (line 547), but the code never calls isValidSignature. At block 26,438,999 totalSupply is 0, the gauge holds 0 of its lp_token cvcrvUSD, reward_count is 0 and the gauge is not killed; the OneWayLendingFactory registers this address as the gauge for the cvcrvUSD vault, and its shared gauge implementation is another address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the docstring (line 547) says permit supports ERC-1271 wallets and the interface is declared (lines 27-28), but permit only compares ecrecover with _owner (line 573); both ERC-1271 selectors are absent from the runtime code and a stub owner answering the magic value still makes a junk permit revert.
- Ruled out: a fixed gas amount: the runtime code has one call to the precompile at 0x01, and it forwards GAS; the dossier has no failing replay.
- Ruled out: an unused implementation: the factory's gauge_for_vault(cvcrvUSD) returns this address, its gauge_impl is another address, and name, symbol, lp_token and factory are set at the block; the study's runs table has no proxy, delegate or EIP-7702 account running this code.
- Ruled out: a second signed path: permit (line 534) is the only ecrecover in the source and the runtime code has one call to 0x01; deposit, withdraw, checkpoint and reward functions take no signature.
- Ruled out: a failure with nobody migrating: no fixed-gas call and no replay in the dossier; only a signature whose signer moves to real code stops working.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

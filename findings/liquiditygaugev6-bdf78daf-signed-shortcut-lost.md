---
id: liquiditygaugev6-bdf78daf-signed-shortcut-lost
format: 2
title: Curve sfrxUSDe gauge permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only for a holder whose account takes real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xbdf78dafebee68c3610eece18295452ad356e6c7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature whose recovered signer equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  file: LiquidityGaugeV6.vy
  lines:
  - 27
  - 28
  has: 'def isValidSignature(_hash: bytes32, _signature: Bytes[65]) -> bytes32: view'
  says: the ERC-1271 interface is declared in the verified file, which never calls it
  for:
  - notes
- id: deposit
  source: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: deposit credits gauge tokens to the depositing user
  for:
  - whose
- id: symbol
  call: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  fn: symbol()(string)
  is: sfrxUSDe-gauge
  says: the gauge's token is the sfrxUSDe gauge deposit
  for:
  - what
- id: supply
  call: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lpheld
  call: '0x86fecb2f93c537397f9dfd894bcf6a95fa87a25e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - what
- id: rewards
  call: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  fn: reward_count()(uint256)
  is: 0
  says: no reward token was ever added to this gauge
  for:
  - notes
- id: killed
  call: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - notes
- id: version
  call: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  fn: version()(string)
  is: v6.1.0
  says: the deployed code reports the version constant in the verified source
  for:
  - notes
- id: eip1967
  storage: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the implementation storage slot is 0: the gauge is not a proxy'
  for:
  - upgradeable
- id: permit-live
  call: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0D38eCAE8553D2776e1aCb8D0748CEF5fcb44592'
  - '0x00000000000000000000000000000000000dEaD0'
  - 1000
  - 4102444800
  - 27
  - '0xa160ffe73e5ac14cf0e8e419d887e5767b8116f9313a67b504c2140fc06c383d'
  - '0x4aa70bbcd3a31a0856ab8595a9b2b04c1af8f39ad90fd64d0b38fdc43a58c777'
  is: true
  says: a permit with a valid owner signature succeeds at the block
  for:
  - what
- id: permit-reverts
  call: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000dEaD1'
  - '0x00000000000000000000000000000000000dEaD0'
  - 1000
  - 4102444800
  - 27
  - '0xa160ffe73e5ac14cf0e8e419d887e5767b8116f9313a67b504c2140fc06c383d'
  - '0x4aa70bbcd3a31a0856ab8595a9b2b04c1af8f39ad90fd64d0b38fdc43a58c777'
  reverts: true
  says: a permit whose signature recovers an address other than the named owner reverts
  for:
  - what
- id: approve-live
  call: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000dEaD0'
  - 1000
  from: '0x0D38eCAE8553D2776e1aCb8D0748CEF5fcb44592'
  is: true
  says: approve succeeds from the holder's own account, with no signature
  for:
  - notes
- id: eip7702
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns empty output when the recovered account holds real code, and the address when it holds
    an EIP-7702 delegation indicator
  for:
  - justification
  - what
- id: gasfwd
  bytecode: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  has: '0x61024060806101c060015afa'
  says: 'the recovery gives the precompile all remaining gas: GAS immediately precedes the staticcall to address
    1, with no constant amount'
  for:
  - notes
- id: team
  source: '0xbdf78dafebee68c3610eece18295452ad356e6c7'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as the contract's author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bdf78daf, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve LiquidityGaugeV6: permit requires ecrecover(digest) to equal the owner named in the call with
    no ERC-1271 path (the docstring claims smart-wallet support but the interface is declared and never called),
    approve stands beside it, and the recovery forwards all remaining gas so no fixed-gas failure hides beside the
    notice; the gauge holds nothing at block 26438999 (supply 0, LP balance 0, reward_count 0). INFORMATIONAL PQ-19
    migration notice (fix: use approve directly or keep an EIP-7702 delegation); whose=users follows the family''s
    deposit-line precedent with value.usd 0. No corrections: the refuter re-ran 8 checks including the direct-approve
    path and the EIP-8151 record ref, and agreed.'
- who: "reader-102"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit asserts ecrecover == the owner named in the call with no ERC-1271 call in the verified file, the recovery forwards all remaining gas (no fixed amount), approve stands beside it, and the gauge is empty (supply 0, 0 LP held, not killed) with the signed path live and a junk signature reverting at the check. INFORMATIONAL is the category rule's rating for a notice that breaks only when a holder migrates its own account to code."
  claims: "368bfb326e28c93f9f13630bf2a871a89befb992cf0886063eccb709742247bc"
related: []
---

## What happens

A holder of this Curve sfrxUSDe gauge sets a spender's allowance by a permit signature or by a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. The gauge is empty at the block: its supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0xbdf78dafebee68c3610eece18295452ad356e6c7#code) accepts only a signature whose recovered signer is the owner; approve sets the caller's allowance directly.

## Reviewer notes

### Mechanism

permit (lines 534-580) builds the EIP-2612 digest from the stored nonce and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and increments the nonce. The change makes the precompile return empty output when the account it recovers holds real code, so the assert fails and the call reverts for an owner whose account takes real code; an EIP-7702 delegation still recovers. approve (lines 514-531) sets allowance[msg.sender][_spender] (line 527) from the caller's own account, with no signature. The ERC1271 interface is declared (lines 27-28) but no line of the verified file calls it. The recovery gives the precompile all remaining gas (GAS immediately before the staticcall to address 1), so no fixed amount breaks for callers who do not migrate. At block 26,438,999: symbol sfrxUSDe-gauge, totalSupply 0, the gauge holds 0 of its LP token, reward_count 0 and is_killed false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the docstring (line 547) claims ERC-1271 support, but the code goes from the digest straight to the ecrecover assert (lines 558-573); the interface is declared (lines 27-28) and no line of the verified file calls it.
- Ruled out: a stored key: none — permit compares the recovered address with the _owner argument of the call, not with stored state; the owner's nonce is the only related state.
- Ruled out: a fixed gas amount for the recovery: the call site pushes address 1, then GAS, then the staticcall (one bytecode check), so no constant below the new price can make every permit fail; no replay of this code family is in the dossier.
- Ruled out: a closed or re-openable state: the gauge is not killed at the block, permit has no kill guard, and no function or key can disable it; the only admin call (set_killed, the factory's admin) changes emissions only.
- Ruled out: an unused implementation: this address is the deployed gauge itself — no proxy points here (the proxy storage slot reads 0) and its constructor state (name, symbol, lp_token) reads at the block.
- Ruled out: a signature another party holds and the contract rechecks later: permit verifies the signature and sets the allowance in the same call, so this is a notice, not a rated finding.
- Ruled out: code the finding depends on living elsewhere: the gauge deploys nothing, and its external calls (CRV, the gauge controller, the minter, the boost proxy, its LP token) check no signature.
- Ruled out: a sender-gas sibling: the dossier lists no replay of any transaction calling this gauge, so no failure at a sender's gas limit is claimed here.
- Ruled out: other copies: none — the dossier records one address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

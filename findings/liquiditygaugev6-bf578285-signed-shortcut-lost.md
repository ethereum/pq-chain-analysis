---
id: liquiditygaugev6-bf578285-signed-shortcut-lost
format: 2
title: Curve crvUSDHEMI gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; the direct approve still works
  for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf57828521cd16fc3a95adddaa14edaeb6168e46'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xbf57828521cd16fc3a95adddaa14edaeb6168e46#code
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
- id: ecrec
  source: '0xbf57828521cd16fc3a95adddaa14edaeb6168e46'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose ECDSA signer equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0xbf57828521cd16fc3a95adddaa14edaeb6168e46'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xbb6a713b639e2906fa9674fe11be6e522bc27f85dc00db747a265d0ecea95951'
  - '0x0cae788282dee7df6224687c06f65c28ebfe805a374f9ea9b227fd0da79b2fc7'
  is: true
  says: a properly signed permit by a throwaway key is accepted
  for:
  - evidence-2
  - what
- id: nostub
  call: '0xbf57828521cd16fc3a95adddaa14edaeb6168e46'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  says: the same junk signature reverts with no code at the owner
  for:
  - evidence-2
- id: stub
  call: '0xbf57828521cd16fc3a95adddaa14edaeb6168e46'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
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
  says: a junk signature reverts even when the owner's account answers the ERC-1271 magic value
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: approvecall
  call: '0xbf57828521cd16fc3a95adddaa14edaeb6168e46'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve from the holder itself is accepted
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xbf57828521cd16fc3a95adddaa14edaeb6168e46'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: killed
  call: '0xbf57828521cd16fc3a95adddaa14edaeb6168e46'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed
  for:
  - notes
- id: sym
  call: '0xbf57828521cd16fc3a95adddaa14edaeb6168e46'
  fn: symbol()(string)
  is: crvUSDHEMI-gauge
  says: the gauge's token is the crvUSD/HEMI gauge deposit
  for:
  - what
- id: lptoken
  call: '0xbf57828521cd16fc3a95adddaa14edaeb6168e46'
  fn: lp_token()(address)
  is: '0x3bfa4585794cc6000d6cf05b737b32d0e8125790'
  says: the gauge's LP token is the crvUSD/HEMI pool token
  for:
  - notes
- id: lpheld
  call: '0x3bfa4585794cc6000d6cf05b737b32d0e8125790'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbf57828521cd16fc3a95adddaa14edaeb6168e46'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - notes
- id: team
  source: '0xbf57828521cd16fc3a95adddaa14edaeb6168e46'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: noslot
  storage: '0xbf57828521cd16fc3a95adddaa14edaeb6168e46'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address is not a proxy'
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf578285, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve crvUSD/HEMI LiquidityGaugeV6: permit accepts only an ECDSA recovery equal to the owner named
    in the call (line 573) with no ERC-1271 branch (stub/nostub checks prove none even with an owner answering the
    magic value; the docstring at line 547 wrongly claims smart-wallet support), approve still works, and the gauge
    is empty at block 26438999 (totalSupply 0, 0 LP held, not killed). INFORMATIONAL PQ-19 migration notice (fix:
    use approve directly or keep an EIP-7702 delegation). Corrections: the author stated upgradeable: no from the
    empty EIP-1967 slot and project: curve from @author Curve.Fi (line 6), both facts the scaffold tool had not
    read; the refuter re-read both and agreed on every part.'
- who: "reader-102"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit asserts ecrecover == the owner named in the call (line 573) with no ERC-1271 branch, proven behaviorally by the stub/nostub checks (a junk signature reverts even with an owner contract answering the magic value), approve stands beside it, and the gauge is empty and not killed. INFORMATIONAL is the category rule's rating for a notice that breaks only when a holder migrates its own account to code."
  claims: "183d8a9d49e9f41619a6f8a901a6708445cd7e45e77f3965dcf2b760accca79b"
related: []
---

## What happens

This Curve crvUSD/HEMI gauge takes an approval either as an ECDSA permit signature or as a direct approve call. A holder whose account takes real code loses the signed path; approve still works, and an EIP-7702 delegation keeps working. Nobody holds the gauge's tokens at this block.

## Evidence

- [permit](https://etherscan.io/address/0xbf57828521cd16fc3a95adddaa14edaeb6168e46#code) requires the ECDSA signer to equal the owner and has no ERC-1271 path.
- A properly signed permit is accepted; a junk signature reverts even when the owner's account answers the ERC-1271 magic value ([code](https://etherscan.io/address/0xbf57828521cd16fc3a95adddaa14edaeb6168e46#code)).

## Reviewer notes

### Mechanism

permit (lines 534-580) builds the EIP-2612 digest from the cached domain separator and the owner's nonce, requires block.timestamp <= deadline (line 559), then asserts ecrecover(digest, _v, _r, _s) == _owner (line 573) and sets allowance[_owner][_spender] (line 575). There is no ERC-1271 branch: the ERC1271 interface (lines 27-28) is declared and never called, and the docstring at line 547 claims smart-wallet support the code does not have. Under EIP-8151 ecrecover returns nothing for an owner whose account holds real code, so the assert fails for that owner; an EIP-7702 delegation still recovers. approve (lines 514-531) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call. Deposits credit gauge tokens to the depositor (line 425) and pull the pool's LP token into the gauge (line 430). At block 26,438,999 the gauge is empty: totalSupply is 0, it holds none of its LP token, and is_killed is false (set_killed is the factory admin's, line 752); reward_count is 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: the interface is declared and never called, and a junk-signed permit still reverts when the owner's account is given code that returns the ERC-1271 magic value (stub).
- Ruled out: A fixed gas amount on the recovery: the recovery is Vyper's ecrecover builtin at line 573, which passes no gas constant, and the dossier lists no replay of this contract.
- Ruled out: A proxy or upgrade path: the EIP-1967 implementation slot is empty (noslot) and the verified Vyper source is the code at the address.
- Ruled out: A second signed path: the only function that checks a signature is permit; approve, increaseAllowance, decreaseAllowance, transfer and transferFrom read allowance or msg.sender with no recovery (read of the full verified source).
- Ruled out: Not in use: the row's address holds the gauge's own state (its token symbol and lp_token read at the block, sym and lptoken), so the code here is the deployed gauge, not an unused template; the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

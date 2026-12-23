---
id: veth-d6108a9d-signed-shortcut-lost
format: 2
title: veETH-DAI Earn Pool permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; the direct approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  name: VETH
  code: verified
  code_url: https://etherscan.io/address/0xd6108a9da51211a039e0547fe981803bd948d91f#code
  copies: 2
  family: 636ef492c40f8576172f63b6a4f621ea
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If this dormant pool is ever set up, tell holders to approve by direct call once their accounts take real
  code.
evidence_level: source
checks:
- id: name
  call: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  fn: name()(string)
  is: veETH-DAI Earn Pool
  says: this deployment's token name is veETH-DAI Earn Pool, set by the constructor
  for:
  - what
- id: supply
  call: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the share supply is zero: nobody holds this pool token at the pinned block'
  for:
  - evidence-3
  - what
- id: accountant
  call: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  fn: poolAccountant()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pool accountant is unset; the one-time setup that writes it never ran at this address
  for:
  - evidence-3
  - what
- id: keepers
  call: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  fn: keepers()(address[])
  is: []
  says: the keeper list is empty; the one-time setup that would have added the caller never ran
  for:
  - notes
- id: priceshare
  call: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  fn: pricePerShare()(uint256)
  reverts_with: '0x4e487b71'
  says: 'even the share price view reverts with a division by zero: the price factor the setup writes was never
    written'
  for:
  - notes
- id: init-src
  source: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  file: contracts/pool/PoolShareToken.sol
  lines:
  - 46
  - 51
  has: decimalConversionFactor = 10**(18 - _decimals);
  says: only the one-time pool setup writes the price factor (and the permit domain) that the price view divides
    by
  for:
  - notes
- id: mintage
  call: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  fn: calculateMintage(uint256)(uint256)
  args:
  - 1000000000000000
  reverts: true
  says: 'the deposit price read reverts: it calls the unset accountant'
  for:
  - notes
- id: mintage-src
  source: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  file: contracts/pool/PoolShareToken.sol
  lines:
  - 154
  - 158
  has: IPoolAccountant(poolAccountant).externalDepositFee()
  says: the deposit price read calls the accountant address, which is zero here, so it reverts
  for:
  - notes
- id: mintage-path
  source: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  file: contracts/pool/VETH.sol
  lines:
  - 67
  - 73
  has: uint256 _shares = calculateMintage(msg.value);
  says: a deposit computes shares with that reverting read before minting anything
  for:
  - notes
- id: setup-src
  source: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  file: contracts/pool/VPoolBase.sol
  lines:
  - 30
  - 35
  has: poolAccountant = _poolAccountant;
  says: only the one-time setup writes the accountant and the keeper and maintainer state
  for:
  - evidence-3
- id: setup-entry
  source: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  file: contracts/pool/VPool.sol
  lines:
  - 17
  - 24
  has: public initializer
  says: the pool's one-time setup has not run at the block
  for:
  - action
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd6108a9da51211a039e0547fe981803bd948d91f'
  is: 0
  says: the address holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6108a9da51211a039e0547fe981803bd948d91f'
  is: 0
  says: the address holds no WETH, the pool's collateral token
  for:
  - what
- id: poolname
  call: '0x23140f76bcb844bc6256401dc01fb4816794db99'
  fn: name()(string)
  is: veETH-DAI Earn Pool
  says: the same-named pool token is served at this proxy
  for:
  - notes
- id: poolimpl
  storage: '0x23140f76bcb844bc6256401dc01fb4816794db99'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000804f330f9f55623a50befdf4a18812a532c82ea3'
  says: that proxy's implementation slot names a different deployment of the pool software, not this address
  for:
  - notes
- id: permit-owner
  source: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  file: contracts/pool/PoolERC20Permit.sol
  lines:
  - 55
  - 56
  has: require(signer == owner
  says: permit recovers the signer with ECDSA (line 55) and requires it to equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  file: contracts/pool/PoolERC20.sol
  lines:
  - 92
  - 95
  has: _approve(_msgSender(), spender, amount)
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0xd6108a9da51211a039e0547fe981803bd948d91f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches permit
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
- who: r-d6108a9d-3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-139, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: veETH-DAI Earn Pool (VETH, a Vesper-style V4.0.0 pool deployment), never set up and dormant: accountant
    unset, keepers empty, pricePerShare panics on the unwritten factor, supply 0, deposits revert, no ETH or WETH
    held. Kept as PQ-19 INFORMATIONAL migration notice: the share token carries permit (PoolERC20Permit.sol 55-56,
    ECDSA.recover vs the named owner, no ERC-1271) beside a direct approve (PoolERC20.sol 92-95), so a holder whose
    account takes real code loses permit while approve keeps working — impact liveness, value.usd 0. The card states
    the dormancy on neutral facts only (never set up, dormant), per the lane owner''s wording rule; the card''s
    Reviewer notes hold the mechanism. Corrections I made as reader: the author proposed not-affected (unused deployment)
    and the first refuter agreed, but the row''s own record kept it a notice, so I rewrote the draft to the notice
    shape and re-submitted (review.submit --correct ACCEPTED); the second correction (lane owner, 2026-12-17) removed
    the open-setup wording from the reader-visible text and this note. Two further refuters ran after the first
    correction and agreed unchanged (strict bar met), and verify_card (another model, from --prepare) accepted the
    corrected text. One open question stays on the card: the row''s table held a second address running this code
    that no registry record names — lane copy hunt.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with plain ECDSA and requires the signer to equal the named owner (PoolERC20Permit.sol 55-56), no ERC-1271 selector in the bytecode, direct approve stands, and the dormancy rests on state reads: accountant unset, no share, no ETH or WETH"
  claims: "e8d553dfea8065b320a6cdae84868b479a5333ccd6de902c59f19cbc2182439a"
related: []
---

## What happens

This unused pool deployment's share token carries a signed permit beside a direct approve. It was never set up and is dormant: its accountant is unset, no share exists, and it holds nothing. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd6108a9da51211a039e0547fe981803bd948d91f#code) recovers the signer with ECDSA and requires it to equal the owner named in the call; the code holds no ERC-1271 path.
- [approve](https://etherscan.io/address/0xd6108a9da51211a039e0547fe981803bd948d91f#code) sets the caller's allowance with no signature, so the same act stays open by a direct call.
- [setup](https://etherscan.io/address/0xd6108a9da51211a039e0547fe981803bd948d91f#code) is the pool's one-time start and it never ran here: the accountant is unset and no share exists.

## Reviewer notes

### Mechanism

The share token (VPool, a Vesper-style pool) inherits PoolERC20Permit: permit (PoolERC20Permit.sol lines 40-58) checks the deadline, rebuilds the EIP-712 digest from _domainSeparatorV4 and the holder's nonce, recovers with ECDSA.recover (line 55) and requires the signer to equal the owner named in the call (line 56), then sets that allowance (line 58). recover reaches OZ's ECDSA.tryRecover, whose single ecrecover precompile call forwards all remaining gas, so under EIP-8151 it answers nothing when the recovered account holds real code and the holder cannot pass line 56; an EIP-7702 delegation still recovers. approve (PoolERC20.sol lines 92-95) sets the caller's own allowance with no signature. The pool was never started here: the accountant is unset (a deposit's price read reverts before any mint), the keeper list is empty, the price factor the setup writes was never written (the price view panics), and the share supply is zero. initialize, the one-time setup, is a public entry point that writes the accountant, adds the caller as keeper and maintainer, and writes the price factor and permit domain; it has not run, so the pool can still be started here and the holder this notice speaks of can arise. The live pool token of the same name is served by the proxy 0x23140f76bcb844bc6256401dc01fb4816794db99, whose implementation slot names a different deployment of this software (0x804f330f9f55623a50befdf4a18812a532c82ea3), which carries its own filed PQ-19 row.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for holders whose accounts hold code: neither isValidSignature selector is in the runtime code, and permit compares the recovered signer only with the owner named in the call (line 56).
- Ruled out: A fixed gas amount on the precompile call: permit recovers through OZ's ECDSA.recover, whose ecrecover call forwards all remaining gas.
- Ruled out: A claim that reaches holders today: none exist at the block (supply 0, accountant unset, deposits revert), so the card is a notice stating the dormancy, per the BasedToken precedent for a never-started token whose initialize is open.
- Ruled out: A replaceable logic: the deployment is standalone, not a proxy; the live pool token is served by another proxy pointing at different code.

### Questions

- The row's table held a second address running this code; no registry record names it and the study's copy table does not cover this code. If that address is found and is in use, it needs its own row; this card covers only this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

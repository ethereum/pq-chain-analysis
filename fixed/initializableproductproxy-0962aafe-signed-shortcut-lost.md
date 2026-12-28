---
id: initializableproductproxy-0962aafe-signed-shortcut-lost
format: 2
title: LaunchSwap LTD/WETH LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-12-28
block: 26728200
contract:
  address: "0x0962aafe1546a1e7310cce9784085ee245bef439"
  name: InitializableProductProxy
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0962aafe1546a1e7310cce9784085ee245bef439#code
  proxy_of: "0x4e6846d0916a2a404300dbfa432fdd77eab74cd0"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7b35eefb02461139fbdf5b9ca2e4d0a82400d962"
value:
  usd: 19
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell liquidity providers that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: "0x4e6846d0916a2a404300dbfa432fdd77eab74cd0"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pair logic has permit
  for: [what]
- id: approve-fn
  selector: "0x4e6846d0916a2a404300dbfa432fdd77eab74cd0"
  fn: approve(address,uint256)
  says: the pair logic has a direct approve
  for: [evidence-2, justification, what]
- id: no-1271
  bytecode: "0x4e6846d0916a2a404300dbfa432fdd77eab74cd0"
  has: 1626ba7e
  absent: true
  says: the logic holds no ERC-1271 isValidSignature selector
  for: [evidence-1, what]
- id: no-1271-legacy
  bytecode: "0x4e6846d0916a2a404300dbfa432fdd77eab74cd0"
  has: 20c13b0b
  absent: true
  says: the logic holds no legacy isValidSignature selector
  for: [evidence-1, what]
- id: bad-sig
  call: "0x0962aafe1546a1e7310cce9784085ee245bef439"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args: ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "1", "115792089237316195423570985008687907853269984665640564039457584007913129639935", "27", "0x1111111111111111111111111111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222222222222222222222222222"]
  reverts_with: INVALID_SIGNATURE
  says: permit at this address refuses a signature that does not recover to the owner
  for: [evidence-1]
- id: supply
  call: "0x0962aafe1546a1e7310cce9784085ee245bef439"
  fn: totalSupply()(uint256)
  is: 223606797749978969640917
  says: "the LP token has a supply at this address: it is in use"
  for: [what]
- id: lp-name
  call: "0x0962aafe1546a1e7310cce9784085ee245bef439"
  fn: name()(string)
  is: LaunchSwap Liquidity Provider Token
  says: the token's name is LaunchSwap Liquidity Provider Token
  for: [what]
- id: token0
  call: "0x0962aafe1546a1e7310cce9784085ee245bef439"
  fn: token0()(address)
  is: "0xb51c418d4ea2305faee8026e7641b8588fc79185"
  says: "token0 is LTD"
  for: [what]
- id: token1
  call: "0x0962aafe1546a1e7310cce9784085ee245bef439"
  fn: token1()(address)
  is: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  says: "token1 is WETH"
  for: [what]
- id: factory-slot
  storage: "0x0962aafe1546a1e7310cce9784085ee245bef439"
  slot: "0x7a45a402e4cb6e08ebc196f20f66d5d30e67285a2a8aa80503fa409e727a4af1"
  is: "0x8ac54c56665130b47b9bbcd43766b5661b3f5ef5"
  says: the proxy's factory slot holds the LaunchSwap factory
  for: [evidence-2, proxy_of]
- id: impl
  call: "0x8ac54c56665130b47b9bbcd43766b5661b3f5ef5"
  fn: productImplementation()(address)
  is: "0x4e6846d0916a2a404300dbfa432fdd77eab74cd0"
  says: the factory names 0x4e6846d0 as the pairs' logic
  for: [evidence-2, proxy_of]
- id: setter-ok
  call: "0x8ac54c56665130b47b9bbcd43766b5661b3f5ef5"
  fn: setProductImplementation(address)()
  args: ["0x4e6846d0916a2a404300dbfa432fdd77eab74cd0"]
  from: "0x7b35eefb02461139fbdf5b9ca2e4d0a82400d962"
  is: ""
  says: "0x7b35eefb can set the pairs' logic"
  for: [admin, upgradeable]
- id: setter-forbidden
  call: "0x8ac54c56665130b47b9bbcd43766b5661b3f5ef5"
  fn: setProductImplementation(address)()
  args: ["0x4e6846d0916a2a404300dbfa432fdd77eab74cd0"]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: FORBIDDEN
  says: another sender cannot set the pairs' logic
  for: [upgradeable]
- id: fee-setter
  call: "0x8ac54c56665130b47b9bbcd43766b5661b3f5ef5"
  fn: feeToSetter()(address)
  is: "0x7b35eefb02461139fbdf5b9ca2e4d0a82400d962"
  says: "the factory's feeToSetter is 0x7b35eefb"
  for: [admin]
- id: factory-admin
  storage: "0x8ac54c56665130b47b9bbcd43766b5661b3f5ef5"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000007b35eefb02461139fbdf5b9ca2e4d0a82400d962"
  says: "the factory's EIP-1967 admin is 0x7b35eefb"
  for: [admin]
- id: admin-eoa
  code: "0x7b35eefb02461139fbdf5b9ca2e4d0a82400d962"
  is: empty
  says: the key that can change the logic is an account without code
  for: [admin]
- id: dead-lp
  call: "0x0962aafe1546a1e7310cce9784085ee245bef439"
  fn: balanceOf(address)(uint256)
  args: ["0x000000000000000000000000000000000000dEaD"]
  is: 223606797749978969640917
  says: the burn address holds the whole LP supply
  for: [what]
sources:
- study: eip-8151-impact
  who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews: []
related: ["initializableproductproxy-96e0fd56-signed-shortcut-lost"]
---

## What happens

This LaunchSwap LTD/WETH pair's LP token takes an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. All LP tokens sit at the 0x…dEaD burn address; new liquidity would mint more.

## Evidence

- [permit](https://etherscan.io/address/0x0962aafe1546a1e7310cce9784085ee245bef439#code) refuses a wrong signature (`INVALID_SIGNATURE`); no ERC-1271 selector is present.
- [approve](https://etherscan.io/address/0x4e6846d0916a2a404300dbfa432fdd77eab74cd0#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

An InitializableProductProxy, the same shell as `initializableproductproxy-96e0fd56` (slot `0x7a45a402e4cb6e08…` holds factory `0x8ac54c56…`; `productImplementation()` resolves to `0x4e6846d0…`: `impl`, `factory-slot`). Blockscout (the only site with the logic's verified source) answers a Cloudflare challenge now, so this card rests on bytecode and live calls: `permit`/`approve` selectors present, neither ERC-1271 selector is (`permit-fn`, `approve-fn`, `no-1271`, `no-1271-legacy`); a wrong-signature `permit` call reverts `INVALID_SIGNATURE` (`bad-sig`), matching `initializableproductproxy-96e0fd56`'s source-backed reading of the identical logic. Under EIP-8151 the recovery gives no address for an account with real code; a 7702-delegated account still recovers.

### Checks

- Header facts: one of 12 pairs of factory 0x8ac54c56… that run the shared logic 0x4e6846d0… (0x4e6846d0…'s own removal, "never set up as a pair", does not hold here).
- Ruled out: ERC-1271 for a holder with code: neither selector is in the logic (`no-1271`, `no-1271-legacy`).
- Ruled out: unused: totalSupply() 223606797749978969640917, token0/token1 LTD/WETH (`supply`, `token0`, `token1`).
- Ruled out: a live permit user today: balanceOf(0x…dEaD) equals totalSupply (`dead-lp`); `mint` stays open to new liquidity, so the path is not closed for good.
- Not re-run (Blockscout outage): the logic's source lines, already read and checked on the identical logic at `initializableproductproxy-96e0fd56-signed-shortcut-lost`.

### Questions

- Whose is the pool's LTD and WETH (value.whose)? All LP (223606797749978969640917) sits at 0x…dEaD, so no live holder can redeem it — the same open question as the parent card.

### History
- 2026-12-28: filed in fixed/, not triage/: PQ-19 is fixed by vouch, since the permit is the holder's own and nobody else loses (skylenet's reading on #6184; the census).

- 2026-12-28: scaffolded by tools/new_finding.py at block 26728200.
- 2026-12-28: filed for #5742: one of 11 live LaunchSwap pairs `initializableproductproxy-96e0fd56-signed-shortcut-lost` flagged as unnamed, not covered by the removal of the shared logic 0x4e6846d0… itself.

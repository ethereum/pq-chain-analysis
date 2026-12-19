---
id: stablepairstrategy-2d09d567-signed-shortcut-lost
format: 2
title: Stable Pair Strategy shareholders moving to real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders whose accounts take real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d09d56728283cacf7259b2ccc7069dc06091f95'
  name: StablePairStrategy
  code: verified
  code_url: https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code
  proxy_of: '0x2556b60df66833793ce16e2595d32d339cde235c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell shareholders whose accounts take real code to approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-call
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-recover
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 455
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0x2556b60df66833793ce16e2595d32d339cde235c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's runtime code has permit
  for:
  - what
- id: approve
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve sets the caller's allowance by a direct call, without a signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x2d09d56728283cacf7259b2ccc7069dc06091f95'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-2
  - what
- id: refliq
  call: '0x2d09d56728283cacf7259b2ccc7069dc06091f95'
  fn: referenceLiquidity()(uint128)
  is: '0'
  says: the reference liquidity is 0 at the block
  for:
  - evidence-2
  - what
- id: opened
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 136
  has: if (referenceLiquidity == 0) revert PositionNotOpened();
  says: a reference liquidity of 0 means the position is not opened
  for:
  - what
- id: owner
  call: '0x2d09d56728283cacf7259b2ccc7069dc06091f95'
  fn: owner()(address)
  is: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  says: the proxy is initialized and owned by its beacon manager
  for:
  - notes
- id: router
  call: '0x2d09d56728283cacf7259b2ccc7069dc06091f95'
  fn: router()(address)
  is: '0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47'
  says: a router is set at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2d09d567, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: StablePairStrategy beacon proxy, share permit (Solady) is ECDSA-only,
    direct approve open; the refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "8607d8c3ba6390a63448bfa97fce257ef35df45abfc5088c7b5991057a770a00"
related: []
---

## What happens

This strategy's share token accepts a holder's ECDSA-signed permit; nothing pauses it. A holder whose account takes real code loses permit and can still call approve; an EIP-7702 delegation keeps working. No shares exist at the block and its position is not opened.

## Evidence

- [permit](https://sourcify.dev/server/repo-ui/1/0x2556b60df66833793ce16e2595d32d339cde235c) sets an allowance only if ECDSA recovers the holder; there is no ERC-1271 branch.
- At the block the [strategy](https://etherscan.io/address/0x2d09d56728283cacf7259b2ccc7069dc06091f95) has a total supply of 0 shares and a reference liquidity of 0.

## Reviewer notes

### Mechanism

The address is a beacon proxy; beacon 0x6f333f73418be8db19cdd96583f729d56d3d65c3 points at StablePairStrategy 0x2556b60df66833793ce16e2595d32d339cde235c. The strategy's shares are a Solady ERC20. permit (ERC20.sol lines 389-466) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts InvalidPermit unless the recovered address equals owner (line 454), then sets the allowance. approve (line 186) sets the caller's allowance directly. The proxy is initialized: owner() is the beacon/manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3 and router() is 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47. Deposits and withdrawals are owner-or-router only (lines 117, 135, 185); deposit requires an opened position (line 136). At the block totalSupply and referenceLiquidity are 0, so no holder has shares yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: Solady permit compares only the ecrecover result with owner (lines 448-454).
- Ruled out: a break with nobody migrating: the precompile is called with gas(), no fixed amount (line 448).
- Ruled out: an uninitialized implementation: this proxy has an owner (0x6f333f73418be8db19cdd96583f729d56d3d65c3) and a router (0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47) set at the block.
- Ruled out: a pause: StablePairStrategy and OwnableWithRouter have no pause or kill flag; permit checks only the deadline and the fixed Permit2 allowance before the signature (lines 398-414).
- Ruled out: other signature checks in the delegatecalled lending module: ILendingModule exposes only supply, withdraw, borrow, repay and views; its bytecode at 0xe4049bb35f7eb2f398ce53ec2075c4350a7807d4 was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

---
id: stablepairstrategy-3d38cb6e-signed-shortcut-lost
format: 2
title: Strategy share permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d38cb6e7a2b60b95317785d9a540e7da0ae8e76'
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
action: Tell share holders to use approve instead of permit before moving their accounts to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the token owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve sets an allowance by a direct call from the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0x2556b60df66833793ce16e2595d32d339cde235c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has the permit function
  for:
  - what
- id: supply
  call: '0x3d38cb6e7a2b60b95317785d9a540e7da0ae8e76'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-2
  - what
- id: refliq
  call: '0x3d38cb6e7a2b60b95317785d9a540e7da0ae8e76'
  fn: referenceLiquidity()(uint128)
  is: '0'
  says: the strategy's position has no reference liquidity at the block
  for:
  - evidence-2
  - what
- id: notopened
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 136
  has: if (referenceLiquidity == 0) revert PositionNotOpened();
  says: deposit treats a reference liquidity of 0 as a position not opened
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3d38cb6e, the row's refuter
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
  claims: "1798ed312e3fd79e1ecdfa6cc300b7977aca3da69b508a6eac965bed6b0cc1f0"
related: []
---

## What happens

This strategy's shares have a permit that accepts only the holder's ECDSA signature; approve does the same by a direct call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. Permit is open, but no shares exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) recovers the signer with ecrecover and reverts unless it equals the owner; approve needs no signature.
- [totalSupply](https://etherscan.io/address/0x3d38cb6e7a2b60b95317785d9a540e7da0ae8e76#readProxyContract) is 0 and referenceLiquidity is 0: the position is not opened.

## Reviewer notes

### Mechanism

The address is a beacon proxy (beacon 0x6f333f73418be8db19cdd96583f729d56d3d65c3) running StablePairStrategy 0x2556b60df66833793ce16e2595d32d339cde235c, which inherits Solady ERC20 without overriding permit. permit (ERC20.sol 389-470) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts InvalidPermit unless the result equals owner (line 454). There is no ERC-1271 branch. approve (line 186) sets the same allowance by a direct call. Shares are minted only by initialDeposit and deposit, both onlyOwnerOrRouter (OwnableWithRouter line 32); owner() is 0x6f333f73418be8db19cdd96583f729d56d3d65c3 and router() is 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47. At the block totalSupply and referenceLiquidity are 0, so no holder has shares to permit yet; permit itself has no pause or other guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20.sol 446-457).
- Ruled out: a fixed gas amount: the recovery forwards gas() (line 448), so the higher price breaks nothing by itself.
- Ruled out: an unused implementation: this proxy is initialized (owner, router and pool tokens set), so the address is an instance in use, not bare implementation code.
- Ruled out: a locked exit: nothing is locked by losing permit, because approve sets the same allowance without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

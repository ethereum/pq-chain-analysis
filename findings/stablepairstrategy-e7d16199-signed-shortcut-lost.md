---
id: stablepairstrategy-e7d16199-signed-shortcut-lost
format: 2
title: Strategy share holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only the holder's signed shortcut is lost; the holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7d1619983926c4f4e3d7eafbbb6cb05d34678cc'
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
action: Tell share holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner whose shares are approved
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xe7d1619983926c4f4e3d7eafbbb6cb05d34678cc'
  fn: name()(string)
  is: Stable Pair Strategy
  says: the share token at this address is named Stable Pair Strategy
  for:
  - what
- id: supply
  call: '0xe7d1619983926c4f4e3d7eafbbb6cb05d34678cc'
  fn: totalSupply()(uint256)
  is: '0'
  says: no strategy shares exist at the block
  for:
  - what
- id: router
  call: '0xe7d1619983926c4f4e3d7eafbbb6cb05d34678cc'
  fn: router()(address)
  is: '0x3f83d93aE8cAfB37A39e7b14F5Be450cb65F4d47'
  says: the proxy is initialized with a router
  for:
  - notes
- id: permit2
  call: '0xe7d1619983926c4f4e3d7eafbbb6cb05d34678cc'
  fn: allowance(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: Permit2 has an unlimited allowance by default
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
- who: r-e7d16199, the row's refuter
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
  claims: "f39de5f6db95e8329c093d494a97ef6580bef0450d89a35288ffea48fb363919"
related: []
---

## What happens

This strategy's share token lets a holder approve a spender by ECDSA-signed permit, checked only against the holder. Permit has no switch and stays open, but no shares exist yet. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) calls ecrecover and reverts unless the result equals the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a beacon proxy; beacon 0x6f333f73418be8db19cdd96583f729d56d3d65c3 points to StablePairStrategy 0x2556b60df66833793ce16e2595d32d339cde235c, which inherits Solady's ERC20 for its SPS shares. permit (ERC20.sol lines 389-468) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the recovered address equals owner (line 454); there is no ERC-1271 branch. Under EIP-8151 an owner whose account has real code recovers nothing, so its permits revert. approve (lines 186-209) stores the caller's allowance directly. permit has no pause or owner gate. Shares are minted by initialDeposit and deposit, both onlyOwnerOrRouter; owner() is the beacon/manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3 and router() is 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47. At block 26,438,999 totalSupply and referenceLiquidity are 0: no shares exist.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: none (lines 448-456 compare the recovered address with owner only).
- Ruled out: a fixed gas amount: the precompile is called with gas(), so the higher recovery price breaks nothing.
- Ruled out: a rechecked signature: permit consumes the signature at once and bumps the nonce; nothing is checked later.
- Ruled out: an unused implementation: this proxy is initialized (owner() and router() are set at the block); the implementation 0x2556b60df66833793ce16e2595d32d339cde235c is not this card.
- Ruled out: Permit2: Solady gives Permit2 an unlimited allowance by default (allowance to Permit2 reads max at the block), a second signed approval path outside this contract.
- Ruled out: whose: no shares exist and value.usd is 0, so whose money the shares would carry is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

---
id: stablepairstrategy-53096a1a-signed-shortcut-lost
format: 2
title: Stable Pair Strategy share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53096a1aebb404259be541584caa61ed74a7429b'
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
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer through the ecrecover precompile with all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x2556b60df66833793ce16e2595d32d339cde235c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2556b60df66833793ce16e2595d32d339cde235c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x2556b60df66833793ce16e2595d32d339cde235c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2556b60df66833793ce16e2595d32d339cde235c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: supply
  call: '0x53096a1aebb404259be541584caa61ed74a7429b'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares are outstanding at this address
  for:
  - what
- id: name
  call: '0x53096a1aebb404259be541584caa61ed74a7429b'
  fn: name()(string)
  is: Stable Pair Strategy
  says: the token's name is Stable Pair Strategy
  for:
  - what
- id: symbol
  call: '0x53096a1aebb404259be541584caa61ed74a7429b'
  fn: symbol()(string)
  is: SPS
  says: the token's symbol is SPS
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-53096a1a, the row's refuter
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
  claims: "8624f78b96ff8fdcd7108413326a4a5f03f3c65255cd46856837cf4e395595fe"
related: []
---

## What happens

The Stable Pair Strategy share token (SPS) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit is open, but no shares are outstanding at this block. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) recovers the signer with ECDSA and reverts unless it is the owner; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) lets a holder set an allowance by a direct call.

## Reviewer notes

### Mechanism

The address is a beacon proxy whose beacon 0x6f333f73418be8db19cdd96583f729d56d3d65c3 points at StablePairStrategy 0x2556b60df66833793ce16e2595d32d339cde235c, which inherits Solady's ERC20. permit (ERC20.sol line 389) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (line 454); it then stores the allowance. No pause or other guard gates permit. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit reverts; approve (line 186) stays open to the holder by a direct call. Shares are minted only by deposit and initialDeposit, which only the owner (the beacon/manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3) or the router 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47 can call; totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation code holds neither 0x1626ba7e nor 0x20c13b0b, and permit compares only the recovered address (line 454).
- Ruled out: an unused implementation: this address is the initialized proxy (owner() is the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3, token0 USDC, token1 USDT); the dossier lists no other copies.
- Ruled out: a path closed for good: permit has no guard; no shares exist at the block, but the owner or router can mint them through deposit.
- Ruled out: a break by itself: the recovery forwards all gas (line 448), so the higher price fixes no gas amount; the dossier holds no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

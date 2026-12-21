---
id: stablepairstrategy-f8585b5a-signed-shortcut-lost
format: 2
title: Stable Pair Strategy share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8585b5a885bd359639286bf3f3a6a6b4821c96b'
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
action: Tell share holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer through the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance with no signature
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
  - what
- id: no-1271-legacy
  bytecode: '0x2556b60df66833793ce16e2595d32d339cde235c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: proxy-name
  call: '0xf8585b5a885bd359639286bf3f3a6a6b4821c96b'
  fn: name()(string)
  is: Stable Pair Strategy
  says: the proxy answers with the share token's name
  for:
  - what
- id: supply
  call: '0xf8585b5a885bd359639286bf3f3a6a6b4821c96b'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-3
  - what
- id: refliq
  call: '0xf8585b5a885bd359639286bf3f3a6a6b4821c96b'
  fn: referenceLiquidity()(uint128)
  is: '0'
  says: the strategy's position is not opened
  for:
  - evidence-3
  - what
- id: owner
  call: '0xf8585b5a885bd359639286bf3f3a6a6b4821c96b'
  fn: owner()(address)
  is: '0x6f333f73418be8Db19CdD96583F729d56D3D65c3'
  says: the proxy's owner is the manager
  for:
  - notes
- id: manager-owner
  call: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  fn: owner()(address)
  is: '0x89C56bd7ed04a22d87F9532EeE457AFedc74A26F'
  says: the manager's owner is this account
  for:
  - notes
- id: manager-owner-nonce
  nonce: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
  min: 870
  says: the manager's owner has sent 870 transactions
  for:
  - notes
- id: mint-initial
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 117
  has: function initialDeposit(address recipient) public onlyOwnerOrRouter returns (uint256 shares) {
  says: the owner or router can open the position and mint the first shares
  for:
  - evidence-3
- id: router
  call: '0xf8585b5a885bd359639286bf3f3a6a6b4821c96b'
  fn: router()(address)
  is: '0x3f83d93aE8cAfB37A39e7b14F5Be450cb65F4d47'
  says: the proxy's router is this contract
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f8585b5a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: StablePairStrategy proxy, share permit is ECDSA-only, direct approve
    open; the refuter agrees (evidence-3 reworded to the router after).'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "41ba31e570c9d7c74e49a9f88ee713341c385e97ad18610a95c76a26db9dff51"
related: []
---

## What happens

This Stable Pair Strategy proxy issues shares whose permit sets an allowance only when ECDSA recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. The path is dormant: no shares exist and the position is not opened.

## Evidence

- [permit](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) sets the caller's own allowance directly, with no signature.
- [The proxy](https://etherscan.io/address/0xf8585b5a885bd359639286bf3f3a6a6b4821c96b#readProxyContract) has no shares in supply, and its router can still open the position.

## Reviewer notes

### Mechanism

The address is a beacon proxy of the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3, running StablePairStrategy 0x2556b60df66833793ce16e2595d32d339cde235c, which inherits Solady ERC20 without overriding permit or approve. permit (lib/solady ERC20, from line 389) hashes the EIP-712 permit, calls ecrecover with all remaining gas (line 448) and reverts unless the result equals the owner argument (line 454); there is no ERC-1271 branch. approve (lines 186-203) sets the caller's own allowance. Shares are minted only by initialDeposit (to a named recipient, line 125) and deposit (to the caller, line 140), both callable only by the owner or the router (OwnableWithRouter line 32). At block 26,438,999 the proxy is initialized (owner the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3, router 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47, pair USDC/USDT), but totalSupply and referenceLiquidity are 0: no shares exist and the position is not opened. The manager's owner 0x89c56bd7ed04a22d87f9532eee457afedc74a26f is an account with an EIP-7702 delegation and 870 transactions sent, so the owner side is live and shares can be minted later.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20.sol lines 389-470) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with gas(), no fixed gas amount (line 448).
- Ruled out: implementation code unused on its own: this address is the initialized beacon proxy (owner and router set, tokens configured), not the implementation; the implementation's code hash read at the block matches the dossier's.
- Ruled out: a path closed for good: the supply is 0, but the owner (the manager, owned by a live account) or the router can mint shares through initialDeposit or deposit, so permit can matter again.
- Ruled out: Permit2: Solady gives Permit2 an infinite allowance by default; Permit2 asks signers with code through ERC-1271, so it is not an ECDSA-only path of this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

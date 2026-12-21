---
id: stablepairstrategy-8a4265f6-signed-shortcut-lost
format: 2
title: Strategy share holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost, for holders who move to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a4265f60c16b8dd8bbf0ea6b3a77175d077ebd3'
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
action: Tell share holders that permit stops once their accounts take real code, and that they can call approve
  directly.
evidence_level: source
checks:
- id: inherits
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 37
  has: contract StablePairStrategy is TrancheManager, OwnableWithRouter, ERC20 {
  says: the strategy's shares are a Solady ERC20 token
  for:
  - what
- id: permit-ecdsa
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer through the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner))
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-open
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 389
  - 397
  has: ) public virtual {
  says: permit is public with no modifier or pause guard
  for:
  - what
- id: approve
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0x2556b60df66833793ce16e2595d32d339cde235c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has permit
  for:
  - notes
- id: supply
  call: '0x8a4265f60c16b8dd8bbf0ea6b3a77175d077ebd3'
  fn: totalSupply()(uint256)
  is: '0'
  says: the strategy has 0 shares in existence
  for:
  - evidence-2
  - what
- id: owner
  call: '0x8a4265f60c16b8dd8bbf0ea6b3a77175d077ebd3'
  fn: owner()(address)
  is: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  says: the proxy is initialized and owned by its manager
  for:
  - notes
- id: managed
  call: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  fn: isManagedStrategy(address)(bool)
  args:
  - '0x8a4265f60c16b8dd8bbf0ea6b3a77175d077ebd3'
  is: 'true'
  says: the manager lists this address as a managed strategy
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
- who: r-8a4265f6, the row's refuter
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
  claims: "72155498ae8ad269822c24eab575c24463683e93a7e837160a5d72d3c9b02f11"
related: []
---

## What happens

This strategy's share token sets an allowance by permit when an ECDSA signature recovers to the holder, or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit is open, but no shares exist at the block.

## Evidence

- [permit](https://sourcify.dev/#/lookup/0x2556b60df66833793ce16e2595d32d339cde235c) recovers the signer with ECDSA and reverts unless it is the holder; approve takes no signature.
- [The strategy](https://etherscan.io/address/0x8a4265f60c16b8dd8bbf0ea6b3a77175d077ebd3) has a total supply of zero shares.

## Reviewer notes

### Mechanism

The address is a beacon proxy whose beacon 0x6f333f73418be8db19cdd96583f729d56d3d65c3 points to StablePairStrategy 0x2556b60df66833793ce16e2595d32d339cde235c. StablePairStrategy inherits Solady's ERC20 (line 37). Solady's permit (ERC20.sol lines 389-468) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the result equals the owner argument (line 454), then writes the allowance. approve (lines 186-207) writes the caller's allowance with no signature. permit has no modifier or pause guard (line 397). Shares are minted by deposit to the owner or router caller and by initialDeposit to a recipient; at the block totalSupply() is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: Solady's permit has none (lines 389-468); StablePairStrategy does not override permit.
- Ruled out: a fixed gas amount: the precompile call forwards gas() (line 448).
- Ruled out: an unused implementation: the proxy is initialized, owner() is the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3, which answers isManagedStrategy(this) = true.
- Ruled out: a closed path: permit has no pause or kill guard; the empty supply makes it idle, not closed. No logs from the address in the 80,000 blocks before the block (read in 2,000-block windows).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

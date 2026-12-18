---
id: uspegtoken-63d74b2b-signed-shortcut-lost
format: 2
title: usPEG holders whose accounts take real code lose permit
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
  address: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  name: UspegToken
  code: verified
  code_url: https://etherscan.io/address/0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8#code
  copies: 4
  family: 0857996da3f3301b1a95557c55cc93b1
  upgradeable: 'no'
  admin: '0x2cf7abc0e80947b76fe7d4f31ffaf4e75fd3024c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - action
  - justification
  - what
- id: permit-body
  source: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  file: solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  file: solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  file: solady/src/tokens/ERC20.sol
  lines:
  - 449
  - 456
  has: if iszero(eq(mload(returndatasize()), owner))
  says: the recovered address must equal the holder, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sets
  source: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  file: solady/src/tokens/ERC20.sol
  lines:
  - 198
  - 203
  has: mstore(0x00, caller()) sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores an allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  has: 1626ba7e
  absent: true
  says: the runtime code has no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000
  says: the token has 10,000 usPEG in supply at this address
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  fn: symbol()(string)
  is: usPEG
  says: the token's symbol is usPEG
  for:
  - evidence-3
  - what
- id: holders
  call: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  fn: holdersCount()(uint256)
  is: 34
  says: 34 addresses hold usPEG collectibles at the block
  for:
  - evidence-3
  - what
- id: uspegs
  call: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  fn: uspegsTotalCount()(uint256)
  is: 408
  says: 408 collectibles are minted at the block
  for:
  - evidence-3
  - what
- id: pool
  call: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  fn: pool()(address)
  is: '0x000000000004444c5dc75cb358380d2e3de08a90'
  says: the pool is set, so the token is started
  for:
  - evidence-3
  - what
- id: owner-setters
  source: '0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8'
  file: src/contracts/token/UspegToken.sol
  lines:
  - 139
  - 149
  has: function setHook(address newHook) external onlyOwner
  says: the owner functions in this contract only set the hook and providers
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-63d74b2b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-153, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: usPEG at 0x63d74b2b is a live ERC-20 with EIP-2612 permit (ecrecover, no ERC-1271) beside direct
    approve: a holder whose account takes real code loses permit only and keeps approve, an EIP-7702 delegation
    still works; migration notice PQ-19 INFORMATIONAL, nothing locked. The action tells holders to approve directly
    before moving to real code. Correction: the uspegs check''s says now reads 408 collectibles, so the amount heuristic
    does not read it as 408 usPEG; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: usPEG is a live ERC-20 with EIP-2612 permit (ecrecover, no ERC-1271) beside direct approve; a holder whose account takes real code loses permit only and keeps approve, an EIP-7702 delegation still works; migration notice PQ-19 INFORMATIONAL."
  claims: "d457137c14de941b03fdff4dbe6901eb06a922ddd82b49702a05fd0a27a5d818"
related: []
---

## What happens

The usPEG token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use: its supply at the block is 10,000 usPEG.

## Evidence

- [permit](https://etherscan.io/address/0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8#code) calls the ecrecover precompile and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8#code) sets the caller's own allowance without a signature.
- The token is in use: its [supply](https://etherscan.io/address/0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8) is 10,000 usPEG at the block.

## Reviewer notes

### Mechanism

UspegToken inherits Solady's ERC20. Its permit (solady/src/tokens/ERC20.sol, line 389) builds the EIP-712 digest, calls the ecrecover precompile at address 1 with staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20) and compares the returned address with owner (line 454); when the precompile returns nothing or another address it reverts InvalidPermit (lines 449-456). approve (line 186) stores an allowance for caller() with no signature (lines 198-203). The code has no ERC-1271 path. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, while an EIP-7702 delegation still recovers, so permit reverts for that holder; direct approve still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: No fixed gas on the recovery: permit forwards all remaining gas to the precompile with staticcall(gas(), 1, ...), so the higher EIP-8151 price does not make it fail by itself.
- Ruled out: No ERC-1271 path: the runtime code has neither the final nor the legacy isValidSignature selector, and permit has no branch that calls the holder's account.
- Ruled out: No other signed path in this contract: the only ecrecover call in the verified source is in permit; the owner functions only set the hook and image or seed providers, and the address is not upgradeable.
- Ruled out: This address is in use: totalSupply is 10,000 usPEG, the pool is set, 408 collectibles are minted and 34 addresses hold them; other addresses running the same code are separate rows.
- Ruled out: No replay for this row in the dossier: the study's scan holds no replays here, so nothing is cited from one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

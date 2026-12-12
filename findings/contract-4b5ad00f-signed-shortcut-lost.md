---
id: contract-4b5ad00f-signed-shortcut-lost
format: 2
title: The pool's seed holder loses signed approvals once its account has code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; the holder can still approve an operator by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b5ad00f6868295840f38e9e146233f14bd81342'
  name: "EzETHHyperdrive"
  code: verified
  code_url: https://etherscan.io/address/0x4b5ad00f6868295840f38e9e146233f14bd81342#code
  copies: 2
  family: a0d47fbf12d09d91b5eda9982ccf5694
value:
  usd: 20
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve operators with setApprovalForAll from the holder's own account once it has real code; signed approvals
  stop working.
evidence_level: source
checks:
- id: name
  call: '0x4b5ad00f6868295840f38e9e146233f14bd81342'
  fn: name()(string)
  is: ElementDAO 182 Day ezETH Hyperdrive
  says: the pool names itself an ezETH Hyperdrive pool
  for:
  - what
- id: target
  call: '0x4b5ad00f6868295840f38e9e146233f14bd81342'
  fn: target0()(address)
  is: '0x5fb355efdb7d62c81ab17e77fbee5514946a8ab2'
  says: the pool's target0 logic contract, whose verified source holds the approval code
  for:
  - evidence-1
  - what
- id: sel-permit
  selector: '0x4b5ad00f6868295840f38e9e146233f14bd81342'
  fn: permitForAll(address,address,bool,uint256,uint8,bytes32,bytes32)
  says: the pool's code has a permitForAll entry point
  for:
  - what
- id: permit-route
  call: '0x4b5ad00f6868295840f38e9e146233f14bd81342'
  fn: permitForAll(address,address,bool,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - true
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0x8baa579f'
  says: a permitForAll with a signature that does not recover the owner reverts with InvalidSignature at the pool
  for:
  - what
- id: recover
  source: '0x5fb355efdb7d62c81ab17e77fbee5514946a8ab2'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  lines:
  - 229
  - 231
  has: address signer = ecrecover(structHash, v, r, s);
  says: _permitForAll recovers the signature with ecrecover and reverts unless it equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x5fb355efdb7d62c81ab17e77fbee5514946a8ab2'
  file: contracts/src/external/HyperdriveTarget0.sol
  lines:
  - 157
  - 161
  has: _isApprovedForAll[msg.sender][operator] = approved;
  says: setApprovalForAll sets the same approval for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-call
  call: '0x4b5ad00f6868295840f38e9e146233f14bd81342'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - true
  from: '0x0000000000000000000000000000000000000001'
  is: ''
  says: a direct setApprovalForAll from an account succeeds at the pool
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-pause
  source: '0x5fb355efdb7d62c81ab17e77fbee5514946a8ab2'
  file: contracts/src/external/HyperdriveTarget0.sol
  lines:
  - 213
  - 224
  has: ) external {
  says: permitForAll on target0 has no pause modifier
  for:
  - what
- id: state
  call: '0x4b5ad00f6868295840f38e9e146233f14bd81342'
  fn: getMarketState()(uint256,uint256,uint256,uint256,int256,uint256,uint256,uint256,bool,bool,uint256,uint256)
  is:
  - 10000000000000000
  - 7586920230536230
  - 0
  - 0
  - 7156586513909281
  - 0
  - 0
  - 0
  - true
  - false
  - 0
  - 0
  says: the pool is initialized and not paused at the block
  for:
  - what
- id: lp-now
  call: '0x4b5ad00f6868295840f38e9e146233f14bd81342'
  fn: totalSupply(uint256)(uint256)
  args:
  - 0
  is: 9000000000000000
  says: LP share supply at the block
  for:
  - what
  - whose
- id: lp-then
  call: '0x4b5ad00f6868295840f38e9e146233f14bd81342'
  fn: totalSupply(uint256)(uint256)
  args:
  - 0
  is: 9000000000000000
  at: 24000000
  says: LP share supply was the same at block 24,000,000
  for:
  - notes
- id: lp-mint
  source: '0x5fb355efdb7d62c81ab17e77fbee5514946a8ab2'
  file: contracts/src/internal/HyperdriveLP.sol
  line: 325
  has: _mint(AssetId._LP_ASSET_ID, _options.destination, lpShares);
  says: liquidity deposited in the pool is owned by the depositors, who receive LP shares
  for:
  - notes
- id: gov
  call: '0x4b5ad00f6868295840f38e9e146233f14bd81342'
  data: '0xb0d96580'
  is: '0x000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000bf5495efe5db9ce00f80364c8b423567e58d211000000000000000000000000008b40647714ac1e5742633fc2d83c20d61a199d24d63914b6a33d8813a5654ae2dc977f37e398817df2519d374573ab851f9cb380000000000000000000000000000000000000000000000000e1494a74bd92cf800000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000016345785d8a00000000000000000000000000000000000000000000000000000000000000eff100000000000000000000000000000000000000000000000000000000000001518000000000000000000000000000000000000000000000000000a14b75873dd7b80000000000000000000000009eb168ab44b7c479431681558fdf34230c969de9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000e35fa931a0000000000000000000000000000000000000000000000000000214e8348c4f0000000000000000000000000000000000000000000000000000006a94d74f430000'
  says: getPoolConfig names 0x9eb168ab…69de9 as the pool's governance (12th field), with minimumShareReserves 1e15
  for:
  - what
  - whose
- id: gov-lp
  call: '0x4b5ad00f6868295840f38e9e146233f14bd81342'
  fn: balanceOf(uint256,address)(uint256)
  args:
  - 0
  - '0x9eb168ab44b7c479431681558fdf34230c969de9'
  is: 8000000000000000
  says: the governance address holds 8e15 of the 9e15 LP shares
  for:
  - what
  - whose
- id: zero-lp
  call: '0x4b5ad00f6868295840f38e9e146233f14bd81342'
  fn: balanceOf(uint256,address)(uint256)
  args:
  - 0
  - '0x0000000000000000000000000000000000000000'
  is: 1000000000000000
  says: the other 1e15 LP shares are the minimum reserve locked at the zero address
  for:
  - what
  - whose
- id: no-positions
  call: '0x4b5ad00f6868295840f38e9e146233f14bd81342'
  fn: getMarketState()(uint256,uint256,uint256,uint256,int256,uint256,uint256,uint256,bool,bool,uint256,uint256)
  is:
  - 10000000000000000
  - 7586920230536230
  - 0
  - 0
  - 7156586513909281
  - 0
  - 0
  - 0
  - true
  - false
  - 0
  - 0
  says: longsOutstanding and shortsOutstanding are 0; initialized, not paused
  for:
  - what
  - whose
- id: gov-eoa
  code: '0x9eb168ab44b7c479431681558fdf34230c969de9'
  is: empty
  says: the governance address is a key-held account with no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4b5ad00f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $20 is the seed deposit whose LP shares belong to the pool''s governance key 0x9eb1…69de9
    (8e15 of 9e15, rest locked at zero), no positions open: operator, not users; title/what-3: ''pool position holders''
    is one holder, the pool''s governance account; the card should say the only position is the operator''s seed
    liquidity (the card was edited after this answer)'
- who: reader-45, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hyperdrive permitForAll: ecrecover only, setApprovalForAll stays open; PQ-19 INFORMATIONAL. Refuter
    objected that the held seed is the operator''s (governance holds all live LP, no positions); fixed: whose operator,
    title and what-3 rewritten, backed by the refuter''s gov, gov-lp, zero-lp and no-positions checks.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pool routes permitForAll to target0 (InvalidSignature revert), which accepts only ecrecover == owner with no ERC-1271; setApprovalForAll succeeds directly. All live LP shares belong to governance and no longs or shorts are open, so whose operator is backed. PQ-19 INFORMATIONAL fits."
  claims: "48e3f921f5dc6f4e2d718dce93c85ade5c85ffed726b336473fe9e703dac796a"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the pool routes permitForAll to the verified target whose owner-bound recovery is read in source; the direct setApprovalForAll succeeds and the LP state is read"
  claims: "6a3b209d359d88e86f6bbbcb1b787cfcf52e01ad94e3f932c058d19d3291487a"
related: []
---

## What happens

This ezETH pool lets a holder approve an operator for all its positions with an ECDSA signature. A holder whose account takes real code can no longer sign it; a direct call still works. Its only position is its governance key's seed liquidity.

## Evidence

- [_permitForAll](https://etherscan.io/address/0x5fb355efdb7d62c81ab17e77fbee5514946a8ab2#code) in the pool's logic contract recovers the signature with ecrecover and requires it to equal the owner.
- [setApprovalForAll](https://etherscan.io/address/0x5fb355efdb7d62c81ab17e77fbee5514946a8ab2#code) sets the same approval for the caller with no signature.

## Reviewer notes

### Mechanism

The pool's own code is verified on Routescan; it holds the selectors of permitForAll and setApprovalForAll and delegates to its logic contract target0 (0x5fb355efdb7d62c81ab17e77fbee5514946a8ab2, verified as EzETHTarget0, Hyperdrive v1.0.15). permitForAll on the pool reaches target0's permitForAll (HyperdriveTarget0.sol 213-235, no pause modifier), which runs _permitForAll (HyperdriveMultiToken.sol 191-240): it builds the EIP-712 hash with the owner's nonce, recovers it with the ecrecover builtin, reverts with InvalidSignature unless the result equals owner, then sets _isApprovedForAll[owner][spender]. A call to the pool with a wrong signature at the block reverts with InvalidSignature, so the pool routes to this check. setApprovalForAll (HyperdriveTarget0.sol 157-161) sets the same mapping for msg.sender with no signature, and an eth_call of it from an arbitrary account succeeds at the block. Under EIP-8151 an owner whose account has real code recovers nothing, so only the signed path is lost. getMarketState at the block shows the pool initialized and not paused; LP total supply is 9000000000000000 at blocks 24,000,000 and 26,438,999. All live LP shares (8e15 of 9e15) belong to the governance address 0x9eb168ab44b7c479431681558fdf34230c969de9 named by getPoolConfig, the other 1e15 is the minimum reserve at address zero, and no longs or shorts are open: the 0.01 ezETH held is the operator's seed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: _permitForAll (HyperdriveMultiToken.sol 191-240) uses the ecrecover builtin and has no isValidSignature call; no signature-checker library is on the path.
- Ruled out: a constant gas for the precompile: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a lock: setApprovalForAll by the holder and transfers by the holder itself need no signature (HyperdriveMultiToken.sol _transferFrom skips approvals when the caller is the owner).
- Ruled out: a closed path: permitForAll has no pause modifier, and the pool is initialized and not paused at the block.
- Ruled out: a fact read from a template: the pool's target0() returns the verified EzETHTarget0 address whose source is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

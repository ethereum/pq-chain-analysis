---
id: rethhyperdrive-ca5db9bb-signed-shortcut-lost
format: 2
title: rETH pool position holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; the holder can still approve an operator by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca5db9bb25d09a9bf3b22360be3763b5f2d13589'
  name: RETHHyperdrive
  code: verified
  code_url: https://etherscan.io/address/0xca5db9bb25d09a9bf3b22360be3763b5f2d13589#code
  copies: 1
value:
  usd: 4
  basis: held
activity: {}
impact: liveness
action: Approve operators with setApprovalForAll from the holder's own account once it has real code; signed approvals
  stop working.
evidence_level: source
checks:
- id: recover
  source: '0xca5db9bb25d09a9bf3b22360be3763b5f2d13589'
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
  source: '0xca5db9bb25d09a9bf3b22360be3763b5f2d13589'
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
- id: delegate
  source: '0xca5db9bb25d09a9bf3b22360be3763b5f2d13589'
  file: contracts/src/external/Hyperdrive.sol
  lines:
  - 354
  - 366
  has: HyperdriveTarget0.permitForAll
  says: the pool's permitForAll delegatecalls target0's permitForAll
  for:
  - what
- id: target
  call: '0xca5db9bb25d09a9bf3b22360be3763b5f2d13589'
  fn: target0()(address)
  is: '0x463ba5f41413b5f318fbf6256c8aa78e5d382455'
  says: the pool's target0 logic contract
  for:
  - what
- id: state
  call: '0xca5db9bb25d09a9bf3b22360be3763b5f2d13589'
  fn: getMarketState()(uint128,uint128,uint128,uint128,int128,uint128,uint128,uint128,bool,bool,uint112,uint128)
  is:
  - 2000000000000000
  - 1584476847845142
  - 0
  - 0
  - 1406414669087562
  - 0
  - 0
  - 0
  - true
  - true
  - 0
  - 0
  says: 'market state: initialized and paused, no longs or shorts outstanding'
  for:
  - evidence-3
  - what
- id: lp-now
  call: '0xca5db9bb25d09a9bf3b22360be3763b5f2d13589'
  fn: totalSupply(uint256)(uint256)
  args:
  - 0
  is: 1000000000000000
  says: LP share supply at the block
  for:
  - evidence-3
  - what
- id: lp-zero
  call: '0xca5db9bb25d09a9bf3b22360be3763b5f2d13589'
  fn: balanceOf(uint256,address)(uint256)
  args:
  - 0
  - '0x0000000000000000000000000000000000000000'
  is: 1000000000000000
  says: the zero address holds the whole LP supply (the minimum locked at initialize)
  for:
  - evidence-3
  - what
- id: ws
  call: '0xca5db9bb25d09a9bf3b22360be3763b5f2d13589'
  fn: totalSupply(uint256)(uint256)
  args:
  - '1356938545749799165119972480570561420155507632800475359837393562592731987968'
  is: 0
  says: no withdrawal shares exist
  for:
  - evidence-3
  - what
- id: unpause
  source: '0xca5db9bb25d09a9bf3b22360be3763b5f2d13589'
  file: contracts/src/internal/HyperdriveAdmin.sol
  line: 64
  has: if (!_pausers[msg.sender] && msg.sender != _governance) {
  says: a pauser or governance can set or lift the pause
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
- who: r-ca5db9bb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ElementDAO 182 Day rETH Hyperdrive pool: permitForAll runs target0''s ECDSA check (HyperdriveMultiToken.sol
    229) on the pool''s storage, no ERC-1271; setApprovalForAll stays open; initialized and paused, governance can
    unpause (dormant). PQ-19, confirmed. INFORMATIONAL (re-rated from LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _permitForAll requires ecrecover to equal owner (HyperdriveMultiToken.sol:229-231), no ERC-1271 in source, setApprovalForAll sets the same mapping directly; state reads match the node"
  claims: "e8a72d0f5217d0a2546a87f1d6396ff391e6fbcd9b3f0cd231c17958dcd4ca60"
related: []
---

## What happens

This rETH pool lets a holder approve an operator for all its positions with an ECDSA signature, or by a direct call. A holder whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. The pool is paused and holds no positions beyond its locked minimum.

## Evidence

- [_permitForAll](https://etherscan.io/address/0xca5db9bb25d09a9bf3b22360be3763b5f2d13589#code) recovers the signature with ecrecover and requires it to equal the owner.
- [setApprovalForAll](https://etherscan.io/address/0xca5db9bb25d09a9bf3b22360be3763b5f2d13589#code) sets the same approval for the caller with no signature.
- The [pool](https://etherscan.io/address/0xca5db9bb25d09a9bf3b22360be3763b5f2d13589#readContract) is paused; its only LP shares are the minimum held by the zero address, and no withdrawal shares exist.

## Reviewer notes

### Mechanism

permitForAll on the pool (Hyperdrive.sol 354-366) delegatecalls target0 (read at the block: 0x463ba5f41413b5f318fbf6256c8aa78e5d382455), so _permitForAll (HyperdriveMultiToken.sol 191-240) runs on the pool's own storage: it builds the EIP-712 hash with the owner's nonce, recovers it with ecrecover, reverts unless the result equals owner, then sets _isApprovedForAll[owner][spender]. setApprovalForAll (HyperdriveTarget0.sol 157-161) sets the same mapping for msg.sender with no signature. Under EIP-8151 an owner whose account has real code recovers nothing, so only the signed path is lost. State at the block: getMarketState shows isInitialized and isPaused true, longs and shorts outstanding 0; LP totalSupply is 1e15, all held by address(0) (the minimum minted at initialize, HyperdriveLP.sol 137); withdrawal-share supply is 0. The pause gates adding liquidity and opening longs and shorts (HyperdriveLP.sol 185, HyperdriveLong.sol 46, HyperdriveShort.sol 44), not either approval path; governance or a pauser can lift it (HyperdriveAdmin.sol 64), so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the verified source has no isValidSignature call; ecrecover at HyperdriveMultiToken.sol 229 is the only recovery.
- Ruled out: a constant gas for the precompile: ecrecover is called as a Solidity builtin, which forwards all gas.
- Ruled out: a lock: the direct setApprovalForAll and transfers by the holder itself need no signature.
- Ruled out: the target0 logic contract 0x463ba5f4... as the address in use: it was removed as not affected (no own state); this pool is the address that runs it.
- Ruled out: a closed path: the pause can be lifted by governance (getPoolConfig governance 0x81758f3361a769016eae4844072fa6d7f828a651, a contract with execute(address[],bytes[])) or a pauser.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: stethhyperdrive-d7e47004-signed-shortcut-lost
format: 2
title: Pool position holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; the holder can still approve an operator by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7e470043241c10970953bd8374ee6238e77d735'
  name: StETHHyperdrive
  code: verified
  code_url: https://etherscan.io/address/0xd7e470043241c10970953bd8374ee6238e77d735#code
  copies: 2
  family: ba2762fbb52d3318e8c7fdb1d43fc341
value:
  usd: 41441
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve operators with setApprovalForAll from the holder's own account once it has real code; signed approvals
  stop working.
evidence_level: source
checks:
- id: recover
  source: '0xd7e470043241c10970953bd8374ee6238e77d735'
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
  source: '0xd7e470043241c10970953bd8374ee6238e77d735'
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
  source: '0xd7e470043241c10970953bd8374ee6238e77d735'
  file: contracts/src/external/Hyperdrive.sol
  lines:
  - 347
  - 358
  has: HyperdriveTarget0.permitForAll
  says: the pool's permitForAll delegatecalls target0's permitForAll
  for:
  - what
- id: target
  call: '0xd7e470043241c10970953bd8374ee6238e77d735'
  fn: target0()(address)
  is: '0x1d9baada79d2c8b9da96438d3054c2c689132f7b'
  says: the pool's target0 logic contract
  for:
  - what
- id: lp-now
  call: '0xd7e470043241c10970953bd8374ee6238e77d735'
  fn: totalSupply(uint256)(uint256)
  args:
  - 0
  is: 10708624548700924
  says: LP share supply at the block
  for:
  - what
- id: lp-then
  call: '0xd7e470043241c10970953bd8374ee6238e77d735'
  fn: totalSupply(uint256)(uint256)
  args:
  - 0
  is: 10708624548700924
  at: 24000000
  says: LP share supply was the same at block 24,000,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d7e47004, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Delv''s stETH Hyperdrive pool: permitForAll recovers the owner with ecrecover (EIP-712) and sets
    operator approval for all positions; setApprovalForAll sets the same mapping for msg.sender with no signature;
    no ERC-1271 path. A holder whose account takes real code loses only the signed approval: a migration notice
    (PQ-19), re-rated from the old LOW to INFORMATIONAL. Dormant: LP supply unchanged since block 24,000,000 and
    no call in 90 days. The refuter agreed, and noted the pool is paused at the block; the pause gates adding liquidity
    and opening positions (HyperdriveLP.sol 163) and neither approval path, so the card is unchanged. Read by the
    reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _permitForAll (HyperdriveMultiToken.sol:229-231) uses ecrecover against owner; setApprovalForAll (HyperdriveTarget0.sol:157-161) sets the same mapping directly, no signature"
  claims: "dc843ce0f864f134e7a110d9890e1b8f6c7ae191c73c408c474c0e15e8ddc21b"
related: []
---

## What happens

This stETH pool lets a holder approve an operator for all its positions with an ECDSA signature. A holder whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working, and a direct call still does. Its LP supply has not changed since block 24,000,000.

## Evidence

- [_permitForAll](https://etherscan.io/address/0xd7e470043241c10970953bd8374ee6238e77d735#code) recovers the signature with ecrecover and requires it to equal the owner.
- [setApprovalForAll](https://etherscan.io/address/0xd7e470043241c10970953bd8374ee6238e77d735#code) sets the same approval for the caller with no signature.

## Reviewer notes

### Mechanism

permitForAll on the pool (Hyperdrive.sol 347-360) delegatecalls target0 (read at the block: 0x1d9baada79d2c8b9da96438d3054c2c689132f7b), which runs _permitForAll (HyperdriveMultiToken.sol 191-240): it builds the EIP-712 hash with the owner's nonce, recovers it with ecrecover, reverts unless the result equals owner, then sets _isApprovedForAll[owner][spender]. setApprovalForAll (HyperdriveTarget0.sol 157-161) sets the same mapping for msg.sender with no signature. Under EIP-8151 an owner whose account has real code recovers nothing, so only the signed path is lost. LP total supply is 10708624548700924 at blocks 24,000,000 and 26,438,999, and the dossier shows no call in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the verified source has no isValidSignature call.
- Ruled out: a constant gas for the precompile: ecrecover is called as a Solidity builtin, which forwards all gas.
- Ruled out: a lock: the direct setApprovalForAll and transfers by the holder itself need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

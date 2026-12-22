---
id: contract-da4ba88b-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose the signed permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder who moves to real code loses permit; approve stays open, and today only the zero address
  holds tokens.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  code: bytecode
  code_url: https://etherscan.io/address/0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve with a direct call instead of permit once an account that holds these pool tokens takes real code.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pool token has an EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  has: 60015afa
  says: the code staticcalls the ecrecover precompile at address 1
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through final ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  has: 20c13b0b
  absent: true
  says: the code never asks a holder through legacy ERC-1271
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b3eefc5b63696fb1dfbfdd30abad225a85495ffbf3e99f7f42e711cf115b1861f6be2ab0e86bef42cc5a9ecf962321458cc6d69d82ea7d064ebe54942116c33c9'
  is: 0x
  says: a permit signed with ECDSA by a test key's holder succeeds
  for:
  - action
  - what
- id: permit-bad
  call: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b3eefc5b63696fb1dfbfdd30abad225a85495ffbf3e99f7f42e711cf115b1861f6be2ab0e86bef42cc5a9ecf962321458cc6d69d82ea7d064ebe54942116c33c9'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature over another value is refused as an invalid signature
  for:
  - evidence-1
  - what
- id: approve
  call: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: a holder can still approve by a direct call without a signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool token's supply is 1,000 base units
  for:
  - justification
  - what
- id: zero
  call: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds all 1,000 base units of the supply
  for:
  - justification
  - what
- id: mint
  call: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  data: '0x6a627842000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x27a2294299272b0821e32e5d1ee07011f3826c87aa7a59464516ac5cdc82b9cd': '0x0000000000000000000000000000000000000000000000000de0b6b3a879fd31'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x5f01f5b3242d5f95853f429a0c599312c9a40bd61fd36925949c5d7533c8295c': '0x000000000000000000000000000000000000000000000000000000003b9aca01'
  is: '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
  says: with both tokens added, any caller's mint returns 1,000,000,000,000 base units of pool tokens
  for:
  - what
- id: name
  call: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  fn: name()(string)
  is: Uniswap V2
  says: the contract's name() returns Uniswap V2
  for:
  - evidence-2
- id: factory
  call: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: the factory the contract reports
  for:
  - evidence-2
- id: token0
  call: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the first token of the pool
  for:
  - evidence-2
- id: token1
  call: '0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the second token of the pool
  for:
  - evidence-2
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: the reported factory lists a different pair for the same two tokens
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-da4ba88b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant path, direct approve remains; PQ-19 INFORMATIONAL. Corrected
    after the verifier''s note.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only permit with direct approve beside it: permit-ok/permit-bad calls, ecrecover and no 1271 selectors in bytecode, approve true; dormant state stated from supply, zero and mint"
  claims: "06acca0c22d6b408904d3a35f9c14594411a281aa5e0185811e78926ea83d9cf"
related: []
---

## What happens

Its pool token's permit accepts only an ECDSA signature, so a holder whose account takes real code loses it; approve still works, and an EIP-7702 delegation keeps working. The path is dormant: all 1,000 base units of pool tokens sit at the zero address, and anyone who adds both tokens can mint more.

## Evidence

- The [bytecode](https://etherscan.io/address/0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf#code) has permit, calls ecrecover and reverts with INVALID_SIGNATURE; it has no ERC-1271 call.
- The [contract](https://etherscan.io/address/0xda4ba88b4f58aebbaab6a0ec00c826b28e393dbf#readContract) names itself Uniswap V2, but the factory it reports lists another pair for its two tokens.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) checks the deadline, builds the EIP-712 digest with the stored domain separator and the holder's nonce, calls the ecrecover precompile, and requires a non-zero result equal to the holder, else it reverts with UniswapV2: INVALID_SIGNATURE. A valid signature by a test key sets the allowance; changing the value makes it revert. approve sets the caller's allowance directly. The pool's whole supply of 1,000 base units sits at the zero address; with both tokens added under a storage override, mint returns 1,000,000,000,000 base units to an arbitrary recipient (0xdead).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b is in the bytecode.
- Ruled out: that this is the pair the reported factory lists for its two tokens: getPair returns another address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

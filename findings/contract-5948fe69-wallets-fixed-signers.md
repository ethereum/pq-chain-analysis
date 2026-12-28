---
id: contract-5948fe69-wallets-fixed-signers
format: 2
title: 'Fixed owner key: if it takes code, anyone could pass with a junk signature'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner key takes code; it cannot vouch in a stranger's transaction, so a junk signature
  would pass.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  code: bytecode
  code_url: https://etherscan.io/address/0x5948fe697586f307643bc63be36ceb9c4ae65f32#code
  copies: 2
  family: 0f04d1d76d9fc795d0cae3fae20df87b
  upgradeable: 'no'
  admin: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: 'No function replaces the owner: move what it holds out and stop using it before the owner key''s account
  takes real code.'
evidence_level: bytecode
checks:
- id: owner-fn
  bytecode: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  has: 5b5f60017fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f145f1b5f5f9054906101000a900460ff16600254600154604051
  says: owner() calls the recovery precompile on a fixed hash with v from slot 0 and r, s from slots 1 and 2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: the owner recovered at the block
  for:
  - what
  - whose
- id: owner-code
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  min: 3700
  says: the owner key has sent 3,700 transactions, so it is live
  for:
  - what
- id: sstore-fb
  bytecode: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  has: 5b600160035f8681526020019081526020015f205f6101000a81548160ff0219169083151502179055
  says: the fallback's only storage write marks a nonce used in the mapping at slot 3
  for:
  - action
  - what
- id: sstore-wd
  bytecode: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  has: 600160035f8381526020019081526020015f205f6101000a81548160ff0219169083151502179055
  says: the withdrawal's only storage write marks a nonce used in the mapping at slot 3
  for:
  - action
  - what
- id: fb-cmp
  bytecode: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  has: 6020604051035173ffffffffffffffffffffffffffffffffffffffff161461058557
  says: the fallback compares the recovered address with owner() and runs the batch only on a match
  for:
  - evidence-1
  - justification
  - what
- id: batch-call
  bytecode: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  has: 5f604051808303815f865af1
  says: each call of the batch is made by this contract with value 0 and all gas
  for:
  - what
- id: wd-cmp
  bytecode: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  has: 6020604051035173ffffffffffffffffffffffffffffffffffffffff1614610a18576040517f5cd5d23300
  says: the withdrawal reverts BadSignature() unless the recovered address equals owner()
  for:
  - evidence-1
  - what
- id: wd-send
  bytecode: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  has: 5f610701610834565b90505f8173ffffffffffffffffffffffffffffffffffffffff164760405161072890611111565b5f6040518083038185875af1
  says: the withdrawal sends the whole ETH balance (SELFBALANCE) to owner() with all gas
  for:
  - action
  - what
  - whose
- id: wd-today
  call: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0x56c91c6f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000007de84df68c1ffad9effbaa1154f0b2b16447b143dbf2a7601c8241d600c1c711000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: '0x5cd5d233'
  says: today a withdrawal with an invalid signature (v = 0) from a caller naming itself executor reverts BadSignature()
  for:
  - evidence-2
  - what
- id: owner-zero
  call: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  fn: owner()(address)
  override:
    '0x5948fe697586f307643bc63be36ceb9c4ae65f32':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000'
  says: 'hypothetical for EIP-8151 (slot 0 zeroed): the stored recovery yields nothing and owner() reads as the
    zero address'
  for:
  - evidence-2
  - justification
  - what
- id: wd-open
  call: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0x56c91c6f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000007de84df68c1ffad9effbaa1154f0b2b16447b143dbf2a7601c8241d600c1c711000000000000000000000000000000000000000000000000000000000000dead'
  override:
    '0x5948fe697586f307643bc63be36ceb9c4ae65f32':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: 'hypothetical for EIP-8151 (slot 0 zeroed): an invalid withdrawal from any caller does not revert; the balance
    goes to address zero'
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract offers no ERC-1271 path
  for:
  - notes
- id: gas-fwd
  bytecode: '0x5948fe697586f307643bc63be36ceb9c4ae65f32'
  has: 855afa
  says: the recoveries forward all remaining gas to the precompile
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5948fe69, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from PQ-19 to PQ-17 INFORMATIONAL wallets-fixed-signers: the owner is derived by ecrecover
    from a signature stored at deployment and no function replaces it; per the lead''s revised ruling the card states
    that if the owner''s account takes real code the recovered owner and an invalid signature both read zero, so
    the signed functions pass for anyone (impact funds-loss), backed by an override check and a control that reverts
    today. Two refuters agreed; Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner() recovers a stored signature (owner-fn), only nonce SSTOREs exist (sstore-fb/wd); invalid withdrawal reverts today (wd-today) and passes once recovery fails (owner-zero, wd-open)"
  claims: "84fe353ed2429f4c33ee82a33b4a1d554c6bbedac49b5f9cfe08bf34ca921363"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "ff714b5a73117045ae66e7248181ef8394102403d8438f43c2c1b9e93ecaedfd"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner() recovers from slots 0-2 (owner-fn), owner has no code and is live; owner-zero opens withdrawal with a junk signature; no deposit claim exists, so only the holder loses"
  claims: "62d0d811975171c5622b3c653a9f2329dfbdab657a7507e95cdd47f06a2d403d"
related: []
---

## What happens

It runs batches of calls as itself, and sends its ETH to its owner, on the owner's ECDSA signature. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass. The ETH is the owner's own.

## Evidence

- [Bytecode](https://etherscan.io/address/0x5948fe697586f307643bc63be36ceb9c4ae65f32#code) recovers the owner from stored values and a fixed hash, and checks batch and withdrawal signatures against it.
- [Bytecode](https://etherscan.io/address/0x5948fe697586f307643bc63be36ceb9c4ae65f32#code): once the stored recovery returns nothing, a withdrawal with an invalid signature passes; today it reverts.

## Reviewer notes

### Mechanism

From the runtime bytecode (unverified). owner() (0x834) returns ecrecover of the fixed hash 0xa2538e6a... with v from slot 0 and r and s from slots 1 and 2; the output word is zeroed before the call, so an empty answer reads as the zero address. The only SSTOREs in the runtime (0x5ad, 0x936) mark a nonce used in the mapping at slot 3, so the owner never changes. The fallback, for calldata of 0x75 bytes or more without a known selector, reads r, s, v, a nonce and an executor, requires caller == executor and an unused nonce, hashes chainid, this address, executor, nonce and the batch under the Ethereum signed-message prefix, recovers and compares with owner(); on a match it marks the nonce and makes each call of the batch with value 0, else it emits an event and stops. Selector 0x56c91c6f (bytes32 r, bytes32 s, uint8 v, uint256 nonce, address executor) makes the same checks with reverts ExecutorMismatch(), NonceUsed() and BadSignature() and sends the whole ETH balance to owner() with all gas, requiring success. Under EIP-8151 an owner with real code makes owner() read zero, which a junk signature also recovers; the vouch would not help, as a stranger's transaction runs no owner code and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing. The override checks stand in for this by zeroing slot 0 (v), which makes the stored recovery return nothing.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct path for the owner (the row's signed-shortcut claim): the only CALLER comparisons in the dispatch code (0x413 and 0x672) are with the executor named in the calldata, so every act needs the owner's signature; the row's pattern is replaced by the fixed-owner notice.
- Ruled out: an ERC-1271 path: isValidSignature(bytes32,bytes) and the bytes 1626ba7e are absent, and all three STATICCALLs go to the recovery precompile (address 1).
- Ruled out: an upgrade or self-destruct: the disassembled runtime has no DELEGATECALL, CALLCODE, CREATE or SELFDESTRUCT.
- Ruled out: a fixed gas amount: all three recoveries forward GAS to the precompile (GAS STATICCALL), and the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: a token: despite name(), symbol(), decimals() (18) and totalSupply() (constant 0), the code has no balanceOf, transfer or approve selector.

### Questions

- Which tokens (ERC-20, ERC-721, ERC-1155) has this address ever received, and what does it hold of each at block 26,438,999? Only ETH and priced tokens were read; the batch path can move any of them, so the card does not say it holds nothing else.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.

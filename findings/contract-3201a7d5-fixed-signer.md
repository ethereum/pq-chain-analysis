---
id: contract-3201a7d5-fixed-signer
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
  address: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  code: bytecode
  code_url: https://etherscan.io/address/0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9#code
  copies: 1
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
- id: owner
  call: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: owner() returns 0x3ef438c3…f0fd, the address recovered from the stored signature, at the block
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: owner-code
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner's account has no code at the block, so its ECDSA signatures count today
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  is: 150000000
  says: the contract holds 150,000,000 wei of ETH at the block
  for:
  - action
  - evidence-2
- id: sim-bad-sig
  call: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: '0x5cd5d233'
  says: 'control, no override: today the withdrawal refuses an arbitrary caller''s empty signature with BadSignature
    (0x5cd5d233)'
  for:
  - evidence-2
  - what
- id: sim-zero-owner
  call: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  override:
    '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: 'hypothetical for EIP-8151 with real code at the owner: slots 0-2 cleared, an arbitrary caller''s empty
    signature withdraws, no revert'
  for:
  - evidence-2
  - justification
  - what
- id: owner-zero
  call: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  fn: owner()(address)
  override:
    '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000'
  says: 'hypothetical for EIP-8151 with real code at the owner: slots 0-2 cleared, so the stored recovery yields
    nothing and owner() is zero'
  for:
  - evidence-2
  - justification
  - what
- id: owner-digest
  bytecode: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  has: 7fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f14
  says: owner() recovers a signature over this fixed digest
  for:
  - evidence-1
  - justification
- id: owner-slots
  bytecode: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  has: 5f80546002546001805460408051
  says: owner() takes v, r and s from storage slots 0, 2 and 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-batch
  bytecode: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  has: 600182878a8a
  says: the fallback recovers the signer through the ecrecover precompile (address 1)
  for:
  - evidence-1
  - what
- id: recover-withdraw
  bytecode: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  has: '600182858888'
  says: the withdrawal recovers the signer through the ecrecover precompile (address 1)
  for:
  - evidence-1
  - what
- id: batch-call
  bytecode: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  has: 5f604051808303815f865af1
  says: the fallback calls each listed target with value 0 and all gas
  for:
  - what
- id: withdraw-call
  bytecode: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  has: 476040515f6040518083038185875af1
  says: the withdrawal sends the whole balance (SELFBALANCE) to owner() with all gas
  for:
  - action
  - what
  - whose
- id: withdraw-fn
  bytecode: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  has: 6356c91c6f
  says: the dispatcher has the withdrawal's selector 0x56c91c6f
  for:
  - what
- id: no-transfer-ownership
  selector: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: no-transfer
  selector: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  fn: transfer(address,uint256)
  absent: true
  says: 'the code has no ERC-20 transfer: it is not a token'
  for:
  - notes
- id: gas
  bytecode: '0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9'
  has: 4051602081039080840390855afa
  says: each recovery's STATICCALL is given all remaining gas (GAS right before STATICCALL)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3201a7d5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from PQ-19 to PQ-17 INFORMATIONAL fixed-signer: the owner is derived by ecrecover from a signature
    stored at deployment and no function replaces it; per the lead''s revised ruling the card states that if the
    owner''s account takes real code the recovered owner and an invalid signature both read zero, so a withdrawal
    passes for anyone (impact funds-loss), backed by an override clearing the stored slots and a control that reverts
    today. Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner fixed by ecrecover over stored slots, no setter; override clearing slots 0-2 makes owner() zero and a withdrawal pass; control reverts today"
  claims: "051c52dfc8fd14e299cd95857b3593a8b8394da5d904815b8d18dc843144dc70"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "31e2fbdfea76de8910fd8f808b38575e1624e8e8111a6f331293a0065433df9e"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner() recovers from stored v,r,s (owner-slots), no owner setter; owner-zero hypothetical opens the sweep, closed today; ETH goes only to the owner, so only the holder loses"
  claims: "8a6badf5e13549a995e2b8586438cd9f78931429a353411a91d17b58b64cc985"
related: []
---

## What happens

It runs calls its owner signs with ECDSA, and sends its ETH to the owner on the owner's signature; no function replaces the owner. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass. The ETH is the owner's own.

## Evidence

- [Its code](https://etherscan.io/address/0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9#code) recovers the owner from a stored signature over a fixed hash and checks every signer against it.
- With that recovery yielding nothing, an [empty signature](https://etherscan.io/address/0x3201a7d5183f5c7dc9e07b7af27d32cf630bf5c9#code) from any caller withdraws the ETH; today it is refused.

## Reviewer notes

### Mechanism

owner() (0x8da5cb5b, body at 0x6ec) is not a stored address: it calls ecrecover on the fixed digest 0xa2538e6a...7f14 with v = slot 0, r = slot 2, s = slot 1, all written only by the constructor (recovering the constructor's v, r, s gives 0x3ef438c3...f0fd). The fallback, for calldata of 117 bytes or more, reads r, s, v, a nonce and an executor that must be the caller, hashes chain id, this address, nonce, executor and the call list with the eth_sign prefix, recovers it at 0x43c and compares with owner(); on a match it marks the nonce (slot-3 mapping) and runs each listed call with value 0 (0x167); on a mismatch it only logs. 0x56c91c6f(bytes32,bytes32,uint8,bytes32,address) requires the last argument to be the caller, checks the nonce, recovers the signature at 0x846, reverts BadSignature (0x5cd5d233) unless it equals owner(), then sends the whole balance to owner() with all gas (0x679). Under EIP-8151 an owner with real code makes owner() read zero, which a junk signature also recovers; the vouch would not help, as a stranger's transaction runs no owner code and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing. An EIP-7702 delegation at the owner keeps recovering. The only SSTOREs (0x4e8, 0x7d6) write the slot-3 nonce mapping; nothing rewrites slots 0 to 2, and there is no delegatecall.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's root issue (a signed shortcut beside a direct call): no function compares the caller with the owner; the caller is compared only with the executor named in the signed data (0x34c, 0x581). It is not a token: no transfer, balanceOf or permit selector.
- Ruled out: An ERC-1271 path for an owner with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a way to replace the owner: no transferOwnership selector, no SSTORE to slots 0 to 2 at runtime, no delegatecall; the two SELFDESTRUCT bytes lie in the metadata after the INVALID at 0xb14, not in reachable code.
- Ruled out: Breaks by itself at activation: no fixed gas is given to the precompile (each STATICCALL forwards GAS), and no replay or recovery is on record (scan.window and scan.recovered are empty).
- Ruled out: Set aside unreviewed as code with no verified source and no use: the address holds 150,000,000 wei of ETH at the block, so the recipe fails.
- Ruled out: The owner key's account (0x3ef438c3…f0fd) has no code at the block, so the owner signs today and the contract is not open now.

### Questions

- Which ERC-20 or NFT tokens, if any, does this address hold? Any it holds can leave only through owner-signed calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.

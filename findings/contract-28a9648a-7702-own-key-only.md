---
id: contract-28a9648a-7702-own-key-only
format: 2
title: Account would lock its funds if it takes its batch logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account moves to real code; its own signature then stops counting.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28a9648a7506bd68271c793448b3e96eb0813511'
  code: bytecode
  code_url: https://etherscan.io/address/0x28a9648a7506bd68271c793448b3e96eb0813511#code
  copies: 1
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic that trusts another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x28a9648a7506bd68271c793448b3e96eb0813511'
  is: delegation
  target: '0xf10e95e8794421b4f0bacc7119aeba59083d9d6e'
  says: the account holds an EIP-7702 delegation to the batch logic
  for:
  - action
  - justification
  - what
  - whose
- id: ecrec
  bytecode: '0xf10e95e8794421b4f0bacc7119aeba59083d9d6e'
  has: 60015afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0xf10e95e8794421b4f0bacc7119aeba59083d9d6e'
  has: 5b306001600160a01b039091160361037b57
  says: the recovered address is compared with the address the code runs at, and a mismatch jumps to the revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0xf10e95e8794421b4f0bacc7119aeba59083d9d6e'
  has: 6c626164207369676e6174757265
  says: the mismatch reverts with "bad signature"
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xf10e95e8794421b4f0bacc7119aeba59083d9d6e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 function
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x28a9648a7506bd68271c793448b3e96eb0813511'
  is: '1716361'
  says: the account holds 1.716361 USDC
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x28a9648a7506bd68271c793448b3e96eb0813511'
  is: '0'
  says: the account holds no ETH
  for:
  - notes
- id: tx
  tx: '0xb0c4b79375696712a8c4d9d8035bb0040efbd784650158383980e30287635288'
  to: '0x28a9648a7506bd68271c793448b3e96eb0813511'
  ok: true
  says: another sender called the signed batch function of this account and it succeeded
  for:
  - evidence-2
- id: nonce-used
  call: '0x28a9648a7506bd68271c793448b3e96eb0813511'
  data: '0x6717e41c6ecba12588f277bef010812807c4a8220955edbe069bbd1858a38147d4230de7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the nonce of that transaction's signed batch is marked used
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28a9648a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x28a9648a is an account delegated by EIP-7702 to unverified batch logic
    0xf10e95e8 that runs a batch only when the signature recovers to the account''s own address and reverts ''bad
    signature'' otherwise, with no ERC-1271 and no msg.sender path; recovery forwards all gas. If the account takes
    this logic as real code it can no longer authorise anything and its 1.716361 USDC locks (the allowance to the
    one spender in its signed batch is 0), so PQ-20, INFORMATIONAL, funds-locked; the delegation keeps working.
    A relayer ran its one signed batch. Bytecode evidence only, so it stays a candidate. The refuter agreed with
    no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node confirms the 7702 delegation to 0xf10e95e8, whose bytecode recovers via 0x01, compares with ADDRESS and reverts \"bad signature\"; no 1271; 1.716361 USDC held; relayed tx and nonce verified"
  claims: "07ee222d6559ad83c3a44ebfd8b749f2c5be5bf7f2f0f300e86ca265c50dbdc7"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegated code recovers the signer and reverts with \"bad signature\" unless it is the account itself. All 9 checks re-ran ok on the node at block 26,438,999."
  claims: "06388a81fad5f4de8b32215e7c1cad117920db5fc458645f718864f8719aa8f4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "a42a8640e6cd74c78db62eda6889d34787193739cb3df3bc450d1a2a76197a9a"
related: []
---

## What happens

This account delegates to logic that runs a batch of calls when anyone submits a signature that recovers to the account's own address. If the account takes this logic as real code, that signature stops counting and its 1.7 USDC is locked; the EIP-7702 delegation keeps working.

## Evidence

- The [delegated code](https://etherscan.io/address/0xf10e95e8794421b4f0bacc7119aeba59083d9d6e#code) recovers the signer and reverts with "bad signature" unless it is the account itself.
- A relayer ran a signed batch through this account in [a real transaction](https://etherscan.io/tx/0xb0c4b79375696712a8c4d9d8035bb0040efbd784650158383980e30287635288).

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0xf10e95e8 (unverified). Selector 0x5df4c239 takes (calls, nonce, validAfter, validUntil, signature), has no caller check, requires the nonce unused (isNonceUsed 0x6717e41c) and the time window, builds an EIP-712 digest (domain with chainid and ADDRESS), recovers it through a STATICCALL to precompile 0x01 with all gas (60015afa), compares the result with ADDRESS (306001600160a01b0390911603 then JUMPI to 0x37b, which reverts "bad signature"), marks the nonce and executes each call with all gas. The other selectors are views (hashCalls, domainSeparator, usedNonces, isNonceUsed). No stored key, no ERC-1271 path. Under EIP-8151 a recovery of an address with real code returns nothing, so an account that took this logic as real code could not authorise a batch, and EIP-3607 stops it sending transactions; a delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: an ERC-1271 or stored-key path: the code has no isValidSignature selector and compares the recovered address only with ADDRESS (bytecode at 0x240-0x251).
- Ruled out: a direct call by the account that runs a batch: the disassembly has no CALLER opcode and selector 0x7b6d6a18 only hashes calls; as an EOA with a delegation the key can still send its own transactions.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (60015afa), so nothing breaks under EIP-8151 with nobody migrating; no replays are listed for this code.
- Ruled out: the one other address running this code is not this card's; the row's value counts only this address (1.716361 USDC, 0 ETH).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).

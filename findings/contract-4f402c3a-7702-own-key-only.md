---
id: contract-4f402c3a-7702-own-key-only
format: 2
title: Batch account accepts only its own key and stops if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the account is delegated; once it has real code its signed batches stop counting.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f402c3a601d8ff9722bba3927291ea81666ec00'
  code: bytecode
  code_url: https://etherscan.io/address/0x4f402c3a601d8ff9722bba3927291ea81666ec00#code
  copies: 941
  family: '0x8d1ca127266f4f234fc61807103cb58ada3a03ea0079e66a2d2c464620637229'
value:
  usd: 14
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or pick account logic that does not rely on the account's own key, before
  moving this account to real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x4f402c3a601d8ff9722bba3927291ea81666ec00'
  is: delegation
  target: '0x02528ed1672912c2cf6c544f464683778ec077a6'
  says: the account holds an EIP-7702 delegation to the batch logic, not real code
  for:
  - action
  - justification
  - what
  - whose
- id: exec-fn
  selector: '0x02528ed1672912c2cf6c544f464683778ec077a6'
  fn: execute(address,(address,uint256,bytes)[],uint256,uint256,bytes)
  says: the logic has a batch function that takes an account, calls, two numbers and a signature
  for:
  - what
- id: acct-this
  bytecode: '0x02528ed1672912c2cf6c544f464683778ec077a6'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168773ffffffffffffffffffffffffffffffffffffffff1614
  says: the batch function requires its account argument to equal the address the code runs at
  for:
  - evidence-1
  - what
- id: rec-eq
  bytecode: '0x02528ed1672912c2cf6c544f464683778ec077a6'
  has: 8873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the address recovered from the signature is required to equal the account argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x02528ed1672912c2cf6c544f464683778ec077a6'
  has: 5f6001888888886040515f8152602001604052604051610e7a94939291906119c0565b6020604051602081039080840390855afa
  says: the signature is recovered with the ecrecover precompile, called with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x02528ed1672912c2cf6c544f464683778ec077a6'
  has: 1626ba7e
  absent: true
  says: the logic holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x02528ed1672912c2cf6c544f464683778ec077a6'
  has: 20c13b0b
  absent: true
  says: the logic holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: dispatch
  bytecode: '0x02528ed1672912c2cf6c544f464683778ec077a6'
  has: 60806040526004361061007e575f3560e01c80637ecebe001161004d5780637ecebe0014610135578063950bff9f14610171578063bec8786d1461019b578063f698da25146101c557610085565b80630717a920146100895780631a912f3e146100c557806320606b70146100ef5780633a2eb3931461011957610085
  says: 'the logic answers eight selectors: the batch function, a digest function, a nonce getter and typehash and
    limit getters'
  for:
  - notes
- id: foreign-key
  call: '0x4f402c3a601d8ff9722bba3927291ea81666ec00'
  data: '0x3a2eb3930000000000000000000000004f402c3a601d8ff9722bba3927291ea81666ec0000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a batch signed by another key reverts with Invalid signature
  for:
  - evidence-2
  - what
- id: wrong-account
  call: '0x4f402c3a601d8ff9722bba3927291ea81666ec00'
  data: '0x3a2eb393000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Account mismatch
  says: a batch naming another account reverts with Account mismatch
  for:
  - evidence-2
- id: nonces
  call: '0x4f402c3a601d8ff9722bba3927291ea81666ec00'
  fn: nonces(address)(uint256)
  args:
  - '0x4f402c3a601d8ff9722bba3927291ea81666ec00'
  is: 136
  says: the account's batch counter is 136, so it has run 136 signed batches through this logic
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4f402c3a601d8ff9722bba3927291ea81666ec00'
  is: 1896299999999378
  says: the account holds 0.0019 ETH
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
- who: r-4f402c3a, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Batch account accepts only its own key and stops if it takes real code. This account is delegated
    to batch logic that runs a signed list of calls only if the signature recovers to the account itself. A delegation
    keeps working under EIP-8151; if the account takes real code, its signatures stop recovering and its batches
    fail. Its batch counter is 136. Keep the EIP-7702 delegation, or pick account logic that does not rely on the
    account''s own key, before INFORMATIONAL PQ-20 (candidate), kept from the old entry. Refuter agree. Reader (overnight
    rule): whose set to null (no check shows whose money it is).'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate's code compares the recovered signer with the account itself and has no ERC-1271 call. All 12 checks re-ran ok on the node at block 26,438,999."
  claims: "c74e24ad5d9f15dcb8c945b0aac147447e1aa509d0d011592119219fb2dcecdd"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (12 ok); the only change is impact: value.usd is $14 (a header fact from the dossier, not re-read), so the lead's #3785 ruling makes it funds-locked."
  claims: "d9a16e339aaccc94c624f6219de7d5006813d9c097719a62a201d49eda722cbc"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 941, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "1d806ac16dc384e541c1b1ffd37a00d9f2fe6a212b6d21eaff85ce08baaa6047"
related: []
---

## What happens

This account is delegated to batch logic that runs a signed list of calls only if the signature recovers to the account itself. A delegation keeps working under EIP-8151; if the account takes real code, its signatures stop recovering and its batches fail. Its batch counter is 136.

## Evidence

- [The delegate's code](https://etherscan.io/address/0x02528ed1672912c2cf6c544f464683778ec077a6#code) compares the recovered signer with the account itself and has no ERC-1271 call.
- On this [account](https://etherscan.io/address/0x4f402c3a601d8ff9722bba3927291ea81666ec00), a batch signed by another key reverts with "Invalid signature".

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to 0x0252…77a6 (6,713 bytes, not verified; name string Secure7702BatchDelegation). Read from the bytecode: execute(address,(address,uint256,bytes)[],uint256,uint256,bytes) requires the account argument to equal ADDRESS (offset 0x2f1), derives an EIP-712 digest (hashExecution gives the same digest as a view), recovers the signer from the signature with OpenZeppelin-style ECDSA (the only STATICCALL, to 0x01 with GAS), and requires signer == account (0x52f); then checks the nonce, increments nonces[account] and runs the calls, each target not zero and not self. Anyone can submit a signed batch. EIP-8151 returns nothing from ecrecover when the recovered account has real code; a delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 941 accounts delegate to this code.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the code and its only STATICCALL is the ecrecover precompile.
- Ruled out: a direct call by the account: the dispatch table has eight selectors, and the only state-changing one is the signed batch function (no CALLER test in the code).
- Ruled out: a fixed gas amount: ecrecover gets GAS, all remaining gas; the dossier lists no replay.
- Ruled out: other copies: 941 other addresses run the same delegate; each is its own row. This account's last batch is not shown; the study counted no call to it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-20: impact set to funds-locked (was liveness): holds $14 by value.usd; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 942 -> 941, every account on the delegate at block 26,438,999 (#3670).

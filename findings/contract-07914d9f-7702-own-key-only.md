---
id: contract-07914d9f-7702-own-key-only
format: 2
title: Account's tokens lock if it takes UGTPAccount logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07914d9fb3ab5b5331af38b53cfcae2765177e5a'
  code: verified
  code_url: https://etherscan.io/address/0xa4b2befee38792b931777df37feae679ed8cfa17#code
  copies: 6
  family: '0x62209944be147c2220ef8417a0403fdf7552fd3ad8aad2d2f9ce7ae9119515c3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the tokens to an account with another key, before this account takes
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0x07914d9fb3ab5b5331af38b53cfcae2765177e5a'
  is: delegation
  target: '0xa4b2befee38792b931777df37feae679ed8cfa17'
  says: the account's code is an EIP-7702 delegation to the verified UGTPAccount logic
  for:
  - action
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x07914d9fb3ab5b5331af38b53cfcae2765177e5a'
  is: 1
  says: 'the account has a nonce of 1: a user''s EOA'
  for:
  - whose
- id: rec
  source: '0xa4b2befee38792b931777df37feae679ed8cfa17'
  file: src/UGTPAccount.sol
  lines:
  - 193
  - 194
  has: if (signer != address(this)) revert InvalidSignature();
  says: executeWithSignature reverts unless the recovered signer is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-batch
  source: '0xa4b2befee38792b931777df37feae679ed8cfa17'
  file: src/UGTPAccount.sol
  lines:
  - 215
  - 216
  has: if (signer != address(this)) revert InvalidSignature();
  says: executeBatchWithSignature makes the same comparison
  for:
  - what
- id: erc1271
  source: '0xa4b2befee38792b931777df37feae679ed8cfa17'
  file: src/UGTPAccount.sol
  lines:
  - 232
  - 233
  has: if (valid && recovered == address(this)) {
  says: isValidSignature accepts only a signature that recovers to the account itself
  for:
  - evidence-1
- id: onlyauth
  source: '0xa4b2befee38792b931777df37feae679ed8cfa17'
  file: src/UGTPAccount.sol
  lines:
  - 116
  - 119
  has: if (msg.sender != address(this) && msg.sender != ENTRYPOINT_V08) {
  says: execute and executeBatch accept only the account itself or the EntryPoint as caller
  for:
  - action
  - what
- id: no-4337
  selector: '0xa4b2befee38792b931777df37feae679ed8cfa17'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.7/v0.8 validateUserOp
  for:
  - what
- id: incr
  source: '0xa4b2befee38792b931777df37feae679ed8cfa17'
  file: src/UGTPAccount.sol
  lines:
  - 189
  - 190
  has: s.executionNonce++;
  says: the execution nonce grows by one with each signed call
  for:
  - evidence-2
- id: enonce
  call: '0x07914d9fb3ab5b5331af38b53cfcae2765177e5a'
  fn: getExecutionNonce()(uint256)
  is: '5'
  says: the account's counter of signed calls reads 5
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x07914d9fb3ab5b5331af38b53cfcae2765177e5a'
  is: '238198'
  says: the account holds 0.238198 USDT
  for:
  - evidence-2
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x07914d9fb3ab5b5331af38b53cfcae2765177e5a'
  is: '10316'
  says: the account holds 0.010316 USDC
  for:
  - evidence-2
  - what
- id: sesskey
  source: '0xa4b2befee38792b931777df37feae679ed8cfa17'
  file: src/UGTPAccount.sol
  lines:
  - 244
  - 250
  has: ) external onlySelf {
  says: only the account itself can add a session key
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-07914d9f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegated to verified UGTPAccount logic: signed calls and isValidSignature accept
    only a signature recovering to the account itself, execute only the account or EntryPoint v0.8, no validateUserOp.
    As real code its 0.24 USDT and 0.01 USDC would lock unless a session key moves them. LOW to INFORMATIONAL notice
    (PQ-20). Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeWithSignature and isValidSignature accept only a signature recovering to the account (rec, erc1271); the account is delegated (deleg)"
  claims: "1051f60febcc799d335bf75a7c8384f5eb66cb85c037c6b78dd5116eedd755b8"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (12 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "e5b075d6696e0b0e9e0d501f3ae734d6103c2dedc45ea663e7ed22efb96fc351"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 6, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "547374db4d1d95c938da950aa2bddd9e6f04b3293357c5507791c88b06915268"
related: []
---

## What happens

This account delegates to UGTPAccount logic, which runs signed calls only when they recover to the account's own address. With this logic as real code, its signatures stop counting and it cannot send transactions; its tokens lock unless a session key it set moves them.

## Evidence

- [executeWithSignature](https://etherscan.io/address/0xa4b2befee38792b931777df37feae679ed8cfa17#code) reverts unless the recovered signer is the account itself; isValidSignature does the same.
- The [account](https://etherscan.io/address/0x07914d9fb3ab5b5331af38b53cfcae2765177e5a) holds 0.238198 USDT and 0.010316 USDC, and its counter of signed calls reads 5.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to UGTPAccount (verified). executeWithSignature and executeBatchWithSignature (lines 178-224) check a deadline and the stored execution nonce, recover the EIP-712 signer with a hand-written ecrecover (_tryRecover, lines 426-445, no library) and revert unless it equals address(this) (lines 194, 216). isValidSignature (lines 230-238) answers ERC-1271 with the same comparison and no code check. execute and executeBatch accept only msg.sender equal to the account or the EntryPoint v0.8 (lines 116-121). Session keys (lines 153-172) are a bounded second path, but only the account itself can add one (addSessionKey is onlySelf, line 250). Under EIP-8151 a delegated account still recovers, so nothing breaks today. If the account takes this logic as real code, ecrecover returns nothing for it, the signed paths and ERC-1271 fail, and EIP-3607 stops it sending transactions, so the tokens it holds stay where they are unless a session key it added earlier can move them.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 accounts delegate to this code.
- Ruled out: an ERC-1271 or code-first path for the account: isValidSignature (lines 230-238) only compares the recovered address with the account itself; no signature-checker library is used.
- Ruled out: a direct call that keeps the same act open (patterns.md, Choosing between patterns, step 3): execute and executeBatch need msg.sender to be the account or the EntryPoint (lines 116-121); the code has no validateUserOp (selectors 0x19822f7c and 0x3a871cdd absent), so an ERC-4337 operation cannot be validated for it, and an account with real code cannot send its own transaction.
- Ruled out: a rated issue under EIP-8151 alone: the account is an EIP-7702 delegation, which still recovers, and ecrecover is a plain call with all remaining gas, so no gas amount is fixed in the code. The dossier lists no replays and no calls in the 90 days to the block.
- Ruled out: session keys as a full exit: addSessionKey is onlySelf (line 250) and a key is limited to its allowed targets, expiry and value caps (lines 395-413); whether this account has any active session key needs its SessionKeyAdded logs, which were not read, so the card says nothing about one.
- Ruled out: the six other addresses running this logic: not examined here; this card is this account's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 7 -> 6, every account on the delegate at block 26,438,999 (#3670).

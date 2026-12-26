---
id: contract-df317738-7702-own-key-only
format: 2
title: Account's funds lock if it takes its BatchExecutor logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf3177389b4a9a20e95e28bbb16530f2f3ebbe82'
  code: verified
  code_url: https://etherscan.io/address/0xbeef1d6cf4f7bd10c1f2cd45864a7ce53888beef#code
  copies: 10
  family: '0x02b876296fd94d07553f342665d70b32192796cc1dff01f7f6d5d9163de2c166'
value:
  usd: 2784
  whose: users
  basis: held
activity:
  txs_90d: 53
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move its funds out, before it takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xdf3177389b4a9a20e95e28bbb16530f2f3ebbe82'
  is: delegation
  target: '0xbeef1d6cf4f7bd10c1f2cd45864a7ce53888beef'
  says: the account holds an EIP-7702 delegation to BatchExecutor 0xbeef...beef
  for:
  - action
  - justification
  - what
  - whose
- id: deleg2
  code: '0xdf3177389b4a9a20e95e28bbb16530f2f3ebbe82'
  is: delegation
  target: '0xbeef1d6cf4f7bd10c1f2cd45864a7ce53888beef'
  at: 26538999
  says: the delegation is still in place at block 26,538,999
  for:
  - what
- id: nonce
  nonce: '0xdf3177389b4a9a20e95e28bbb16530f2f3ebbe82'
  is: 87
  says: the account has nonce 87
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdf3177389b4a9a20e95e28bbb16530f2f3ebbe82'
  is: '1542736515443386837'
  says: the account holds 1.54 ETH
  for:
  - evidence-2
  - what
- id: name
  source: '0xbeef1d6cf4f7bd10c1f2cd45864a7ce53888beef'
  file: src/BatchExecutor.sol
  line: 20
  has: contract BatchExecutor is ERC7821 {
  says: the verified logic is BatchExecutor, built on Solady's ERC7821
  for:
  - what
- id: bot
  source: '0xbeef1d6cf4f7bd10c1f2cd45864a7ce53888beef'
  file: src/BatchExecutor.sol
  line: 9
  has: The code a bot's EOA delegates to with EIP-7702.
  says: the logic is meant for a bot's own EOA
  for:
  - notes
- id: self
  source: '0xbeef1d6cf4f7bd10c1f2cd45864a7ce53888beef'
  file: src/BatchExecutor.sol
  lines:
  - 43
  - 44
  has: require(msg.sender == address(this));
  says: the try mode runs only for a call from the account itself
  for:
  - action
  - evidence-1
  - what
- id: self2
  source: '0xbeef1d6cf4f7bd10c1f2cd45864a7ce53888beef'
  file: dependencies/solady-0.1.26/src/accounts/ERC7821.sol
  lines:
  - 185
  - 186
  has: require(msg.sender == address(this));
  says: the other modes run only for a call from the account itself
  for:
  - evidence-1
  - what
- id: opdata
  source: '0xbeef1d6cf4f7bd10c1f2cd45864a7ce53888beef'
  file: dependencies/solady-0.1.26/src/accounts/ERC7821.sol
  line: 190
  has: revert(); // In your override, replace this with logic to operate on `opData`.
  says: 'a batch carrying opData always reverts: no signed batch'
  for:
  - evidence-1
  - what
- id: own
  source: '0xbeef1d6cf4f7bd10c1f2cd45864a7ce53888beef'
  file: src/BatchExecutor.sol
  line: 67
  has: return ECDSA.tryRecoverCalldata(hash, signature) == address(this)
  says: isValidSignature accepts only a signature recovering to the account
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-no
  call: '0xdf3177389b4a9a20e95e28bbb16530f2f3ebbe82'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x3333333333333333333333333333333333333333333333333333333333333333'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179822222222222222222222222222222222222222222222222222222222222222221b'
  is: '0xffffffff'
  says: isValidSignature rejects a signature by another key
  for:
  - evidence-1
  - what
- id: selfok
  call: '0xdf3177389b4a9a20e95e28bbb16530f2f3ebbe82'
  data: '0xe9ae5c530100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdf3177389b4a9a20e95e28bbb16530f2f3ebbe82'
  is: 0x
  says: a plain batch succeeds when the account calls itself
  for:
  - action
  - evidence-2
  - what
- id: notself
  call: '0xdf3177389b4a9a20e95e28bbb16530f2f3ebbe82'
  data: '0xe9ae5c530100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the same batch from another address reverts
  for:
  - evidence-2
  - what
- id: tx
  tx: '0xfc2032a9fc2d8ec1a9a4feef89a2247f1950cb55b4084b576865f5d937496f97'
  to: '0xdf3177389b4a9a20e95e28bbb16530f2f3ebbe82'
  ok: true
  says: a batch the account sent to itself succeeded
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-df317738, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: ''operator'' is backed only by the logic''s source comment (BatchExecutor.sol line 9,
    ''The code a bot''s EOA delegates to''), which says what the shared code is for, not who holds this account;
    the chain checks cited for whose (deleg, nonce, tx) show only a self-delegated account batching to itself. Set
    value.whose to users (the header reads the users'' own), and drop the ''bot'' check from whose; keep ''operator''
    only if a chain read ties this key to an operator. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 accounts on BatchExecutor 0xbeef...beef (verified, stateless; 11 addresses): every execute
    mode needs a call from the account itself; signed batches always revert; isValidSignature accepts only the own
    key. As real code its 1.54 ETH locks. LOW -> INFORMATIONAL PQ-20, funds-locked, users. Refuter objected only
    to whose=operator (a source comment, not a chain read); the reader set users and resubmitted ACCEPTED.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 10, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "471bcb5b60825c60e1a81b726729d636e3207669c26970771136c3a5a9c4d014"
related: []
---

## What happens

This account runs BatchExecutor by an EIP-7702 delegation, which keeps working. Batches run only when the account calls itself; its ERC-1271 check accepts only its own key. As real code its signatures stop recovering and it cannot send transactions, so its 1.54 ETH locks.

## Evidence

- [BatchExecutor](https://etherscan.io/address/0xbeef1d6cf4f7bd10c1f2cd45864a7ce53888beef#code) runs a batch only for a call from the account itself; isValidSignature needs the account's own key.
- The [account](https://etherscan.io/address/0xdf3177389b4a9a20e95e28bbb16530f2f3ebbe82) has nonce 87 and holds 1.54 ETH; a call to its batch from another address reverts.
- [A batch the account sent to itself](https://etherscan.io/tx/0xfc2032a9fc2d8ec1a9a4feef89a2247f1950cb55b4084b576865f5d937496f97) succeeded on 2026-11-17.

## Reviewer notes

### Mechanism

An EOA (nonce 87, 1.54 ETH) whose code is the EIP-7702 indicator to BatchExecutor 0xbeef1d6cf4f7bd10c1f2cd45864a7ce53888beef (verified on Etherscan and Sourcify, no proxy, no storage). execute (lines 42-56) handles the try mode and requires msg.sender == address(this) (line 44); every other mode goes to Solady ERC7821, whose _execute requires msg.sender == address(this) when opData is empty and reverts otherwise (ERC7821.sol lines 185-190); the batch of batches calls execute again for each batch. isValidSignature (lines 66-70) returns the magic value only when Solady ECDSA.tryRecoverCalldata, which calls the precompile with gas() (ECDSA.sol line 223), returns address(this). The account's funds move today by its own transactions (a self-sent try-mode batch at block 26,435,294). With this logic as real code the account could not send transactions (EIP-3607), nothing else can call execute, and isValidSignature would recover nothing under EIP-8151: nothing could move its ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 accounts delegate to this code.
- Ruled out: a stored key, owner or ERC-1271 route for another key: the contract keeps no state, and isValidSignature compares the recovered address with address(this) only (line 67); a signature by another key returns 0xffffffff.
- Ruled out: a signed batch: the opData mode reverts for any non-empty opData (ERC7821.sol line 190); the try mode checks the caller first (line 44).
- Ruled out: breaks-by-itself: the recovery passes gas() to the precompile, no fixed gas amount; the dossier lists no replays for this code.
- Ruled out: unused address: a live EOA holding 1.54 ETH whose self-sent batches ran in the 90 days to the block, the latest on 2026-11-17.
- Ruled out: copies: the study counts 11 accounts on this logic; this one is the richest of them in the study's data ($2,784 of $6,165). EIP-7702 accounts get no copy rows.
- Ruled out: whose: the logic's notes say a bot's EOA delegates to it, and this account sends batches to itself, so its money is that operator's own; who runs it is not shown.
- Ruled out: consistency: findings/batchexecutor-4532ff3d-7702-own-key-only.md is another contract named BatchExecutor (0x4532ff3d797538859a82e301c634b44a1e90aa87, another code family); no other card names 0xbeef1d6cf4f7bd10c1f2cd45864a7ce53888beef.
- Ruled out: old card: filed LOW with impact liveness; an own-key notice is INFORMATIONAL and, with no exit but the account's own transactions, funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 11 -> 10, every account on the delegate at block 26,438,999 (#3670).

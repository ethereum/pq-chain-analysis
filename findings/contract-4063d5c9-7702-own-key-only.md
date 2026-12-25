---
id: contract-4063d5c9-7702-own-key-only
format: 2
title: This account's signatures stop counting if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account's key holder gives it real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4063d5c96f0bfd70a7cd54edc5af8d0fa9aeb822'
  code: decompiled
  code_url: code/0x1e9facf34cf4714fddf51f7954e48d5f9aa3243d530d5585ddaab30c6dc736ee.sol
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x4063d5c96f0bfd70a7cd54edc5af8d0fa9aeb822'
  is: delegation
  target: '0xa25230ed5172346a9b9e00b13ce3f860d661a127'
  says: the account holds an EIP-7702 delegation to the delegate code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc1271
  selector: '0xa25230ed5172346a9b9e00b13ce3f860d661a127'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate code has the ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xa25230ed5172346a9b9e00b13ce3f860d661a127'
  has: 60015afa15
  says: the delegate code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: self-compare
  bytecode: '0xa25230ed5172346a9b9e00b13ce3f860d661a127'
  has: 159081611cf2575b5015611ce2576020630b135d3f60e11b5b6040516001600160e01b03199091168152f35b60206001600160e01b0319611ccf565b6001600160a01b03163014
  says: isValidSignature returns 0x1626ba7e only when the recovered address equals ADDRESS, else 0xffffffff
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-tx
  tx: '0x3aed852c1b0e381e8f49b41e424a61348ceb0733a00bd2e512c79d81ed933f24'
  to: '0x4063d5c96f0bfd70a7cd54edc5af8d0fa9aeb822'
  ok: true
  says: the account's own type-4 transaction to itself succeeded
  for:
  - evidence-2
  - whose
- id: nonce
  nonce: '0x4063d5c96f0bfd70a7cd54edc5af8d0fa9aeb822'
  is: 4
  says: the account has sent four transactions
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4063d5c96f0bfd70a7cd54edc5af8d0fa9aeb822'
  is: 9018274293000
  says: the account holds 0.000009 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-4063d5c9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EOA that set its own EIP-7702 delegation (type-4 tx 0x3aed sent to itself) to unverified logic
    whose isValidSignature accepts only a signature recovering to the account itself (a junk signature returns 0xffffffff),
    with no stored key; every fund-moving function needs the account''s own call. Re-rated LOW to INFORMATIONAL,
    PQ-20, impact funds-locked as the pattern requires for an account holding value (0.000009 ETH; the lock comes
    from EIP-3607). Candidate on bytecode. The other 1,177 accounts on this code are their own rows. Refuter agrees;
    no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegate isValidSignature accepts only a recovery to the account itself; delegation and holdings read; checks re-run ok"
  claims: "e3852c63d8d0564621bf3d01a26818e7dc0759c94434f0b60da088981c2d76bc"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate code returns the ERC-1271 magic value only when the recovered address equals the account's own address. All 7 checks re-ran ok on the node at block 26,438,999."
  claims: "dae5f55ef47dd8f86685dcceca6772869d0417ce4d29e04017181d45b00d8c2a"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (7 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "1491cfd9a764a1721ffafedc65765815fe6c27fe35a2318fa7dffecfa0fdfdda"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "d54d23ce5c3befbcb1cbe178e5edb63561eae22962cb35d7b83ea5214238347f"
related: []
---

## What happens

This account delegates to code that answers other contracts' signature checks (ERC-1271) only when the signature recovers to the account itself. As an EIP-7702 delegation it keeps working; if the account takes this logic as real code, its signatures stop counting.

## Evidence

- The [delegate code](https://etherscan.io/address/0xa25230ed5172346a9b9e00b13ce3f860d661a127#code) returns the ERC-1271 magic value only when the recovered address equals the account's own address.
- The account [set its delegation](https://etherscan.io/tx/0x3aed852c1b0e381e8f49b41e424a61348ceb0733a00bd2e512c79d81ed933f24) in a transaction it sent to itself.

## Reviewer notes

### Mechanism

The address holds an EIP-7702 delegation to 0xa25230ed…a127 (unverified, 12,858 bytes). Its isValidSignature(bytes32,bytes) handler (selector 0x1626ba7e, entry 0x1c70) takes a 65-byte signature, splits r, s, v (0x23e2) and runs an OpenZeppelin-style tryRecover (0x2fe7): it rejects high s, calls precompile 0x01 with all remaining gas (PUSH1 0x01 GAS STATICCALL at 0x3034) and treats a zero result as an error. The handler then compares the recovered address with ADDRESS (0x1cf2-0x1cfd) and returns 0x1626ba7e on a match, else 0xffffffff. No storage is read on that path, so no stored key stands beside the account's own. As a delegation the account still recovers under EIP-8151. If the account took this logic as real code, the recovery of its own address would return nothing and every ERC-1271 answer would be a refusal. The other functions do not recover signatures: four are gated 'self only' (the caller must be the account), the rest are flash-loan and swap callbacks gated on Spark, Morpho, Balancer V3, Uniswap V4 PoolManager or the Uniswap V3 pool. The account holds 0.000009 ETH and no priced tokens; with real code it could not send its own transactions (EIP-3607), which is why the impact is funds-locked under the pattern's rule.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: erc1271: this code is itself the ERC-1271 answer; it asks no other signer and holds no second key (the path reads no storage).
- Ruled out: unused-implementation: the row is the account, not the implementation; it set the delegation itself and has nonce 4 at the block.
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas (GAS before STATICCALL), so the higher price does not break it; the dossier lists no replays and no recoveries in the trace window.
- Ruled out: direct-path: the self-only functions act by the account's own transactions, not by signature; they do not replace the ERC-1271 answer other contracts ask for.
- Ruled out: copies: 1,177 accounts delegate to the same code; each is its own row and its state is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 1,177 -> 1, every account on the delegate at block 26,438,999 (#3670).

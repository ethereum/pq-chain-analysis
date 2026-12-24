---
id: contract-49ffac6c-7702-own-key-only
format: 2
title: Account's delegate trading logic accepts only its own key if made real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account swaps its delegation for this logic as real code; until then nothing changes.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49ffac6cfa7d332576c678f673d3f88cea6a2b09'
  code: bytecode
  code_url: https://etherscan.io/address/0x49ffac6cfa7d332576c678f673d3f88cea6a2b09#code
  copies: 1
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the delegation, or move to account logic with another signing key, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x49ffac6cfa7d332576c678f673d3f88cea6a2b09'
  is: delegation
  target: '0xe3eba82b651e2b3812cde35e0462451b1afe5a43'
  says: the account delegates to this code
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: selfcmp
  bytecode: '0xe3eba82b651e2b3812cde35e0462451b1afe5a43'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461112e57
  says: the recovered address must equal the address the code runs at, else the code reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xe3eba82b651e2b3812cde35e0462451b1afe5a43'
  has: 496e76616c69645369676e6572
  says: the revert reason is InvalidSigner
  for:
  - evidence-1
- id: ethmsg
  bytecode: '0xe3eba82b651e2b3812cde35e0462451b1afe5a43'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash is wrapped as an Ethereum signed message before recovery
  for:
  - what
- id: entry
  bytecode: '0xe3eba82b651e2b3812cde35e0462451b1afe5a43'
  has: 610953838383610ef9565b61098957
  says: the batch path calls the signature check and reverts when it fails
  for:
  - evidence-1
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x49ffac6cfa7d332576c678f673d3f88cea6a2b09'
  is: 3319224315890579
  says: the account holds 0.0033 ETH
  for:
  - evidence-2
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49ffac6c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-20: an EIP-7702 trading account whose batch runs only on the account''s
    own signature. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegate 0xe3eba82b bytecode reverts InvalidSigner unless the recovered address equals ADDRESS (selfcmp at 0x10c1), and batch 0xf58b8f78 always runs that check; deleg and balance pass"
  claims: "a4fa933c2a7b585fb3f1119196b7edf9abd981d2aa606839ebd595c5edabd2a6"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate code reverts with InvalidSigner unless the recovered signer is the account's own address. All 6 checks re-ran ok on the node at block 26,438,999."
  claims: "e93cb57c4c69384f3f90dccba5b21ed2fae3f8311bea7d46342ce1a28325c107"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "3d4418a688b2f06a38273f02f31f7acfa8038d8048fc9f2d9a78437c7e8d02ba"
related: []
---

## What happens

This account's delegate code runs a batch of calls only with a signature that recovers to the account's own address. As a delegation it keeps working; taken as real code, that signature stops counting and what the account holds is locked.

## Evidence

- The [delegate code](https://etherscan.io/address/0xe3eba82b651e2b3812cde35e0462451b1afe5a43#code) reverts with InvalidSigner unless the recovered signer is the account's own address.
- The [account](https://etherscan.io/address/0x49ffac6cfa7d332576c678f673d3f88cea6a2b09) delegates to that code and holds about 0.0033 ETH.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to 0xe3eba82b (unverified, read from bytecode). The batch function (selector 0xf58b8f78) always runs the signature check (0x0948 calls 0x0ef9; on false it reverts InvalidSignature 0x8baa579f), with no branch for a call from the account itself. The check requires the calls hash to match (InvalidCallsHash), the deadline not to have passed (DeadlineExpired), builds a typed hash, wraps it as an eth-signed message, recovers it through the precompile with all gas (0x2d80 GAS STATICCALL), and requires the recovered address to equal ADDRESS (0x10c1-0x10f3), else reverts InvalidSigner; then it marks the signature used in a mapping. The other entry points are swap callbacks that check the calling pool, and a function the decompiler reads as pure. No stored key or ERC-1271 path stands beside the self comparison.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: a stored second key: the recovered address is compared only with ADDRESS (one occurrence).
- Ruled out: a gas amount fixed in code: the precompile call forwards all gas.
- Ruled out: the one other account delegating to the same code: it is its own row; this card is this account's state alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).

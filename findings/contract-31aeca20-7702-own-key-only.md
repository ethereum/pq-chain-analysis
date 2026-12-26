---
id: contract-31aeca20-7702-own-key-only
format: 2
title: Account's instruction logic would refuse its own key once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account itself moves to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31aeca202ed174a8784394cbaf9dc9344e9433d4'
  code: decompiled
  code_url: code/0x6fca71b33c16273f9a9247f3bbce47b75913ebcdd4ffe6378225615635db925a.sol
  copies: 5
  family: '0xee99e85b3ea6fc14fc13e8eb5f40ec990aa05f593c24d446ac3a7ba9ae18f325'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: delegated
  code: '0x31aeca202ed174a8784394cbaf9dc9344e9433d4'
  is: delegation
  target: '0xa16681c983e7230f910fcfafae6e6c0aa7048530'
  says: the account holds an EIP-7702 delegation to the instruction logic
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: auth-tx
  tx: '0x8c3e3151a7106821d792c2968cf7c4e192b6faae6cc93c6beaff86b58ee2a317'
  to: '0xccc88a9d1b4ed6b0eaba998850414b24f1c315be'
  ok: true
  says: a relayed transaction carrying the account's own EIP-7702 authorisation succeeded
  for:
  - whose
- id: relay-only
  bytecode: '0xa16681c983e7230f910fcfafae6e6c0aa7048530'
  has: 53d3bfc0d6b9e590756e1681b378e92f4ff4856c6001600160a01b0316330361092457
  says: executing an instruction reverts unless the caller is the relay 0x53d3bfc0 (CALLER SUB JUMPI)
  for:
  - what
- id: self-activate
  bytecode: '0xa16681c983e7230f910fcfafae6e6c0aa7048530'
  has: 306001600160a01b0390911603610846
  says: starting an instruction requires the recovered signer to equal the address the code runs at (ADDRESS SUB,
    else revert)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-cancel
  bytecode: '0xa16681c983e7230f910fcfafae6e6c0aa7048530'
  has: 306001600160a01b0390911603610286
  says: cancelling an instruction requires the recovered signer to equal the address the code runs at
  for:
  - action
  - evidence-1
  - what
- id: self-1271
  bytecode: '0xa16681c983e7230f910fcfafae6e6c0aa7048530'
  has: 6001600160a01b031630036109d057
  says: isValidSignature returns the magic value only when the recovered signer is the account itself
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x31aeca202ed174a8784394cbaf9dc9344e9433d4'
  is: '0'
  says: the account holds no ETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x31aeca202ed174a8784394cbaf9dc9344e9433d4'
  is: '0'
  says: the account holds no USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31aeca20, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account whose unverified logic (0xa16681c9) accepts only the account''s own signature
    to start or cancel an automated instruction and for isValidSignature; nothing breaks while delegated: migration
    notice, INFORMATIONAL (PQ-20), impact liveness (it holds nothing), down from the study''s LOW. Bytecode evidence,
    a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegate 0xa16681c9 gates execute and cancel on CALLER == relay 0x53d3bfc0 and both on recovered == ADDRESS, as is isValidSignature; account delegates to it and holds 0 ETH and 0 USDC"
  claims: "db9d3e398ff3d64a08a6db54b5f0f552b40d07b7d08356dfe2e65c4cc3a5b06f"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account delegates to logic that compares the recovered signer with its own address. All 8 checks re-ran ok on the node at block 26,438,999."
  claims: "2068bb33452c2987f66c93c58ec7837c8b802dd9adbd178ba70bf8ba97a55606"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 5, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "11e428dd745a47572de1f4dea028451d62644a94c2dce7c1b717ffb5d2b7efd9"
related: []
---

## What happens

This account delegates to logic that starts or cancels its automated instructions, sent by one relay, only when the account's own key signs. An EIP-7702 delegation keeps working. With real code its signatures would stop counting. It holds no ETH or USDC.

## Evidence

- The [account](https://etherscan.io/address/0x31aeca202ed174a8784394cbaf9dc9344e9433d4) delegates to [logic](https://etherscan.io/address/0xa16681c983e7230f910fcfafae6e6c0aa7048530#code) that compares the recovered signer with its own address.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0xa16681c9 (unverified). Selectors 0x33736e60 (execute an instruction) and 0x5d6ff100 (cancel one) revert unless CALLER is the immutable relay 0x53d3bfc0 and the instruction's chain id is this chain. Execute reads the instruction's state from the registry 0x818b6a98; when it is not yet active it builds an EIP-712 hash, recovers the signer (compact signature, STATICCALL to 0x01 forwarding GAS) and requires it to equal ADDRESS (0x7a0, error 0x8baa579f), then marks it in the registry and DELEGATECALLs the instruction's action. Cancel recovers the same way and requires ADDRESS (0x1e8) before calling the registry. isValidSignature (0x1626ba7e) returns the magic value only when the recovered signer is ADDRESS (0x9ad). No stored key, owner or self-call path exists. If the account took this logic as real code, EIP-8151 would return nothing for its own signature, so it could not start or cancel instructions or sign for other contracts, and EIP-3607 stops it from sending transactions. An instruction already active runs again without a new signature, so after such a move it could no longer be cancelled.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 accounts delegate to this code.
- Ruled out: a fixed gas amount: both recoveries forward GAS (bytecode 60015afa), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an ERC-1271 or second-key path: the dispatcher has only 0x01ffc9a7, 0x116191b6, 0x1626ba7e, 0x33736e60, 0x3644e515, 0x5d6ff100 and 0xce0dafae, and every signature path compares with ADDRESS.
- Ruled out: funds at stake: the account holds 0 ETH, 0 USDC and 0 aEthUSDC at the block; impact is liveness.
- Ruled out: the only call in 90 days (0x8c3e3151..., block 26,165,295) is the relayed type-4 transaction that set this delegation; it is cited only for the account's own authorisation.
- Ruled out: other copies: the family has 6 addresses; this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 6 -> 5, every account on the delegate at block 26,438,999 (#3670).

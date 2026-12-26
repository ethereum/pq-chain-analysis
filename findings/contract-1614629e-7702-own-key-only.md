---
id: contract-1614629e-7702-own-key-only
format: 2
title: Account's funds lock if it takes this delegate logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the holder takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1614629e72db308e6243171e17dfe5a25992faef'
  code: decompiled
  code_url: code/0xf87f3413e9d39f7b298e84d4fa9c43c69f4d7f2a7b2e15d3f8f3f5171b48dcfa.sol
  copies: 3
  family: '0xbcf23ccc220ea53b289e008241cfa28e40cf90e98f54b5f8dd73f3322f428c44'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic that accepts another key, before this account takes
  real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x1614629e72db308e6243171e17dfe5a25992faef'
  is: delegation
  target: '0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861'
  says: the account's code is an EIP-7702 delegation to the 4,147-byte transfer logic
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x1614629e72db308e6243171e17dfe5a25992faef'
  is: 46
  says: 'the account has sent 46 transactions: an EOA in use'
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1614629e72db308e6243171e17dfe5a25992faef'
  is: '99967000000'
  says: the account holds 0.000000099967 ETH
  for:
  - evidence-2
- id: logic
  code: '0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861'
  is: contract
  bytes: 4147
  says: the delegate is 4,147 bytes of deployed, unverified code
  for:
  - evidence-1
- id: selfcheck
  bytecode: '0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861'
  has: '0x6001600160a01b0381163014'
  says: the recovered address is masked and compared with the address the code runs at
  for:
  - action
  - evidence-1
  - what
- id: selferr
  bytecode: '0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861'
  has: '0x62a624d160e3'
  says: a failed own-address comparison reverts with custom error 0x05312688
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic answers no final ERC-1271 request
  for:
  - action
  - what
- id: no1271old
  selector: '0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the logic answers no legacy ERC-1271 request either
  for:
  - what
- id: counter
  call: '0x1614629e72db308e6243171e17dfe5a25992faef'
  data: '0x9ba28d2f0000000000000000000000001614629e72db308e6243171e17dfe5a25992faef'
  is: '0x000000000000000000000000000000000000000000000000000000000000002e'
  says: the per-account counter the logic reads and bumps stands at 46
  for:
  - notes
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
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1614629e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as an INFORMATIONAL migration notice. The account 0x1614…faef delegates to 4,147 bytes of transfer
    logic that accepts only signatures recovering to the account itself (masked ADDRESS;EQ at two sites, revert
    0x05312688) and answers no ERC-1271 request; under EIP-8151 an account with real code recovers nothing and EIP-3607
    stops its sending, so its 99,967,000,000 wei would lock if the holder took this logic as real code. My refuter
    agreed after 13 checks at block 26438999 and added two live eth_calls: the signed ETH path with guards passed
    reverts 0x05312688 on a zeroed signature, and the batch executor runs its sub-calls unsigned with a literal
    0 value, so no unauthenticated path can move the account''s ETH. Row 12 of the lane: held for the lead''s sample
    per the issue body, not filed in batch 1.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 23-byte delegation, masked self-compare with revert 0x05312688, both ERC-1271 selectors absent, counter at 46; live eth_calls confirm no unsigned path moves the ETH."
  claims: "8eb959ec07ce76c37be68c63d96a4fe58a30587aa806161b382d47d48d4ee8ff"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading: corrected the digest note: the code builds an EIP-712 digest itself (struct hash over the call's fields, domain over CHAINID and the account's address, 0x1901 prefix), so the signature binds the arguments and is not a caller-supplied digest; own-key compare holds. All 11 checks re-ran ok on the node at block 26,438,999."
  claims: "86a313cf08af95823714e256e607ceed00e6c9e4388bb72365c47f7865a6358f"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading: corrected the digest note: the code builds an EIP-712 digest itself (struct hash over the call's fields, domain over CHAINID and the account's address, 0x1901 prefix), so the signature binds the arguments and is not a caller-supplied digest; own-key compare holds. All 11 checks re-ran ok on the node at block 26,438,999."
  claims: "42ba01b2e5c885c2174e84e0674b79a5d19168c9d81b55c3688b90368df50cd9"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (9 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Its two open questions (key holder, earlier delegate) stay open and do not bear on impact."
  claims: "2bdcd9d5e8d33eb28c7f51cedc4fb309a709a5fc7f27ad00589b9f9213cbee82"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "435c82a9e5b33cb663e046dbd77eb3b35b1faee70ec7cc9e7ca937434fee9b25"
related: []
---

## What happens

This account runs its transfer logic through an EIP-7702 delegation, which keeps working. Its signed transfers run only when the signature recovers to the account itself; it answers no ERC-1271 request. Taken as real code, the signature stops verifying and the account cannot send: its funds lock.

## Evidence

- The [delegate code](https://etherscan.io/address/0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861#code) recovers each signature and accepts it only when it returns the account's own address, reverting otherwise.
- The [account](https://etherscan.io/address/0x1614629e72db308e6243171e17dfe5a25992faef) delegates to it, has sent 46 transactions, and holds 0.000000099967 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 4,147 bytes of unverified transfer logic. Two functions move assets out: one sends ether to a given address and amount, the other calls a token with transfer(address,uint256) after a deadline check. Both run the same guard: the per-account counter (the code's only storage, at 46) must not already equal the given nonce plus one; then a 65-byte signature is recovered with all gas forwarded and must return the code's own address, or the call reverts with custom error 0x05312688; only then is the counter bumped and the movement made. The code builds the digest itself: an EIP-712 struct hash over the call's fields, a domain separator over CHAINID and ADDRESS, and the 0x1901 prefix. Three more selectors are wrappers that repack the arguments and call a calldata-given target with the signed selectors and zero value, so the check still happens at the target account. No caller check exists, both ERC-1271 selectors are absent, and the only value-bearing call is the signed ether transfer. Under the change the delegation still recovers. If the account took this logic as real code, its own signature would recover nothing and EIP-3607 would stop its sending: its ether sits behind a check that can no longer pass.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: an ERC-1271 route for a key with code: both ERC-1271 selectors are absent; the dispatcher holds six selectors, accepts plain ether, and reverts on an unknown selector.
- Ruled out: a stored signer beside the account's key: the only storage is the per-account counter mapping; both reads guard the check and both writes follow it.
- Ruled out: fixed-gas-recovery: both recovery staticcalls push the GAS opcode, not a constant, so no fixed 3,000-gas call fails.
- Ruled out: a break by itself: a delegation still recovers under the change, and the dossier lists no replay of this account, so nothing fails on activation day.
- Ruled out: an unsigned exit: the wrappers forward zero value; the only value-bearing call follows the own-address check.
- Ruled out: wrong code: the dossier's example transaction is a failed EIP-7702 delegation from another sender naming a different delegate; not cited here.
- Ruled out: copies: three other addresses run this code (the study prices the four at about $96); each is its own row; this address holds dust.
- Ruled out: a caller-supplied digest: the code builds it itself (pc 0xa24, 0xa9c, 0xb45).

### Questions

- Who holds the account's key is not shown by the code or the chain; the action addresses the holder.
- Whether the study's recorded recoveries ran under this delegate or the earlier one the example transaction names needs traces; the counter does not settle it.

### History

- 2026-11-19: reported.
- 2026-12-11: reviewed again; checks re-run.
- 2026-12-20: impact liveness (#3895).
- 2026-12-24: copies 4 -> 3 (#3670).

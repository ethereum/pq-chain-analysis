---
id: tokencollectdelegate7702-01335ff3-7702-own-key-only
format: 2
title: TokenCollectDelegate7702 account's signatures stop if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01335ff366d423610ad3eb758a115953ce716ecd'
  name: TokenCollectDelegate7702
  code: verified
  code_url: https://etherscan.io/address/0xd6ec33a4a523faddfb8217eeaa7c191f8494d4d3#code
  copies: 3
  family: '0xf3098d7e8424b79000a96d4e4becdd43e4a6b3949477d2a1f6cd3b628eb94def'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x01335ff366d423610ad3eb758a115953ce716ecd'
  is: delegation
  target: '0xd6ec33a4a523faddfb8217eeaa7c191f8494d4d3'
  says: the account's code is an EIP-7702 delegation to 0xd6ec33a4a523faddfb8217eeaa7c191f8494d4d3
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x01335ff366d423610ad3eb758a115953ce716ecd'
  is: 6
  says: the account's nonce is 6
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x01335ff366d423610ad3eb758a115953ce716ecd'
  is: '548085909000'
  says: the account holds 548,085,909,000 wei of ETH
  for:
  - evidence-2
  - what
- id: name
  source: '0xd6ec33a4a523faddfb8217eeaa7c191f8494d4d3'
  file: contracts/TokenCollectDelegate7702.sol
  line: 37
  has: contract TokenCollectDelegate7702 {
  says: the verified logic is TokenCollectDelegate7702
  for:
  - name
  - what
- id: rec
  source: '0xd6ec33a4a523faddfb8217eeaa7c191f8494d4d3'
  file: contracts/TokenCollectDelegate7702.sol
  line: 157
  has: address recovered = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: own
  source: '0xd6ec33a4a523faddfb8217eeaa7c191f8494d4d3'
  file: contracts/TokenCollectDelegate7702.sol
  line: 98
  has: if (signer != address(this)) {
  says: collectErc20 reverts unless the recovered signer is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: xfer
  source: '0xd6ec33a4a523faddfb8217eeaa7c191f8494d4d3'
  file: contracts/TokenCollectDelegate7702.sol
  line: 104
  has: IERC20(intent.token).safeTransfer(intent.destination, intent.amount);
  says: collectErc20 then transfers the token to the intent's destination
  for:
  - evidence-1
  - what
- id: guards
  source: '0xd6ec33a4a523faddfb8217eeaa7c191f8494d4d3'
  file: contracts/TokenCollectDelegate7702.sol
  lines:
  - 76
  - 107
  has: function collectErc20(CollectIntent calldata intent, bytes calldata signature) external {
  says: collectErc20 is external and its checks are on the intent and signature only
  for:
  - what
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
- who: r-01335ff3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: the account holds 548,085,909,000 wei of ETH, so per patterns.md PQ-20 (owner, 2026-12-07)
    impact should be funds-locked, not liveness (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-20) candidate: 7702 account delegated to TokenCollectDelegate7702, which accepts
    only the account''s own ECDSA key; impact funds-locked as the account holds ETH. Refuter''s one objection (impact)
    was fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e42bd543090127f8b1cfc7b352e1d6e821c4fcee287a34801741c9a8fccbc823"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (8 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Its open questions (unpriced tokens, last collect) stay open; a check showing an unpriced token would make it funds-locked."
  claims: "d6439468c516e6e9b2963d605dbddfe3556d215ecfff8e96e220d41902d51ce8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "544d2224af7d52cefece59b80164f0d70174e94031ee5fd4d5979ec67bbf5ef9"
related: []
---

## What happens

This account runs TokenCollectDelegate7702 through an EIP-7702 delegation, which keeps working. It sends the account's ERC-20 tokens on a signature by the account's own key; no pause or owner closes it. As real code its key would recover nothing and it could not send transactions, locking its ETH.

## Evidence

- [collectErc20](https://etherscan.io/address/0xd6ec33a4a523faddfb8217eeaa7c191f8494d4d3#code) recovers the signer with ecrecover and sends the tokens only if it is the account itself.
- The [account](https://etherscan.io/address/0x01335ff366d423610ad3eb758a115953ce716ecd) delegates to this logic, has nonce 6 and holds 548,085,909,000 wei of ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to TokenCollectDelegate7702 at 0xd6ec33a4a523faddfb8217eeaa7c191f8494d4d3 (verified; runtime code hash 0xa2994b4964f715aeab9b72946652aa15431a2f9f716037a3d4572a2dee31bac1 matches the dossier). collectErc20 (lines 76-107) checks the intent's token, destination, amount, chain id, deadline and nonce, hashes it with EIP-712 over address(this), recovers the signer with ecrecover (line 157, all remaining gas) and reverts unless the signer is address(this) (line 98); it then marks the nonce and transfers the token to the destination (line 104). Anyone may submit the call; the account's own key is the only signer it accepts. There is no owner, pause, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending transactions, so nothing it holds could move through this logic.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path: the source has none; the only comparison is with address(this) (line 98).
- Ruled out: breaks-by-itself: the recovery uses the Solidity ecrecover with all remaining gas (line 157), and the dossier lists no replay that fails.
- Ruled out: copies: the family has 4 addresses; this card covers this account only.

### Questions

- Which unpriced ERC-20 tokens, if any, does the account hold at block 26,438,999? Only ETH and the priced tokens were read.
- When did the account last use collectErc20 (its Collected events)? The dossier shows no call in the 90 days to the block, which no check here re-reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 4 -> 3, every account on the delegate at block 26,438,999 (#3670).

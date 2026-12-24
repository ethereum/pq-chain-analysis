---
id: batchcallandsponsor-fd9c0900-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xfd9c0900f9c93c53f8957a8594f95909be5616a4'
  name: BatchCallAndSponsor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x2a17a9ef6854697aefee2f550238894f010de045#code
  proxy_of: null
  copies: 40
  family: '0x847ce3a3ca290f7aafd8a1420c76faca85870214880cf83039c381c9eeb835ca'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xfd9c0900f9c93c53f8957a8594f95909be5616a4'
  is: delegation
  target: '0x2a17a9ef6854697aefee2f550238894f010de045'
  says: the account's code is an EIP-7702 delegation to 0x2a17a9ef
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xfd9c0900f9c93c53f8957a8594f95909be5616a4'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfd9c0900f9c93c53f8957a8594f95909be5616a4'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0x2a17a9ef6854697aefee2f550238894f010de045'
  file: BatchCallAndSponsor.sol
  has: contract BatchCallAndSponsor is IERC1271 {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
  line: 24
- id: rec
  source: '0x2a17a9ef6854697aefee2f550238894f010de045'
  file: BatchCallAndSponsor.sol
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
  line: 67
- id: own
  source: '0x2a17a9ef6854697aefee2f550238894f010de045'
  file: BatchCallAndSponsor.sol
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 68
- id: self
  source: '0x2a17a9ef6854697aefee2f550238894f010de045'
  file: BatchCallAndSponsor.sol
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch is closed to callers other than the account
  for:
  - evidence-2
  - what
  line: 80
- id: erc1271
  source: '0x2a17a9ef6854697aefee2f550238894f010de045'
  file: BatchCallAndSponsor.sol
  has: if (signer == address(this)) {
  says: the ERC-1271 answer is yes only for a signature by the account itself
  for:
  - evidence-2
  - what
  line: 130
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: nonce90
  nonce: '0xfd9c0900f9c93c53f8957a8594f95909be5616a4'
  is: 0
  at: 25942000
  says: the account's nonce was 0 at the start of the 90 days to the block
  for:
  - notes
- id: nonce90b
  nonce: '0xfd9c0900f9c93c53f8957a8594f95909be5616a4'
  is: 1
  says: its nonce is 1 at the block, so it sent in the 90 days
  for:
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed execute (lines 67-68), self-only execute (line 80) and isValidSignature (line 130) all accept only address(this); holds 0 ETH as stated"
  claims: "a7774a30bb054c74e511383be9ace2bad02bb207c772aa8d65ad88d16d40bfd3"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x2a17a9ef6854697aefee2f550238894f010de045#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0x2a17a9ef6854697aefee2f550238894f010de045#code) runs only when the account calls itself, and its ERC-1271 answer accepts only the account's own key.
- The [account](https://etherscan.io/address/0xfd9c0900f9c93c53f8957a8594f95909be5616a4) delegates to this logic, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x2a17a9ef6854697aefee2f550238894f010de045 (verified). execute(calls, signature) hashes the calls with the account's nonce and requires ECDSA.recover of the result to equal address(this) (lines 67-68). execute(calls) (line 80) requires msg.sender == address(this): the account's own transaction. isValidSignature also compares with address(this) only. No stored key, owner or module stands beside the own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 8 new accounts delegating to 0x2a17a9ef6854697aefee2f550238894f010de045; type-4 authorizations since 2026-10-20 show 11 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: the logic keeps only a nonce and compares the recovered address with address(this) only.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA forwards all gas to the precompile.
- Ruled out (#722): an idle address: its nonce went from 0 at block 25,942,000 to 1 at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 3 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): both execute paths and isValidSignature need address(this); nonce 0 to 1 in the 90 days.
- 2026-12-24: copies 8 -> 40, every account on the delegate at block 26,590,000 (#3670).

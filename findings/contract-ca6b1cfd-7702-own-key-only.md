---
id: contract-ca6b1cfd-7702-own-key-only
format: 2
title: SimpleCustodySponsorV2 account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca6b1cfd3757ff4fde506f90f9488f5ffc73b5fd'
  code: verified
  code_url: https://etherscan.io/address/0xe73d866b2acc6f93476a722ad2d26c89104d360b#code
  copies: 354
  family: '0x83b1dda1da5e683041745f53f8198918297b2a9dd1defe53759c0779be679646'
value:
  usd: 415
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the funds or switch to logic with another key, before this account
  takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xca6b1cfd3757ff4fde506f90f9488f5ffc73b5fd'
  is: delegation
  target: '0xe73d866b2acc6f93476a722ad2d26c89104d360b'
  says: the account's code is an EIP-7702 delegation to SimpleCustodySponsorV2
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xca6b1cfd3757ff4fde506f90f9488f5ffc73b5fd'
  is: '227666173101431330'
  says: the account holds about 0.228 ETH
  for:
  - evidence-3
  - what
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xca6b1cfd3757ff4fde506f90f9488f5ffc73b5fd'
  is: '4400000'
  says: the account holds 4.4 USDT
  for:
  - evidence-3
  - what
- id: name
  source: '0xe73d866b2acc6f93476a722ad2d26c89104d360b'
  file: contracts/SimpleCustodySponsorV2.sol
  line: 12
  has: contract SimpleCustodySponsorV2 is ISimpleCustodySponsorV2 {
  says: the verified logic is SimpleCustodySponsorV2
  for:
  - what
- id: own
  source: '0xe73d866b2acc6f93476a722ad2d26c89104d360b'
  file: contracts/SimpleCustodySponsorV2.sol
  lines:
  - 98
  - 99
  has: require(recovered == address(this), "Invalid signature");
  says: a batch signature is valid only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0xe73d866b2acc6f93476a722ad2d26c89104d360b'
  file: contracts/SimpleCustodySponsorV2.sol
  lines:
  - 52
  - 57
  has: _verifySignature(calls, txId, deadline, signature);
  says: execute checks that signature before it runs the calls
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xe73d866b2acc6f93476a722ad2d26c89104d360b'
  file: contracts/SimpleCustodySponsorV2.sol
  line: 106
  has: if (MessageHashUtils.toEthSignedMessageHash(hash).recover(signature) == address(this)) {
  says: the ERC-1271 answer uses the same own-key check
  for:
  - evidence-1
  - what
- id: usetx
  tx: '0x6897482e5223f7b565a34d2581f6017ac127bd6285f61b8ff59953f3e33b0f1b'
  to: '0xca6b1cfd3757ff4fde506f90f9488f5ffc73b5fd'
  ok: true
  says: a sponsored transaction to this account succeeded
  for:
  - evidence-2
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
- who: r-ca6b1cfd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-20), impact funds-locked. The account delegates by
    EIP-7702 to SimpleCustodySponsorV2, which runs a batch or answers ERC-1271 only when ECDSA recovers the account
    itself (lines 52, 98-99, 106); taken as real code, that logic would lock its 0.228 ETH and 4.4 USDT. Who holds
    the key is not shown on chain, so the action names no holder. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SimpleCustodySponsorV2 execute and isValidSignature (lines 52, 98-99, 106) accept only signatures recovering address(this); node shows the 7702 delegation, 0.228 ETH and 4.4 USDT"
  claims: "b903a1aceb8a4c11475e5d08ca5146c5875ae14428ccc66d89ca0e5596f6855a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 354, the accounts on the delegate at block 26,590,000, each read on the node and in its list. Judgment unchanged."
  claims: "25108faa54930ccc3a42111784a8d4fb03093ce59b2f86ffc93ac277b3f52fbd"
related: []
---

## What happens

This account runs SimpleCustodySponsorV2 by an EIP-7702 delegation, which keeps working. It runs a batch of calls, or answers ERC-1271, only if the signature recovers the account itself. As real code its key would recover nothing and it could not send transactions, locking its ETH and tokens.

## Evidence

- The [verified logic](https://etherscan.io/address/0xe73d866b2acc6f93476a722ad2d26c89104d360b#code) runs a batch and answers ERC-1271 only when ECDSA recovers the account itself.
- A [transaction](https://etherscan.io/tx/0x6897482e5223f7b565a34d2581f6017ac127bd6285f61b8ff59953f3e33b0f1b) to this account succeeded, so the account is in use.
- The [account](https://etherscan.io/address/0xca6b1cfd3757ff4fde506f90f9488f5ffc73b5fd) delegates to this logic and holds about 0.228 ETH and 4.4 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to SimpleCustodySponsorV2 0xe73d866b2acc6f93476a722ad2d26c89104d360b (verified, no owner or storage key). execute (lines 40-64) is open to any caller (a sponsor pays the gas), checks batch size, deadline and an unused txId, then _verifySignature (lines 69-100) hashes chainid, address(this), txId, deadline and the calls, and requires ECDSA.recover of the eth-signed hash to equal address(this) (lines 98-99) before it runs the calls. isValidSignature (lines 105-110) uses the same own-key comparison. No owner, stored key or module stands beside the own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, no batch could run, and EIP-3607 would stop it sending transactions, so its ETH and USDT would stay.

### Checks

- Header facts: this address alone, at block 26,438,999; 354 accounts delegate to this code at block 26,590,000.
- Ruled out: another key or ERC-1271 path: _verifySignature and isValidSignature compare the recovered address with address(this) only (lines 99, 106).
- Ruled out: a direct path without the signature: execute has no msg.sender branch (lines 40-52); the only other way to act is the account sending its own transaction, which EIP-3607 stops once it has real code.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA.recover calls the ecrecover builtin (ECDSA.sol line 148), which forwards all gas; the family's replay of a copy's batch (0xa2f21cc7…, account 0xcd4af643…) succeeds under EIP-8151.
- Ruled out: the 262 copies of this code are separate accounts, each its own holder; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 262 -> 354, every account on the delegate at block 26,590,000 (#3670).

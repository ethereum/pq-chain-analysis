---
id: contract-5b059fc0-7702-own-key-only
format: 2
title: 'AstraSponsoredTransfer account''s funds lock if it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x5b059fc03113d7ee39f4e74efcd757e1f7c0f8c3"
  name: AstraSponsoredTransferAccount
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xef7d34ddf09e454c72617a2fdfedd34bbba54a2e#code
  proxy_of:
  copies: 2
  family: '0xb6f489ff9a7eea74c2775e89c4cb7bec204d73d3a0361a5961a8a6303c96e327'
  upgradeable:
  admin:
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: bytecode
checks:
- id: deleg
  code: '0x5b059fc03113d7ee39f4e74efcd757e1f7c0f8c3'
  is: delegation
  target: '0xef7d34ddf09e454c72617a2fdfedd34bbba54a2e'
  says: 'the account''s code is an EIP-7702 delegation to AstraSponsoredTransferAccount'
  for:
  - what
  - evidence-3
  - justification
  - whose
- id: nonce
  nonce: '0x5b059fc03113d7ee39f4e74efcd757e1f7c0f8c3'
  is: 91
  says: 'the account''s transaction nonce is 91: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5b059fc03113d7ee39f4e74efcd757e1f7c0f8c3'
  is: '956994717931'
  says: the account holds 0.000000957 ETH
  for:
  - evidence-3
- id: name
  source: "0xc4a2f200f595cc4b1b0ee7713dc05d559af60b29"
  file: src/AstraSponsoredTransferAccount.sol
  line: 37
  has: 'contract AstraSponsoredTransferAccount {'
  says: the contract with the same code as the delegate is verified as AstraSponsoredTransferAccount
  for:
  - name
  - what
- id: own
  source: "0xc4a2f200f595cc4b1b0ee7713dc05d559af60b29"
  file: src/AstraSponsoredTransferAccount.sol
  line: 192
  has: 'if (_recover(_digest(op), signature) != address(this)) revert InvalidSignature();'
  says: a sponsored transfer runs only when the recovered signer is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: acct
  source: "0xc4a2f200f595cc4b1b0ee7713dc05d559af60b29"
  file: src/AstraSponsoredTransferAccount.sol
  line: 170
  has: 'if (op.account != address(this)) revert NotThisAccount();'
  says: the signed transfer must name the account itself
  for:
  - evidence-2
  - what
- id: exec
  source: "0xc4a2f200f595cc4b1b0ee7713dc05d559af60b29"
  file: src/AstraSponsoredTransferAccount.sol
  line: 175
  has: 'if (op.executor != address(0) && msg.sender != op.executor) revert NotAuthorizedExecutor();'
  says: the executor field only restricts which caller may submit
  for:
  - evidence-2
- id: entry
  source: "0xc4a2f200f595cc4b1b0ee7713dc05d559af60b29"
  file: src/AstraSponsoredTransferAccount.sol
  line: 159
  has: 'function sponsoredTransfer(SponsoredTransfer calldata op, bytes calldata signature) external {'
  says: sponsoredTransfer is the signed entry point
  for:
  - evidence-1
  - action
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: an account with real code cannot send transactions
  for:
  - what
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000ef7d34ddf09e454c72617a2fdfedd34bbba54a2e"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x2e740a3b9428e43dfc7a6bc6d177ee0cc6ecbc8509a7903c74fd7841356e3eb5"
  says: "the delegate's code hashes to this"
  for: [action, evidence-1, evidence-2, justification, name, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000c4a2f200f595cc4b1b0ee7713dc05d559af60b29"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x2e740a3b9428e43dfc7a6bc6d177ee0cc6ecbc8509a7903c74fd7841356e3eb5"
  says: "so does the code of the contract the source lines are read at"
  for: [action, evidence-1, evidence-2, justification, name, what]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sponsoredTransfer requires op.account and the recovered signer to equal address(this) (src/AstraSponsoredTransferAccount.sol:170,192); no owner, execute or ERC-1271 path"
  claims: "ebcefc4119731f7bbcb5c39128e5d70a14435249dcf660da568ee2b820134117"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sponsoredTransfer (line 159), the only function that moves funds, requires _recover(...) == address(this) (line 192); checks deleg and bal show the delegation and the ETH it holds"
  claims: "192c80c26bdc1039b1c335f6464c0eb31034f237804d73cd55d1fa06b25f1a4c"
related: []
---

## What happens

This account runs AstraSponsoredTransferAccount through an EIP-7702 delegation, which keeps working. A relayer submits token transfers, but each needs the account's own signature. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [logic](https://etherscan.io/address/0xc4a2f200f595cc4b1b0ee7713dc05d559af60b29#code) runs a sponsored transfer only when the signature recovers the account itself.
- The [transfer](https://etherscan.io/address/0xc4a2f200f595cc4b1b0ee7713dc05d559af60b29#code) must also name this account; the optional executor field only limits who may submit it.
- The [account](https://etherscan.io/address/0x5b059fc03113d7ee39f4e74efcd757e1f7c0f8c3) delegates to this logic, has nonce 91 and holds 0.000000957 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to AstraSponsoredTransferAccount 0xef7d34ddf09e454c72617a2fdfedd34bbba54a2e. sponsoredTransfer(op, signature) (line 159) requires op.account == address(this) (line 170), an optional executor as msg.sender (line 175), a deadline, and a signature over an EIP-712 digest whose domain is address(this); _recover checks length, low s and v, calls ecrecover and rejects zero (lines 330-350), and the result must equal address(this) (line 192). It then bumps a nonce in an ERC-7201 slot and makes two ERC-20 transfers. The other functions are empty receivers and views; there is no owner, stored key, execute or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds would lock. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- Etherscan shows source for the delegate 0xef7d34ddf09e454c72617a2fdfedd34bbba54a2e only as a Similar Match of 0xc4a2f200f595cc4b1b0ee7713dc05d559af60b29, which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xef7d34ddf09e454c72617a2fdfedd34bbba54a2e)
- the delegate 0xef7d34ddf09e454c72617a2fdfedd34bbba54a2e is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x5b059fc03113d7ee39f4e74efcd757e1f7c0f8c3: not verified
- value at block 26,650,000: 0.00 ETH + 2 priced tokens = $2
- Ruled out: another key or owner: the contract has none; its comments state no owner, no upgrade and no general execute, and the code matches.
- Ruled out: a fixed gas amount for the recovery: the ecrecover builtin is called with all gas.
- Copies: 2 accounts delegate to 0xef7d34ddf09e454c72617a2fdfedd34bbba54a2e at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; `copies` (2) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 2, every account on the delegate at block 26,650,000 (#3670).
- 2026-12-27: code facts corrected (#5760): the delegate has no verified source of its own on Ethereum. Nothing else changes.

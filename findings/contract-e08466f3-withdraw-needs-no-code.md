---
id: contract-e08466f3-withdraw-needs-no-code
format: 2
title: "Bettors who move their account to code cannot withdraw their balance"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a bettor moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xe08466f387421726c634d3ffab6b9ccf93b13f22"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe08466f387421726c634d3ffab6b9ccf93b13f22#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 203
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell bettors to withdraw their balance before they move their accounts to code."
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gate shown by caller-with-code and caller-code-override; the code has two ETH transfers: withdraw's to the caller (0x10fb) and a referral share to a stored referrer (0x3c77)."
  claims: "f922bec03e40c4ddbfbc7261c559ddcb8f57067157c2a64a9303f0190b813f2e"
related: []
checks:
- id: "name"
  call: "0xe08466f387421726c634d3ffab6b9ccf93b13f22"
  fn: "name()(string)"
  is: "Index Bet"
  says: "the contract answers the name Index Bet"
  for:
  - "notes"
- id: "gate-reason"
  bytecode: "0xe08466f387421726c634d3ffab6b9ccf93b13f22"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - "what"
  - "evidence-1"
- id: "withdraw-selector"
  bytecode: "0xe08466f387421726c634d3ffab6b9ccf93b13f22"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - "what"
  - "evidence-1"
- id: "contract-balance"
  call: "0xe08466f387421726c634d3ffab6b9ccf93b13f22"
  fn: "getBalance()(uint256)"
  is: 129852419300197430
  says: "the contract reports 0.1299 ETH held for bettors"
  for:
  - "evidence-2"
  - "whose"
  - "notes"
- id: "caller-without-code"
  call: "0xe08466f387421726c634d3ffab6b9ccf93b13f22"
  data: "0x3ccfd60b"
  from: "0x27664c9c88a516f6461c85fc40fad3ec30fcf3a9"
  is: "0x"
  says: "withdraw called from a bettor account without code succeeds"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "player-code"
  code: "0x27664c9c88a516f6461c85fc40fad3ec30fcf3a9"
  is: "empty"
  says: "the bettor's account has no code today"
  for:
  - "evidence-2"
- id: "player-nonce"
  nonce: "0x27664c9c88a516f6461c85fc40fad3ec30fcf3a9"
  is: 45
  says: "the bettor's key has sent transactions"
  for:
  - "notes"
- id: "caller-with-code"
  call: "0xe08466f387421726c634d3ffab6b9ccf93b13f22"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "weth-code"
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - "evidence-2"
- id: "caller-code-override"
  call: "0xe08466f387421726c634d3ffab6b9ccf93b13f22"
  data: "0x3ccfd60b"
  from: "0x27664c9c88a516f6461c85fc40fad3ec30fcf3a9"
  override:
    "0x27664c9c88a516f6461c85fc40fad3ec30fcf3a9":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the bettor's account has code"
  for:
  - "what"
  - "evidence-2"
  - "justification"
  - "action"
- id: "code-size"
  bytecode: "0xe08466f387421726c634d3ffab6b9ccf93b13f22"
  has: "5b50803b801561105c57"
  says: "the withdraw path reads the caller's code size and jumps on whether it is zero"
  for:
  - "what"
  - "evidence-1"
- id: "zero-balance-refused"
  call: "0xe08466f387421726c634d3ffab6b9ccf93b13f22"
  data: "0x3ccfd60b"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Sorry,your balance is 0."
  says: "withdraw reverts for an account with nothing to withdraw, so the bettor's success pays it"
  for:
  - "evidence-2"
---


## What happens

Index Bet is a betting game that keeps each bettor's balance and pays it only in withdraw, which refuses a caller that has code. A bettor whose account moves to code can no longer withdraw, and no other function pays the bettor's balance.

## Evidence

- The [runtime code](https://etherscan.io/address/0xe08466f387421726c634d3ffab6b9ccf93b13f22#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [a bettor account](https://etherscan.io/address/0x27664c9c88a516f6461c85fc40fad3ec30fcf3a9) succeeds today; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero. It then pays the caller's stored balance to msg.sender and zeroes it; it is the only ETH transfer to a caller in the code. getBalance() returns the contract's whole balance. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from 0x27664c9c... (no code, 45 transactions) it succeeds, while an account with nothing stored is refused; with a state override that gives the account one byte of code it reverts with the same reason. getBalance returns 0.129852419300197430 ETH, equal to the contract balance.

### History

- 2026-12-20: read from the scan of caller-code gates on #3692 for #3914; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-20: checked by parithosh:01a25a43-beea (#3947): code-size and zero-balance checks added; getBalance wording corrected.
- 2026-12-20: #3960 read at block 26,670,000 (all transaction senders, log addresses and internal-call addresses): 2 bettors owed 0.12985242 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.

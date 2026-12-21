---
id: contract-6448285b-7702-own-key-only
format: 2
title: 'Intent account can no longer act if it takes its logic as real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x6448285b2cd480bdf21334c1d0ef5542760cb17e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6448285b2cd480bdf21334c1d0ef5542760cb17e#code
  proxy_of:
  copies: 28
  family: '0xbb334e8a5b1222c0242f2fea01a00a232643e0b6a48625f710a3dd6dba085d84'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: bytecode
checks:
- id: deleg
  code: '0x6448285b2cd480bdf21334c1d0ef5542760cb17e'
  is: delegation
  target: '0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0x46f84f62'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0x6448285b2cd480bdf21334c1d0ef5542760cb17e'
  is: 8
  says: 'the account''s transaction nonce is 8: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6448285b2cd480bdf21334c1d0ef5542760cb17e'
  is: '2615002722000'
  says: the account holds 0.00000262 ETH
  for:
  - evidence-3
- id: acct
  bytecode: '0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b'
  has: 5b506001600160a01b0361088883610cec565b1630141561011e56
  says: 'an address field of the intent is loaded, masked and compared with ADDRESS'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own
  bytecode: '0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b'
  has: 5b6001600160a01b036101bd83610cec565b166001600160a01b039091160361078857
  says: 'the intent''s address field is masked and subtracted from another masked address; a difference jumps to offset 0x788'
  for:
  - evidence-1
  - what
- id: unauth
  bytecode: '0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b'
  has: 5b6282b42960e81b
  says: offset 0x788 reverts with Unauthorized() (0x82b429 shifted left by 232 bits)
  for:
  - evidence-1
- id: rec
  bytecode: '0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b'
  has: 60015afa15610b5d57
  says: precompile 1 (ecrecover) is called with all gas
  for:
  - evidence-1
- id: self
  bytecode: '0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b'
  has: 7f00000000000000000000000046f84f62feaf4a0a2aead5f5c1ed0a7e509da19b6001600160a01b031692909133841480159061087657
  says: 'CALLER is compared with the logic''s own address held as an immutable; only a match goes on to the account check'
  for:
  - action
  - evidence-2
  - what
- id: router
  bytecode: '0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b'
  has: 5b16330361078857
  says: CALLER is compared with a masked address; a difference jumps to the Unauthorized() revert
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: acct, own, unauth and self show the intent runs only for ADDRESS on a recovery equal to it; deleg, nonce and bal confirm the delegation, nonce 8 and 0.00000262 ETH"
  claims: "33fb512edc029d56794581a7a4241b11bb3133ce8e793ec3a9636878023cb6eb"
related: []
---

## What happens

This account runs unverified intent logic through an EIP-7702 delegation, which keeps working. An intent must come through the logic's router, name this account and carry its key's signature. As real code its key would recover nothing and it could not send transactions, so it could no longer act.

## Evidence

- The [account's logic](https://etherscan.io/address/0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b#code) runs an intent only for this account and only when the recovered signer is the intent's account.
- Its [router](https://etherscan.io/address/0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b#code) accepts an intent only from the account it names, and the account side accepts only the router as caller.
- The [account](https://etherscan.io/address/0x6448285b2cd480bdf21334c1d0ef5542760cb17e) delegates to this logic, has nonce 8 and holds 0.00000262 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b (5,286 bytes), which also runs as a router at its own address. The account side, 0xe823cb41, requires CALLER to be that address (immutable, offset 0x114), the intent's account field to equal ADDRESS (offsets 0x877-0x88b) and the chain id to be 1; it recovers the signature with precompile 1 (offset 0x1461, all gas) and requires the result to equal the intent's account, else Unauthorized() (offsets 0x1a3-0x1cb). Storage holds a nonce bitmap and a flag slot set and cleared at 0x23e and 0x363. The other selectors are views: 0xcd0d0096 returns an immutable constant, and 0xec9a712b runs the hash routine 0xf2d and returns. The router, 0x8c6b8831, runs only at the logic's own address, requires CALLER to be the intent's account (offset 0x92c) and that account's code to hash like 0xef0100 followed by the logic's address (offsets 0x93c-0x99e). No stored key, owner or module exists. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, the router would refuse it, and EIP-3607 would stop it sending, so it could no longer act. 28 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b)
- the delegate 0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x6448285b2cd480bdf21334c1d0ef5542760cb17e: not verified
- Sourcify/Blockscout/Routescan for 0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another key or owner: the only signer compared is the intent's account, which must be ADDRESS, and the only caller accepted is the router.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (offset 0x1460).
- Copies: 28 accounts delegate to 0x46f84f62feaf4a0a2aead5f5c1ed0a7e509da19b at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: the title no longer says funds lock, storage also holds a flag slot, 0xcd0d0096 and 0xec9a712b are views; `copies` (28) is the finder's scan count and stays unconfirmed until its list is published.

---
id: contract-9900648e-7702-own-key-only
format: 2
title: 'Batch-call account''s funds lock if it takes its logic as real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x9900648ef2f74b058ed9e6abd63c67c750ee7524"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9900648ef2f74b058ed9e6abd63c67c750ee7524#code
  proxy_of:
  copies: 10
  family: '0x343d4dfdd831399cc2a06eeaa5dd9b144185768cf417d5b7014a672507d531df'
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
  code: '0x9900648ef2f74b058ed9e6abd63c67c750ee7524'
  is: delegation
  target: '0x699f638e1544a25d7401d1ee512693af41ccb388'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0x699f638e'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0x9900648ef2f74b058ed9e6abd63c67c750ee7524'
  is: 68
  says: 'the account''s transaction nonce is 68: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9900648ef2f74b058ed9e6abd63c67c750ee7524'
  is: '2120800'
  says: the account holds 0. ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x699f638e1544a25d7401d1ee512693af41ccb388'
  has: 6001600160a01b03811630146102595760405162461bcd60e51b815260206004820152601c60248201527f426174636843616c6c3a20696e76616c6964207369676e6174
  says: 'the masked recovered address must equal ADDRESS, else the call reverts ''BatchCall: invalid signature'''
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed
  selector: '0x699f638e1544a25d7401d1ee512693af41ccb388'
  fn: 'execute((address,uint256,bytes)[],bytes)'
  says: the logic has a signed batch execute
  for:
  - evidence-1
- id: tracker
  bytecode: '0x699f638e1544a25d7401d1ee512693af41ccb388'
  has: 63d97f4b5360e01b81523060048201525f907f0000000000000000000000002a837980b4bf040874fa6568ae773aa12cff52cd6001600160a01b031690
  says: the logic calls 0xd97f4b53 with ADDRESS as argument on the immutable address 0x2a837980b4bf040874fa6568ae773aa12cff52cd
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
- id: trkcode
  code: '0x2a837980b4bf040874fa6568ae773aa12cff52cd'
  is: contract
  bytes: 382
  says: the tracker 0x2a837980b4bf040874fa6568ae773aa12cff52cd is 382 bytes of code
  for:
  - notes
- id: trkdisp
  bytecode: '0x2a837980b4bf040874fa6568ae773aa12cff52cd'
  has: '5f3560e01c80632d0335ab14610038578063d97f4b5314610072575b5f80fd'
  says: the tracker dispatches only getNonce(address) and useNonce(address) (0x2d0335ab, 0xd97f4b53) and reverts otherwise
  for:
  - notes
- id: trkgetnonce
  selector: '0x2a837980b4bf040874fa6568ae773aa12cff52cd'
  fn: getNonce(address)
  says: the tracker has a getNonce(address) view
  for:
  - notes
- id: trkuse
  selector: '0x2a837980b4bf040874fa6568ae773aa12cff52cd'
  fn: useNonce(address)
  says: the tracker has useNonce(address), which increments a counter
  for:
  - notes
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9900648ef2f74b058ed9e6abd63c67c750ee7524'
  is: '102344971945066'
  says: the account holds 0.0001023 WETH
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the bytecode compares the recovered signer with ADDRESS (offsets 0x1fd-0x20c) and the tracker is a 382-byte counter with getNonce and useNonce; the WETH balance matches"
  claims: "26fbe4ff887982cb88e67f0b452f1edb86086477bc3ca03dd0378f2a41cf5923"
related: []
---

## What happens

This account runs unverified batch-call logic through an EIP-7702 delegation, which keeps working. Anyone may submit a batch, but it runs only with a signature from the account's own key. As real code its key would recover nothing and it could not send transactions, so it could no longer act.

## Evidence

- The [account's logic](https://etherscan.io/address/0x699f638e1544a25d7401d1ee512693af41ccb388#code) runs a signed batch only when the signature recovers the account itself, else it reverts 'BatchCall: invalid signature'.
- Its [nonce](https://etherscan.io/address/0x699f638e1544a25d7401d1ee512693af41ccb388#code) comes from an outside tracker contract, asked for this account's own address; the tracker cannot sign.
- The [account](https://etherscan.io/address/0x9900648ef2f74b058ed9e6abd63c67c750ee7524) delegates to this logic, has nonce 68, holds no ETH and holds 0.0001023 WETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0x699f638e1544a25d7401d1ee512693af41ccb388 (2,257 bytes). The dispatcher has two selectors: execute((address,uint256,bytes)[],bytes) (0x6171d1c9) and 0xf9f7b890, which returns the immutable tracker 0x2a837980b4bf040874fa6568ae773aa12cff52cd. execute first calls the tracker's 0xd97f4b53 with ADDRESS for a nonce (offsets 0xb2-0x104), hashes it with the chain id, ADDRESS and the calls, recovers the signature with precompile 1 (offset 0x43d, all gas) and requires the result to equal ADDRESS (offsets 0x1fd-0x20c, else 'BatchCall: invalid signature'); then it runs each call. The code reads CALLER nowhere, so there is no unsigned path, and no stored key, owner or module exists. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act. 10 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x699f638e1544a25d7401d1ee512693af41ccb388)
- the delegate 0x699f638e1544a25d7401d1ee512693af41ccb388 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x9900648ef2f74b058ed9e6abd63c67c750ee7524: not verified
- Sourcify/Blockscout/Routescan for 0x699f638e1544a25d7401d1ee512693af41ccb388: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- Ruled out: another key or owner: the only recovery is compared with ADDRESS, and the tracker only supplies the nonce.
- The tracker 0x2a837980b4bf040874fa6568ae773aa12cff52cd is 382 bytes of unverified code with two functions: getNonce(address) reads a mapping and useNonce(address) increments it and returns it; it makes no call and cannot sign.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (offset 0x43c).
- Copies: 10 accounts delegate to 0x699f638e1544a25d7401d1ee512693af41ccb388 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the tracker read: 382 bytes, getNonce(address) and useNonce(address), a counter only, so it cannot authorise; balance check now names the priced token it holds; `copies` (10) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies 10 -> 10 (#3670).

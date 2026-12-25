---
id: contract-ada5993f-7702-own-key-only
format: 2
title: Batch-call account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xada5993f49b2aec22958c51716318282c8c60211"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xada5993f49b2aec22958c51716318282c8c60211#code
  proxy_of:
  copies: 12
  family: '0x641b1d862e059a6bc9d69523a63cab6b6fd2240d345119bdbdc994231f2f4227'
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xada5993f49b2aec22958c51716318282c8c60211'
  is: delegation
  target: '0x44ba96113707bd41eb4632d9df121dfa3775e8c5'
  says: 'the account''s code is an EIP-7702 delegation to this logic'
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xada5993f49b2aec22958c51716318282c8c60211'
  is: 18
  says: 'the account''s transaction nonce is 18: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xada5993f49b2aec22958c51716318282c8c60211'
  is: '0'
  says: 'the account holds no ETH'
  for:
  - evidence-3
- id: entry
  selector: '0x44ba96113707bd41eb4632d9df121dfa3775e8c5'
  fn: execute((address,uint256,bytes)[],bytes)
  says: 'the code dispatches the signed execute'
  for:
  - what
- id: own
  bytecode: '0x44ba96113707bd41eb4632d9df121dfa3775e8c5'
  has: '3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614'
  says: 'ADDRESS and a second value, both masked to 160 bits, are compared for equality'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x44ba96113707bd41eb4632d9df121dfa3775e8c5'
  has: '3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614'
  says: 'ADDRESS and CALLER, both masked, are compared for equality'
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: the bytecode requires the signed batch's recovery to equal ADDRESS (pc 0x27d-0x2ab) and the unsigned batch CALLER == ADDRESS (pc 0x9d-0xcb); it holds nothing"
  claims: "e4d3774f474da05c777bc9608c45a39249ba74372d9e4645aaddab77a13ffe27"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x44ba96113707bd41eb4632d9df121dfa3775e8c5#code) compares the recovered signer of a batch with the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0x44ba96113707bd41eb4632d9df121dfa3775e8c5#code) runs only when the account calls itself.
- The [account](https://etherscan.io/address/0xada5993f49b2aec22958c51716318282c8c60211) delegates to this logic, has nonce 18 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x44ba96113707bd41eb4632d9df121dfa3775e8c5 (unverified). execute(calls, signature) (0x6171d1c9) hashes the nonce (slot 0), CALLER and the calls, recovers the signer (ecrecover at 0x78b) and requires it to equal ADDRESS (pc 0x27d-0x2ab). execute(calls) (0x3f707e6b) requires ADDRESS == CALLER (pc 0x9d-0xcb). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 12 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x44ba96113707bd41eb4632d9df121dfa3775e8c5)
- the delegate 0x44ba96113707bd41eb4632d9df121dfa3775e8c5 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xada5993f49b2aec22958c51716318282c8c60211: not verified
- Sourcify/Blockscout/Routescan for 0x44ba96113707bd41eb4632d9df121dfa3775e8c5: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Bytecode read: signer check at pc 0x27d-0x2ab; self gate at 0x9d-0xcb; only storage is the nonce.
- Ruled out: another key: no stored signer.
- Copies: 12 accounts delegate to 0x44ba96113707bd41eb4632d9df121dfa3775e8c5 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the delegate's code is unverified and the reading rests on its bytecode; `copies` (12) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 12, every account on the delegate at block 26,650,000 (#3670).

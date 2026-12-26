---
id: contract-aa36fb92-7702-own-key-only
format: 2
title: Proposer-call account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xaa36fb925d80a4aca267bb1a9d3ef5c1af929cca"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xaa36fb925d80a4aca267bb1a9d3ef5c1af929cca#code
  proxy_of:
  copies: 2
  family: '0x8f67d74e28ba710f52ed7aa5d5c56db2a99e0b34db2aafc02eb061be5f808fad'
  upgradeable:
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xaa36fb925d80a4aca267bb1a9d3ef5c1af929cca'
  is: delegation
  target: '0x89f577c946b5a7af3d8b30c5fa562450b64a45e5'
  says: 'the account''s code is an EIP-7702 delegation to this logic'
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xaa36fb925d80a4aca267bb1a9d3ef5c1af929cca'
  is: 2711
  says: 'the account''s transaction nonce is 2711: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaa36fb925d80a4aca267bb1a9d3ef5c1af929cca'
  is: '101367404565088'
  says: 'the account holds 0.000101 ETH'
  for:
  - evidence-3
- id: entry
  selector: '0x89f577c946b5a7af3d8b30c5fa562450b64a45e5'
  fn: onCall(address,bytes,uint256)
  says: 'the code dispatches onCall(address,bytes,uint256)'
  for:
  - what
- id: own
  bytecode: '0x89f577c946b5a7af3d8b30c5fa562450b64a45e5'
  has: '306001600160a01b03909116036103e557'
  says: 'ADDRESS, masked, is subtracted from a masked value and the code jumps to 0x03e5 unless equal'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  bytecode: '0x89f577c946b5a7af3d8b30c5fa562450b64a45e5'
  has: '337f0000000000000000000000009ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  says: 'CALLER is compared with the constant 0x9ccc2f3e'
  for:
  - action
  - evidence-2
  - what
- id: self
  bytecode: '0x89f577c946b5a7af3d8b30c5fa562450b64a45e5'
  has: '5b50333014156101e4'
  says: 'CALLER is compared with ADDRESS'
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
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own decodes to ADDRESS subtracted from the masked signer, jumping to 0x03e5 when they differ; relay (0x9ccc2f3e) and self gates and onCall selector present"
  claims: "919023d1f290c37d8e8c45ceb1b26d189dafbbf750d190e3680bf9276617fd8a"
related: []
---

## What happens

This account runs unverified proposer-call logic through an EIP-7702 delegation, which keeps working. A fixed relay or the account may call it, and the signature must recover the account itself. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [logic's code](https://etherscan.io/address/0x89f577c946b5a7af3d8b30c5fa562450b64a45e5#code) compares the recovered signer with the account's own address and reverts otherwise.
- Its [entry](https://etherscan.io/address/0x89f577c946b5a7af3d8b30c5fa562450b64a45e5#code) answers only a fixed relay contract or the account's own call.
- The [account](https://etherscan.io/address/0xaa36fb925d80a4aca267bb1a9d3ef5c1af929cca) delegates to this logic, has nonce 2711 and holds 0.000101 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x89f577c946b5a7af3d8b30c5fa562450b64a45e5 (unverified). onCall(address,bytes,uint256) (0xab98c5f8) reverts unless CALLER is the immutable proxy 0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294 or ADDRESS (pc 0x1b2-0x1e8, 0x436-0x438). The EIP-712 signature is recovered and must equal ADDRESS (pc 0x322-0x32f, else 0x37e8456b). The nested nonce is the only SSTORE. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x89f577c946b5a7af3d8b30c5fa562450b64a45e5)
- the delegate 0x89f577c946b5a7af3d8b30c5fa562450b64a45e5 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xaa36fb925d80a4aca267bb1a9d3ef5c1af929cca: not verified
- Sourcify/Blockscout/Routescan for 0x89f577c946b5a7af3d8b30c5fa562450b64a45e5: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $1
- Bytecode read: caller gate at pc 0x1b2-0x1e8 and 0x436-0x438; signer check at 0x322-0x332.
- Ruled out: another key: the relay proxy only submits; the signature is required on both caller branches (0x1e4 continues to the recovery), so its implementation, not read here, cannot authorise.
- Copies: 2 accounts delegate to 0x89f577c946b5a7af3d8b30c5fa562450b64a45e5 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; `copies` (2) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 2, every account on the delegate at block 26,650,000 (#3670).

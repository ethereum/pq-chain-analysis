---
id: contract-aca1c1de-7702-own-key-only
format: 2
title: Account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xaca1c1de034c59263d452adf9b4511a0269a64aa'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x0000000015a9b5001fe0e565890040726bbacfac#code
  proxy_of: null
  copies: 10
  family: '0xe4f7253226d2967d487ffd3241218d826ab30fc5a6b66207a92b4c6170b896d0'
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
evidence_level: bytecode
checks:
- id: deleg
  code: '0xaca1c1de034c59263d452adf9b4511a0269a64aa'
  is: delegation
  target: '0x0000000015a9b5001fe0e565890040726bbacfac'
  says: the account's code is an EIP-7702 delegation to 0x00000000
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0xaca1c1de034c59263d452adf9b4511a0269a64aa'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaca1c1de034c59263d452adf9b4511a0269a64aa'
  is: '9000000000000'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: ec
  bytecode: '0x0000000015a9b5001fe0e565890040726bbacfac'
  has: 40830152606082015282805260015afa15610819
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: '0x0000000015a9b5001fe0e565890040726bbacfac'
  has: 60a01b039290309084160361041657
  says: the recovered address is masked and compared with ADDRESS, and a mismatch does not pass
  for:
  - what
  - evidence-1
  - justification
  - action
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
- id: signed-stranger
  call: '0xaca1c1de034c59263d452adf9b4511a0269a64aa'
  data: '0x0868fb690000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xe3fb657c'
  says: 'a stranger''s signed call with a signature that is not the account''s reverts InvalidUserSignature'
  for: [notes]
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
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; the delegate's writing entry points all need the account's own signature or call, as the stranger and self probes show."
  claims: "067de6bba38e741c4f8f5f1ea670d8e1f2400c83196788aa6f23a79cae30f085"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 10) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "2bef0a552ae72174ef1b87dd956759fe8fd7d8ffd5e2cd3fe78af32b9e81a2dc"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and compares the result with the account's own address. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x0000000015a9b5001fe0e565890040726bbacfac#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0xaca1c1de034c59263d452adf9b4511a0269a64aa) delegates to this code, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x0000000015a9b5001fe0e565890040726bbacfac (unverified). From the bytecode and its decompiled form: one signed entry point (0x0868fb69) with a deadline and per-key nonces (nonce, domainSeparatorFor): it recovers the signer of an EIP-712 message and requires it to be the account itself. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0x0000000015a9b5001fe0e565890040726bbacfac; XATU's code changes show 10 accounts on it at the block.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Every entry point read: in the delegate's dispatcher only 0x0868fb69 writes (0x04622c2e, 0x1dd5654f, 0x9e4e7318, 0xce03fdab and 0xf698da25 are views), and a stranger's call with another signature reverts InvalidUserSignature (signed-stranger).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 57 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): every entry point read; the open question is settled in Checks.
- 2026-12-24: copies 1 -> 10, every account on the delegate at block 26,590,000 (#3670).

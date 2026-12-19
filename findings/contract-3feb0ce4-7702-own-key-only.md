---
id: contract-3feb0ce4-7702-own-key-only
format: 2
title: Account's funds lock if it takes its signed-call logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x3feb0ce4ff53c15e96b346e49203183a7d2b104a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3feb0ce4ff53c15e96b346e49203183a7d2b104a#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 342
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
  code: '0x3feb0ce4ff53c15e96b346e49203183a7d2b104a'
  is: delegation
  target: '0xb050aead831cdc610ec2fa1d2055284269db30ea'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x3feb0ce4ff53c15e96b346e49203183a7d2b104a'
  is: 19
  says: 'the account''s transaction nonce is 19: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3feb0ce4ff53c15e96b346e49203183a7d2b104a'
  is: '238589705765984296'
  says: the account holds 0.239 ETH
  for:
  - evidence-3
- id: sel
  selector: '0xb050aead831cdc610ec2fa1d2055284269db30ea'
  fn: call(address,bytes,uint256)
  says: the signed call function is in the code
  for:
  - what
- id: own
  bytecode: '0xb050aead831cdc610ec2fa1d2055284269db30ea'
  has: 306001600160a01b039091160361072357
  says: the recovered signer, masked to 160 bits, minus ADDRESS; a non-zero result jumps to the revert 0x37e8456b
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xb050aead831cdc610ec2fa1d2055284269db30ea'
  has: 82805260015afa1561053557
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: submitter
  bytecode: '0xb050aead831cdc610ec2fa1d2055284269db30ea'
  has: 337f0000000000000000000000009ccc2f3ecde026230e11a5c8799ac7524f2bb2946001600160a01b031614158061075e57
  says: the caller is compared with the fixed address 0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294
  for:
  - evidence-2
  - what
- id: self
  bytecode: '0xb050aead831cdc610ec2fa1d2055284269db30ea'
  has: 5033301415610639565b
  says: otherwise the caller is compared with ADDRESS, the account itself
  for:
  - evidence-2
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
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks own, rec, submitter and self show 0xb050aead reverts unless the recovered signer equals ADDRESS on both caller branches; deleg, nonce and bal back the 0.239 ETH account."
  claims: "9ee2c2fbe6b109ac5a168ff02ba21c5331167acd3c5e3de791eb86cb6517f2e9"
related: []
---

## What happens

This account runs unverified signed-call logic through an EIP-7702 delegation, which keeps working. Calls come from the account or one fixed submitter and need a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions: its funds lock.

## Evidence

- The [logic's code](https://etherscan.io/address/0xb050aead831cdc610ec2fa1d2055284269db30ea#code) compares the recovered signer with the address it runs at and reverts when they differ.
- The [same code](https://etherscan.io/address/0xb050aead831cdc610ec2fa1d2055284269db30ea#code) lets only the account itself or one fixed submitter address start a call.
- The [account](https://etherscan.io/address/0x3feb0ce4ff53c15e96b346e49203183a7d2b104a) delegates to this logic, has nonce 19 and holds 0.239 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0xb050aead831cdc610ec2fa1d2055284269db30ea (no verified source). Selector 0x4ae00041 (call(address,bytes,uint256)) accepts a caller that is the fixed address 0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294 or the account itself (0x607-0x638, 0x75f-0x767), checks a deadline against TIMESTAMP (0x650) and a nonce in storage slot 0x38e4...bb02 (0x656-0x67f), recovers the signer with one STATICCALL to precompile 1 that passes all remaining gas (0x528), and reverts 0x37e8456b unless the signer equals ADDRESS (0x696-0x6a6). The signature is required on both caller branches, so the fixed address can only submit. getSignerFromSignature (0x20a35daa) is a pure helper. No stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xb050aead831cdc610ec2fa1d2055284269db30ea)
- the delegate 0xb050aead831cdc610ec2fa1d2055284269db30ea is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x3feb0ce4ff53c15e96b346e49203183a7d2b104a: not verified
- Sourcify/Blockscout/Routescan for 0xb050aead831cdc610ec2fa1d2055284269db30ea: not verified
- value at block 26,650,000: 0.24 ETH + 0 priced tokens = $342
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the caller gate (0x607-0x638, 0x75f), the deadline and nonce (0x650-0x67f), the recovery (0x528) and the comparison with ADDRESS (0x696-0x6a6).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: the `own` check's subtraction order.

---
id: contract-6f13ceb2-7702-own-key-only
format: 2
title: Batch-executor account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x6f13ceb264a177787508047918cc1dc8e27c6d73"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6f13ceb264a177787508047918cc1dc8e27c6d73#code
  proxy_of:
  copies: 3
  family: '0x7f7dcda429bc71ed2fe0d0133c62cb0930a56f45aa9c947cf7b8fde4dd4486dd'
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x6f13ceb264a177787508047918cc1dc8e27c6d73'
  is: delegation
  target: '0x61f1bdc0028934a45c4d8864637248da6e0aed96'
  says: the account's code is an EIP-7702 delegation to the logic at 0x61f1bdc0
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x6f13ceb264a177787508047918cc1dc8e27c6d73'
  is: 5
  says: 'the account''s transaction nonce is 5: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6f13ceb264a177787508047918cc1dc8e27c6d73'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: sel
  selector: '0x61f1bdc0028934a45c4d8864637248da6e0aed96'
  fn: execute((address,uint256,bytes)[],uint256,bytes)
  says: the logic has execute(calls, nonce, signature)
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x61f1bdc0028934a45c4d8864637248da6e0aed96'
  has: 306001600160a01b031661036482868661087e565b6001600160a01b03161461038b57
  says: ADDRESS compared by EQ with the result of the recovery routine 0x087e, then a branch on equal
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relayed
  bytecode: '0x61f1bdc0028934a45c4d8864637248da6e0aed96'
  has: 5b905033301461038d57
  says: CALLER compared by EQ with ADDRESS, then a branch to 0x038d when they are equal
  for:
  - what
- id: sweep1
  bytecode: '0x61f1bdc0028934a45c4d8864637248da6e0aed96'
  has: 5b3330146105425760405163a5e4090760e01b
  says: CALLER compared by EQ with ADDRESS, else revert with error 0xa5e40907, the gate of one sweep
  for:
  - action
  - evidence-2
  - what
- id: sweep2
  bytecode: '0x61f1bdc0028934a45c4d8864637248da6e0aed96'
  has: 5b3330146105e65760405163a5e4090760e01b
  says: CALLER compared by EQ with ADDRESS, else revert with error 0xa5e40907, the gate of the other sweep
  for:
  - action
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
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS; checks ok at 26650000"
  claims: "4d9bf834f2d5a2b0e77aa367b512cca55dceee982d7aa5c765e88b34a9e3b82b"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A relayed batch needs a signature recovering the account itself; sweeps need its own call. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x61f1bdc0028934a45c4d8864637248da6e0aed96#code) runs a relayed batch only when the signature recovers the account itself.
- Its [sweepCoin and sweepToken](https://etherscan.io/address/0x61f1bdc0028934a45c4d8864637248da6e0aed96#code) run only on the account's own call.
- The [account](https://etherscan.io/address/0x6f13ceb264a177787508047918cc1dc8e27c6d73) delegates to this logic, has nonce 5 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x61f1bdc0028934a45c4d8864637248da6e0aed96. execute(calls, nonce, signature) (0x143ca9b0) checks the nonce against rescueNonce; when CALLER is not ADDRESS (pc 0x2ef-0x2f5) it builds an EIP-191 digest of the batch (routine 0x07cb), recovers the signer (routine 0x087e, ecrecover STATICCALL pc 0x993) and requires it to equal ADDRESS (pc 0x350-0x372), then bumps the nonce (SSTORE pc 0x3b5) and runs the calls. sweepCoin (0x231938cf) and sweepToken (0x258836fe) revert unless CALLER equals ADDRESS (pc 0x523-0x529, 0x5c7-0x5cd). The other entries are views and token-receiver hooks. There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 3 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x61f1bdc0028934a45c4d8864637248da6e0aed96)
- the delegate 0x61f1bdc0028934a45c4d8864637248da6e0aed96 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x6f13ceb264a177787508047918cc1dc8e27c6d73: not verified
- Sourcify/Blockscout/Routescan for 0x61f1bdc0028934a45c4d8864637248da6e0aed96: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): the dispatcher (execute, sweepCoin, sweepToken, rescueNonce, BATCH_TYPEHASH, a digest view and receiver hooks), the self-call branch, the recovery and its comparison. Each checked byte sequence occurs once in the code.
- Ruled out: another key, owner or module: the only storage is rescueNonce.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS.
- Copies: 3 accounts delegate to 0x61f1bdc0028934a45c4d8864637248da6e0aed96 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies 3 -> 3 (#3670).

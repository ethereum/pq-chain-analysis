---
id: contract-b8c1f214-7702-own-key-only
format: 2
title: Signed-rescue account stops working if it moves to real code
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
  address: "0xb8c1f214e853d13aaaac97d84e6df71ddcd30023"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb8c1f214e853d13aaaac97d84e6df71ddcd30023#code
  proxy_of:
  copies: 1
  family:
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
  code: '0xb8c1f214e853d13aaaac97d84e6df71ddcd30023'
  is: delegation
  target: '0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441'
  says: the account's code is an EIP-7702 delegation to the logic at 0x3dfc60ac
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0xb8c1f214e853d13aaaac97d84e6df71ddcd30023'
  is: 414
  says: 'the account''s transaction nonce is 414: an EOA key holder has signed for it'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb8c1f214e853d13aaaac97d84e6df71ddcd30023'
  is: '3097995646000'
  says: the account holds 0.0000031 ETH
  for:
  - evidence-2
- id: entry
  bytecode: '0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441'
  has: 8063a87ec6d71461005c57
  says: the dispatch of the logic's signed rescue entry 0xa87ec6d7
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441'
  has: 506001600160a01b0381161580159061024f57506001600160a01b03811630145b61028557
  says: the recovered address checked non-zero and compared by EQ with ADDRESS, then a branch on success
  for:
  - action
  - evidence-1
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "41224edbec0c137ff51a698b153fb23c7d0a8ed44d234dbc9a7670aee1319909"
related: []
---

## What happens

This account runs unverified rescue logic through an EIP-7702 delegation, which keeps working. Anyone may submit a rescue, but it moves tokens only when the signature recovers the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441#code) runs a signed rescue only when the signature recovers the account itself.
- The [account](https://etherscan.io/address/0xb8c1f214e853d13aaaac97d84e6df71ddcd30023) delegates to this logic, has nonce 414 and holds 0.0000031 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441. Its only state-changing entry, 0xa87ec6d7(nonce, to, ...), has no caller check: it requires the nonce to equal slot 0 (pc 0x7d-0x85, "bad nonce") and a non-zero destination, builds an EIP-191 digest over the chain id, ADDRESS and the arguments (pc 0xfd), recovers the signer (ecrecover STATICCALL pc 0x213) and requires it to be non-zero and equal to ADDRESS (pc 0x230-0x253), bumps the nonce (SSTORE pc 0x294) and makes its transfer calls (CALL pc 0x34e, 0x5d4; token balanceOf and transfer). The other entry, rescueNonce (0x7336f24b), is a view. There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441)
- the delegate 0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xb8c1f214e853d13aaaac97d84e6df71ddcd30023: not verified
- Sourcify/Blockscout/Routescan for 0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): two dispatched selectors; the CALLER byte past pc 0x971 is metadata. Each checked byte sequence occurs once in the code.
- Ruled out: another key, owner or module: the only storage is the nonce in slot 0.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.

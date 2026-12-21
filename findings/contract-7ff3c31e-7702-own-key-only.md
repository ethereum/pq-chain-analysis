---
id: contract-7ff3c31e-7702-own-key-only
format: 2
title: Signed-sweep account stops working if it moves to real code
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
  address: "0x7ff3c31e1155aca9e73691021be67af3dad48b3c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7ff3c31e1155aca9e73691021be67af3dad48b3c#code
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
  code: '0x7ff3c31e1155aca9e73691021be67af3dad48b3c'
  is: delegation
  target: '0x97b9fde5467d61d1691ad44ec7cd0447764b5604'
  says: the account's code is an EIP-7702 delegation to the logic at 0x97b9fde5
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x7ff3c31e1155aca9e73691021be67af3dad48b3c'
  is: 239
  says: 'the account''s transaction nonce is 239: an EOA key holder has signed for it'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7ff3c31e1155aca9e73691021be67af3dad48b3c'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: entry
  bytecode: '0x97b9fde5467d61d1691ad44ec7cd0447764b5604'
  has: 806344302e68146100b557
  says: the dispatch of the logic's signed sweep entry 0x44302e68
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x97b9fde5467d61d1691ad44ec7cd0447764b5604'
  has: 039060015afa1561042e57
  says: PUSH1 0x01 GAS STATICCALL, a call to the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x97b9fde5467d61d1691ad44ec7cd0447764b5604'
  has: 306001600160a01b03821603610a6e57
  says: ADDRESS subtracted from a masked address, then a branch to 0x0a6e when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: err
  bytecode: '0x97b9fde5467d61d1691ad44ec7cd0447764b5604'
  has: 5b60405163145ba8f560e11b8152
  says: at 0x0a6e, the start of a revert with error 0x28b751ea
  for:
  - evidence-1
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
  claims: "b75f63853a74460aa69feb40d0bec711d794e12f6ca91e87e7aea0b67d997f1f"
related: []
---

## What happens

This account runs unverified sweep logic through an EIP-7702 delegation, which keeps working. Anyone may submit a sweep, but it runs only when the signature recovers the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x97b9fde5467d61d1691ad44ec7cd0447764b5604#code) runs a signed sweep only when the signature recovers the account itself.
- The [account](https://etherscan.io/address/0x7ff3c31e1155aca9e73691021be67af3dad48b3c) delegates to this logic, has nonce 239 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x97b9fde5467d61d1691ad44ec7cd0447764b5604, a multicall helper with a signed sweep. Its only state-changing entry, 0x44302e68, has no caller check: it makes the call the sweep names, then (routine 0x09f2) checks a deadline and the sweepNonce slot, recovers the signer (routine 0x0af7, ecrecover STATICCALL pc 0xb8d) and requires it to equal ADDRESS (pc 0xa42-0xa51, else error 0x28b751ea), bumps the nonce (SSTORE pc 0xa6a) and moves the swept ETH or token (CALL pc 0x2dc, 0x340). A failed check reverts the whole call. The other entries are views (getEthBalance, sweepNonce, assertTokenBalanceAtLeast, checkDelegatedAddress and others). There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x97b9fde5467d61d1691ad44ec7cd0447764b5604)
- the delegate 0x97b9fde5467d61d1691ad44ec7cd0447764b5604 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x7ff3c31e1155aca9e73691021be67af3dad48b3c: not verified
- Sourcify/Blockscout/Routescan for 0x97b9fde5467d61d1691ad44ec7cd0447764b5604: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): eleven dispatched selectors; the DELEGATECALL and CALLER bytes past pc 0xbf6 are metadata. Each checked byte sequence occurs once in the code.
- Ruled out: another key, owner or module: the only storage is the sweep nonce slot.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account). The call the sweep names runs before the check, and a failed check reverts it with everything else. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.

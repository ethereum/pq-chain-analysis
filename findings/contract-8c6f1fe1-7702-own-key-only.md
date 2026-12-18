---
id: contract-8c6f1fe1-7702-own-key-only
format: 2
title: Mobius69 rescue account stops working if it moves to real code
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
  address: "0x8c6f1fe1fad1406fb203f530bc91f7fccc4db91c"
  name: Mobius69sol
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcdd92876d5d908300939f13a383329a5b0506c22#code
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
evidence_level: source
checks:
- id: deleg
  code: '0x8c6f1fe1fad1406fb203f530bc91f7fccc4db91c'
  is: delegation
  target: '0xcdd92876d5d908300939f13a383329a5b0506c22'
  says: the account's code is an EIP-7702 delegation to Mobius69sol
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0x8c6f1fe1fad1406fb203f530bc91f7fccc4db91c'
  is: 22
  says: 'the account''s transaction nonce is 22: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8c6f1fe1fad1406fb203f530bc91f7fccc4db91c'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0xcdd92876d5d908300939f13a383329a5b0506c22'
  file: MOBIUS69.sol
  line: 14
  has: contract Mobius69sol {
  says: the verified logic is Mobius69sol
  for:
  - name
  - what
- id: own
  source: '0xcdd92876d5d908300939f13a383329a5b0506c22'
  file: MOBIUS69.sol
  lines:
  - 69
  - 70
  has: require(signer == account, "Invalid signature");
  says: the router calls an account only when the recovered signer is that account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: call
  source: '0xcdd92876d5d908300939f13a383329a5b0506c22'
  file: MOBIUS69.sol
  line: 74
  has: 'account.call{value: msg.value}(M69data);'
  says: after that check the router calls the account
  for:
  - evidence-1
  - what
- id: router
  source: '0xcdd92876d5d908300939f13a383329a5b0506c22'
  file: MOBIUS69.sol
  line: 46
  has: require(msg.sender == _SELF, "Only callable via MOBIUS69 router");
  says: the account-side function M69 runs only when the router calls it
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs the router path: the account answers only the logic's own address, which calls it only after the recovered signer equals it; checks ok at 26650000"
  claims: "8e43c9967b84520a2445cc50f0d46bc30a846d56a1705e660232e4f2067f00e0"
related: []
---

## What happens

This account runs Mobius69sol through an EIP-7702 delegation, which keeps working. Its logic acts only when called by the Mobius69 router, after a signature recovering the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [verified router](https://etherscan.io/address/0xcdd92876d5d908300939f13a383329a5b0506c22#code) calls an account only after a signature that recovers that account.
- The [same logic](https://etherscan.io/address/0xcdd92876d5d908300939f13a383329a5b0506c22#code) at the account runs only when the router calls it.
- The [account](https://etherscan.io/address/0x8c6f1fe1fad1406fb203f530bc91f7fccc4db91c) delegates to this logic, has nonce 22 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Mobius69sol 0xcdd92876d5d908300939f13a383329a5b0506c22 (verified), which is both the router (at its own address) and the account logic. MOBIUS69(account, M69data, deadline, signature) runs only at the router (onlySelf, line 37), requires the account to be a 23-byte delegation to the router (lines 119-133), recovers the signer of a digest over the router, account, sponsor, data, deadline, nonce and chain id (lines 66-69, 135-158) and requires it to equal the account (line 70), then calls the account (line 74). At the account, M69 runs only when msg.sender is the router (onlyFromRouter, line 46) and moves tokens, with a fee to the constant FEE_WALLET_MAIN. There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xcdd92876d5d908300939f13a383329a5b0506c22)
- the delegate 0xcdd92876d5d908300939f13a383329a5b0506c22 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x8c6f1fe1fad1406fb203f530bc91f7fccc4db91c: not verified
- Sourcify/Blockscout/Routescan for 0xcdd92876d5d908300939f13a383329a5b0506c22: verified, name Mobius69sol
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read (MOBIUS69.sol, verified on Etherscan): the only signed path is MOBIUS69 at the router, which compares the recovered signer with the account argument (line 70); the account-side M69 is gated on the router (line 46).
- Ruled out: another key, owner or module: the only state is the reentrancy flag and the nonces; the router has no owner.
- Ruled out: a fixed gas amount: ecrecover is called with all gas.
- The signature is compared at the router with the account argument, not at the account with address(this); the router also requires the account's code to be this delegation (line 129), so an account with real code fails there too.
- Second reading (#3551): every bytecode path that moves value or changes the account's state, listed per selector with its comparisons, follows the router path above. As real code the account fails the 0xef0100 check, recovers nothing and cannot send; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.

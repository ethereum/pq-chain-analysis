---
id: contract-5ffcd471-7702-own-key-only
format: 2
title: Erc7702Delegate account loses its batches if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x5ffcd471b19018a8c07ebf0577516410d462f134"
  name: Erc7702Delegate
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x47a51af4b3bc07a389e2f516308782d6e815fb1c#code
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x5ffcd471b19018a8c07ebf0577516410d462f134'
  is: delegation
  target: '0x47a51af4b3bc07a389e2f516308782d6e815fb1c'
  says: the account's code is an EIP-7702 delegation to Erc7702Delegate
  for:
  - evidence-3
  - justification
  - what
  - name
- id: nonce
  nonce: '0x5ffcd471b19018a8c07ebf0577516410d462f134'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5ffcd471b19018a8c07ebf0577516410d462f134'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: name
  source: '0x47a51af4b3bc07a389e2f516308782d6e815fb1c'
  file: src/core/aa/Erc7702Delegate.sol
  line: 12
  has: contract Erc7702Delegate {
  says: the verified logic is Erc7702Delegate
  for:
  - name
  - what
- id: own
  source: '0x47a51af4b3bc07a389e2f516308782d6e815fb1c'
  file: src/core/aa/Erc7702Delegate.sol
  line: 45
  has: if (ECDSA.recover(digest, signature) != address(this)) revert Unauthorized();
  says: a sponsored batch runs only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x47a51af4b3bc07a389e2f516308782d6e815fb1c'
  file: src/core/aa/Erc7702Delegate.sol
  line: 35
  has: if (msg.sender != address(this)) revert Unauthorized();
  says: an unsigned batch runs only when the account calls itself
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
  claims: "6d424ac4d49867308724e09e4e996b452b7cebd4e49ec3aeb0bf21b532c05e78"
related: []
---

## What happens

This account runs Erc7702Delegate through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x47a51af4b3bc07a389e2f516308782d6e815fb1c#code) runs a sponsored batch only when the signature recovers the account itself.
- The [same code](https://etherscan.io/address/0x47a51af4b3bc07a389e2f516308782d6e815fb1c#code) runs an unsigned batch only when the account calls itself.
- The [account](https://etherscan.io/address/0x5ffcd471b19018a8c07ebf0577516410d462f134) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Erc7702Delegate 0x47a51af4b3bc07a389e2f516308782d6e815fb1c (verified on Etherscan). executeBatchSponsored(calls, signature) builds an EIP-712 digest bound to the chain id and address(this) with the stored nonce, and reverts unless ECDSA recovers address(this) (line 45). executeBatch(calls) runs only when msg.sender is the account itself (line 35). There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x47a51af4b3bc07a389e2f516308782d6e815fb1c)
- the delegate 0x47a51af4b3bc07a389e2f516308782d6e815fb1c is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x5ffcd471b19018a8c07ebf0577516410d462f134: not verified
- Sourcify/Blockscout/Routescan for 0x47a51af4b3bc07a389e2f516308782d6e815fb1c: verified, name Erc7702Delegate
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: verified as Erc7702Delegate (solc 0.8.24), src/core/aa/Erc7702Delegate.sol.
- Ruled out: another key, owner or module: the logic's functions are executeBatch, executeBatchSponsored and hashToSign.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.

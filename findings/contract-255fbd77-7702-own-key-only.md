---
id: contract-255fbd77-7702-own-key-only
format: 2
title: Leverage-helper account can no longer act if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x255fbd77d6d2f8696ad6754446437daea4ff3647"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x255fbd77d6d2f8696ad6754446437daea4ff3647#code
  proxy_of:
  copies: 3
  family: '0x0eeed88166fa25d230b0dbeaf1604aa2fbe1792a98a0c5328b7eeb9542a2f0b6'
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
  code: '0x255fbd77d6d2f8696ad6754446437daea4ff3647'
  is: delegation
  target: '0xe632ebbe86e3b46876e85de0547bdf08e460ec9d'
  says: the account's code is an EIP-7702 delegation to an unverified DeFi leverage helper
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x255fbd77d6d2f8696ad6754446437daea4ff3647'
  is: 4
  says: 'the account''s transaction nonce is 4: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x255fbd77d6d2f8696ad6754446437daea4ff3647'
  is: '5175950472000'
  says: the account holds 0.00000518 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0xe632ebbe86e3b46876e85de0547bdf08e460ec9d'
  has: '6001600160a01b03163014905081611ca156'
  says: 'the code compares an address with ADDRESS (the account)'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0xe632ebbe86e3b46876e85de0547bdf08e460ec9d'
  fn: isValidSignature(bytes32,bytes)
  says: 'the code has the selector of isValidSignature(bytes32,bytes)'
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xe632ebbe86e3b46876e85de0547bdf08e460ec9d'
  has: '82805260015afa15611770'
  says: 'the code makes a STATICCALL to the ecrecover precompile 0x01'
  for:
  - evidence-1
- id: self
  bytecode: '0xe632ebbe86e3b46876e85de0547bdf08e460ec9d'
  has: '6107f83033146120d356'
  says: 'the code compares ADDRESS with CALLER before an action'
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS; the flash-loan and swap callbacks need CALLER == a fixed protocol address or a transient value the account wrote in its own action; checks ok at 26650000"
  claims: "86788871471c84425cb699ee433e3732a3b3e3c5113d9c199516fe6e76093c4a"
related: []
---

## What happens

This account runs an unverified leverage helper through an EIP-7702 delegation, which keeps working. Its actions run only when the account calls itself, and its ERC-1271 check accepts only the account's key. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0xe632ebbe86e3b46876e85de0547bdf08e460ec9d#code) answers isValidSignature only when the recovered signer equals the account's own address.
- The [same code](https://etherscan.io/address/0xe632ebbe86e3b46876e85de0547bdf08e460ec9d#code) runs its actions only when the caller is the account itself.
- The [account](https://etherscan.io/address/0x255fbd77d6d2f8696ad6754446437daea4ff3647) delegates to this logic, has nonce 4 and holds 0.00000518 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xe632ebbe86e3b46876e85de0547bdf08e460ec9d (bytecode only, 12,829 bytes). Read from a disassembly: isValidSignature recovers (STATICCALL to 0x01 at pc 0x301a) and requires the result to EQ ADDRESS (pc 0x1cdf). The action entries 0x805ea390, 0x3e861cc8, 0xd2fc44bf and 0xd3e8d9cc require msg.sender == address(this) (pc 0x7f1, 0x9e2, 0x160e, 0x17c5). The flash-loan and swap callbacks require msg.sender to be the protocol (Uniswap V4 PoolManager, Morpho, Balancer V3, Spark pool) plus a self-initiator check or a transient hash set by the account itself. No stored key or owner was found. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 3 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xe632ebbe86e3b46876e85de0547bdf08e460ec9d)
- the delegate 0xe632ebbe86e3b46876e85de0547bdf08e460ec9d is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x255fbd77d6d2f8696ad6754446437daea4ff3647: not verified
- Sourcify/Blockscout/Routescan for 0xe632ebbe86e3b46876e85de0547bdf08e460ec9d: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key or owner: the only recovered address is compared with ADDRESS; action entries need CALLER == ADDRESS.
- Copies: 3 accounts delegate to 0xe632ebbe86e3b46876e85de0547bdf08e460ec9d at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS; the flash-loan and swap callbacks need CALLER == a fixed protocol address or a transient value the account wrote in its own action. Outside such an action the transient slot is empty, so the callbacks revert. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 3, every account on the delegate at block 26,650,000 (#3670).

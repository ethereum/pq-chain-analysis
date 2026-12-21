---
id: contract-ba883c14-7702-own-key-only
format: 2
title: Simple7702Account account's own-key logic stops working if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xba883c1467daa35bd92a029ac0329437ff51e625"
  name: Simple7702Account
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0786e216d94b5dae9bd0cc502c07c6f774808c93#code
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
  code: '0xba883c1467daa35bd92a029ac0329437ff51e625'
  is: delegation
  target: '0x0786e216d94b5dae9bd0cc502c07c6f774808c93'
  says: the account's code is an EIP-7702 delegation to Simple7702Account
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0xba883c1467daa35bd92a029ac0329437ff51e625'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xba883c1467daa35bd92a029ac0329437ff51e625'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: name
  source: '0x0786e216d94b5dae9bd0cc502c07c6f774808c93'
  file: forge-lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 16
  has: contract Simple7702Account is BaseAccount, IERC165, IERC1271, ERC1155Holder, ERC721Holder {
  says: the verified logic is Simple7702Account
  for:
  - name
  - what
- id: own
  source: '0x0786e216d94b5dae9bd0cc502c07c6f774808c93'
  file: forge-lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 45
  has: return ECDSA.recover(hash, signature) == address(this);
  says: every signature check accepts only a signature recovering the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: userop
  source: '0x0786e216d94b5dae9bd0cc502c07c6f774808c93'
  file: forge-lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 37
  has: 'return _checkSignature(userOpHash, userOp.signature) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: user operations use that check
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x0786e216d94b5dae9bd0cc502c07c6f774808c93'
  file: forge-lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 41
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: the ERC-1271 answer uses the same check
  for:
  - evidence-2
  - what
- id: exec
  source: '0x0786e216d94b5dae9bd0cc502c07c6f774808c93'
  file: forge-lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  lines:
  - 50
  - 51
  has: msg.sender == address(this) ||
  says: execute runs only for the account itself or the EntryPoint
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
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs CALLER == ADDRESS or the immutable EntryPoint, which runs a call only after validateUserOp passes a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "883be9f147fdc55767ee61e908e41d8c2b152463f9cced7beae5226e7513f33a"
related: []
---

## What happens

This account runs Simple7702Account through an EIP-7702 delegation, which keeps working. Its user operations and ERC-1271 answers accept only a signature recovering the account itself; execute runs only for it or the EntryPoint. As real code its key would recover nothing; it holds no ETH.

## Evidence

- The [verified logic](https://etherscan.io/address/0x0786e216d94b5dae9bd0cc502c07c6f774808c93#code) accepts a user operation only when its signature recovers the account itself.
- Its [ERC-1271 answer](https://etherscan.io/address/0x0786e216d94b5dae9bd0cc502c07c6f774808c93#code) uses the same check, and execute runs only for the account itself or the EntryPoint.
- The [account](https://etherscan.io/address/0xba883c1467daa35bd92a029ac0329437ff51e625) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Simple7702Account 0x0786e216d94b5dae9bd0cc502c07c6f774808c93 (verified, eth-infinitism design). _checkSignature (lines 44-46) returns ECDSA.recover(hash, signature) == address(this); _validateSignature for user operations (lines 32-38) and isValidSignature (lines 40-42) use it. _requireForExecute (lines 48-58) lets execute and executeBatch run only for address(this) or the immutable EntryPoint, which calls them only after validateUserOp passes. No owner, stored key or module. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x0786e216d94b5dae9bd0cc502c07c6f774808c93)
- the delegate 0x0786e216d94b5dae9bd0cc502c07c6f774808c93 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xba883c1467daa35bd92a029ac0329437ff51e625: not verified
- Sourcify/Blockscout/Routescan for 0x0786e216d94b5dae9bd0cc502c07c6f774808c93: verified, name Simple7702Account
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Read: the verified source of the delegate (Simple7702Account.sol and the BaseAccount it extends; Etherscan shows the same code flattened).
- Ruled out: the EntryPoint as another signer: it calls execute only after validateUserOp, which runs the own-key check.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == ADDRESS or the immutable EntryPoint, which runs a call only after validateUserOp passes a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.

---
id: contract-e0c4e0c2-7702-own-key-only
format: 2
title: Simple7702Account account can no longer act if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xe0c4e0c29cbf50d0eb6e0057c387eb3904b1eb93"
  name: Simple7702Account
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf337b93b7c9e325e571c468188aa69ce484c4b9f#code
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
  code: '0xe0c4e0c29cbf50d0eb6e0057c387eb3904b1eb93'
  is: delegation
  target: '0xf337b93b7c9e325e571c468188aa69ce484c4b9f'
  says: the account's code is an EIP-7702 delegation to Simple7702Account
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0xe0c4e0c29cbf50d0eb6e0057c387eb3904b1eb93'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe0c4e0c29cbf50d0eb6e0057c387eb3904b1eb93'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: name
  source: '0xf337b93b7c9e325e571c468188aa69ce484c4b9f'
  file: forge-lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 16
  has: 'contract Simple7702Account is BaseAccount, IERC165, IERC1271, ERC1155Holder, ERC721Holder {'
  says: 'the verified logic is Simple7702Account'
  for:
  - name
  - what
- id: own
  source: '0xf337b93b7c9e325e571c468188aa69ce484c4b9f'
  file: forge-lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 45
  has: 'return ECDSA.recover(hash, signature) == address(this);'
  says: 'a signature counts only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0xf337b93b7c9e325e571c468188aa69ce484c4b9f'
  file: forge-lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  lines:
  - 50
  - 51
  has: 'msg.sender == address(this) ||'
  says: 'execute runs only for the account itself or the EntryPoint'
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs CALLER == ADDRESS or the immutable EntryPoint, which runs a call only after validateUserOp passes a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "f85309b653afdec74de965ce349344316c49679bc1c83c3e2e836aa7e219d752"
related: []
---

## What happens

This account runs Simple7702Account through an EIP-7702 delegation, which keeps working. User operations and ERC-1271 checks pass only on a signature recovering the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [verified logic](https://etherscan.io/address/0xf337b93b7c9e325e571c468188aa69ce484c4b9f#code) accepts a signature only when it recovers the account itself.
- Its [execute and executeBatch](https://etherscan.io/address/0xf337b93b7c9e325e571c468188aa69ce484c4b9f#code) run only for the account itself or the EntryPoint, which first checks that signature.
- The [account](https://etherscan.io/address/0xe0c4e0c29cbf50d0eb6e0057c387eb3904b1eb93) delegates to this logic, has nonce 2 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Simple7702Account 0xf337b93b7c9e325e571c468188aa69ce484c4b9f (verified, eth-infinitism). _checkSignature (lines 44-46) requires ECDSA.recover(hash, signature) == address(this); it backs both _validateSignature for ERC-4337 user operations and isValidSignature. _requireForExecute (lines 48-58) lets execute and executeBatch run only when msg.sender is the account or the EntryPoint, and the EntryPoint runs a call only after validateUserOp passes that check. There is no owner, stored key or module. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xf337b93b7c9e325e571c468188aa69ce484c4b9f)
- the delegate 0xf337b93b7c9e325e571c468188aa69ce484c4b9f is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xe0c4e0c29cbf50d0eb6e0057c387eb3904b1eb93: not verified
- Sourcify/Blockscout/Routescan for 0xf337b93b7c9e325e571c468188aa69ce484c4b9f: verified, name Simple7702Account
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read on Etherscan: every signature path goes through _checkSignature.
- Ruled out: another key, owner or module: the contract has no storage of its own beyond the EntryPoint immutable.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == ADDRESS or the immutable EntryPoint, which runs a call only after validateUserOp passes a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.

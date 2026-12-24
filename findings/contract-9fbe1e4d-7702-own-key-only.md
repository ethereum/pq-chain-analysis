---
id: contract-9fbe1e4d-7702-own-key-only
format: 2
title: Token-rescue account stops working if it takes its logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x9fbe1e4dbb8038c79f036ebd1396c48fe5fd09f1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9fbe1e4dbb8038c79f036ebd1396c48fe5fd09f1#code
  proxy_of:
  copies: 2
  family: '0x44bc09dfe30d52faf6e4fb176ca4410c624ed0855fee8a9e137269d3128f29e5'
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
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: bytecode
checks:
- id: deleg
  code: '0x9fbe1e4dbb8038c79f036ebd1396c48fe5fd09f1'
  is: delegation
  target: '0x8b758498a8d521d914e75153cb54c56c8719e2a3'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0x8b758498'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0x9fbe1e4dbb8038c79f036ebd1396c48fe5fd09f1'
  is: 13
  says: 'the account''s transaction nonce is 13: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9fbe1e4dbb8038c79f036ebd1396c48fe5fd09f1'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x8b758498a8d521d914e75153cb54c56c8719e2a3'
  has: 306106a68585856119a7565b6001600160a01b0316036106c25750630b135d3f60e11b
  says: 'only a recovered address equal to ADDRESS reaches the ERC-1271 magic value 0x1626ba7e'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0x8b758498a8d521d914e75153cb54c56c8719e2a3'
  fn: 'isValidSignature(bytes32,bytes)'
  says: the logic has an ERC-1271 isValidSignature
  for:
  - evidence-1
- id: self1
  bytecode: '0x8b758498a8d521d914e75153cb54c56c8719e2a3'
  has: 336001600160a01b037f0000000000000000000000008b758498a8d521d914e75153cb54c56c8719e2a3161461071c576040516282b42960e81b
  says: 'CALLER must equal the logic''s own address held as an immutable, else Unauthorized()'
  for:
  - action
  - evidence-2
  - what
- id: self2
  bytecode: '0x8b758498a8d521d914e75153cb54c56c8719e2a3'
  has: 336001600160a01b037f0000000000000000000000008b758498a8d521d914e75153cb54c56c8719e2a31614611233576040516282b42960e81b
  says: a second account-side function has the same caller check
  for:
  - evidence-2
- id: coord
  bytecode: '0x8b758498a8d521d914e75153cb54c56c8719e2a3'
  has: 8a6001600160a01b0316610bc68288886119a7565b6001600160a01b031614610bed57604051638baa579f60e0
  says: 'the coordinator masks an address argument and compares it with the recovery helper''s result, else InvalidSignature()'
  for:
  - evidence-2
- id: paused
  call: '0x8b758498a8d521d914e75153cb54c56c8719e2a3'
  fn: paused()(bool)
  is: 'false'
  says: the logic's signed path is not paused
  for:
  - what
- id: blocked
  call: '0x8b758498a8d521d914e75153cb54c56c8719e2a3'
  fn: blocked(address)(bool)
  args:
  - '0x9fbe1e4dbb8038c79f036ebd1396c48fe5fd09f1'
  is: 'false'
  says: the logic does not block this account
  for:
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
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
  claims: "080fde564591fd78f29a10701974bc5a98ffa508ef3207d20236e5eb738336d9"
related: []
---

## What happens

This account runs unverified token-rescue logic through an EIP-7702 delegation, which keeps working. Token moves come only from the logic's coordinator, after it checks the account's signature. As real code its key would recover nothing and it could not send transactions, so it could no longer act.

## Evidence

- The [account's logic](https://etherscan.io/address/0x8b758498a8d521d914e75153cb54c56c8719e2a3#code) answers isValidSignature only when the signature recovers the account itself.
- Its [account-side functions](https://etherscan.io/address/0x8b758498a8d521d914e75153cb54c56c8719e2a3#code) accept only the logic's own address as caller, which checks the account's signature first.
- The [account](https://etherscan.io/address/0x9fbe1e4dbb8038c79f036ebd1396c48fe5fd09f1) delegates to this logic, has nonce 13 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0x8b758498a8d521d914e75153cb54c56c8719e2a3 (11,287 bytes), which runs as a coordinator at its own address and as account code at each delegating account. On the account, isValidSignature recovers through helper 0x19a7 and returns the magic value only for ADDRESS (offset 0x69b), and the account-side functions executeMoveERC20 (0x3170437f) and executeRescue (0x6299cbbf) require CALLER to be the logic's own address (offsets 0x6d5, 0x11ec, else Unauthorized()). The coordinator functions run only at that address; moveERC20 requires the recovered signer to equal its account argument (offset 0xbb2, else InvalidSignature()) before calling executeMoveERC20 (offset 0xc23); rescue calls executeRescue after its own checks (offset 0xfeb). A stored owner can pause, block accounts and set the fee wallet. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, the coordinator's calls would fail, and EIP-3607 would stop it sending, so it could no longer act. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x8b758498a8d521d914e75153cb54c56c8719e2a3)
- the delegate 0x8b758498a8d521d914e75153cb54c56c8719e2a3 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x9fbe1e4dbb8038c79f036ebd1396c48fe5fd09f1: not verified
- Sourcify/Blockscout/Routescan for 0x8b758498a8d521d914e75153cb54c56c8719e2a3: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another key on the account side: isValidSignature compares with ADDRESS, and the account-side functions accept only the coordinator, which checks the account's signature.
- Copies: 2 accounts delegate to 0x8b758498a8d521d914e75153cb54c56c8719e2a3 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == the logic's own address on the account's side, and that address calls an account only once the recovered signer equals it. Owner functions write only coordinator storage. As real code the account fails the 0xef0100 check, recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies 2 -> 2 (#3670).

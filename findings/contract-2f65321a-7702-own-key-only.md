---
id: contract-2f65321a-7702-own-key-only
format: 2
title: Rescuefi account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x2f65321aa08e38322fdf3ddc129c8ccca6baf85d"
  name: Rescuefi
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8b768a897c8b0097f6bff5729d73c0ab123eaa57#code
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
  code: '0x2f65321aa08e38322fdf3ddc129c8ccca6baf85d'
  is: delegation
  target: '0x8b768a897c8b0097f6bff5729d73c0ab123eaa57'
  says: 'the account''s code is an EIP-7702 delegation to Rescuefi'
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0x2f65321aa08e38322fdf3ddc129c8ccca6baf85d'
  is: 78
  says: 'the account''s transaction nonce is 78: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2f65321aa08e38322fdf3ddc129c8ccca6baf85d'
  is: '0'
  says: 'the account holds no ETH'
  for:
  - evidence-3
- id: name
  source: '0x8b768a897c8b0097f6bff5729d73c0ab123eaa57'
  file: src/Rescuefi.sol
  line: 26
  has: 'contract Rescuefi {'
  says: 'the verified logic is Rescuefi'
  for:
  - name
  - what
- id: own
  source: '0x8b768a897c8b0097f6bff5729d73c0ab123eaa57'
  file: src/Rescuefi.sol
  line: 630
  has: 'if (_recover(_digest(account, structHash), signature) != account) revert InvalidSignature();'
  says: 'a rescue runs only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x8b768a897c8b0097f6bff5729d73c0ab123eaa57'
  file: src/Rescuefi.sol
  line: 445
  has: 'if (msg.sender != _SELF) revert Unauthorized();'
  says: 'the sweep in the account runs only when the deployed service calls it'
  for:
  - action
  - evidence-2
  - what
- id: erc1271
  source: '0x8b768a897c8b0097f6bff5729d73c0ab123eaa57'
  file: src/Rescuefi.sol
  line: 372
  has: 'if (_recover(hash, signature) == address(this)) return 0x1626ba7e;'
  says: 'the ERC-1271 answer accepts only a signature recovering the account itself'
  for:
  - evidence-2
  - what
- id: paused
  call: '0x8b768a897c8b0097f6bff5729d73c0ab123eaa57'
  fn: paused()(bool)
  is: 'false'
  says: the logic's signed path is not paused
  for:
  - what
- id: blocked
  call: '0x8b768a897c8b0097f6bff5729d73c0ab123eaa57'
  fn: blocked(address)(bool)
  args:
  - '0x2f65321aa08e38322fdf3ddc129c8ccca6baf85d'
  is: 'false'
  says: the logic does not block this account
  for:
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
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
  claims: "87419446acf155141d420b7b1ffd56b240cd3e053774fe3ea04034b189fca1b1"
related: []
---

## What happens

This account runs Rescuefi, a rescue service for exposed keys, through an EIP-7702 delegation, which keeps working. A sponsor sweeps it to a safe address only on a signature recovering the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [verified logic](https://etherscan.io/address/0x8b768a897c8b0097f6bff5729d73c0ab123eaa57#code) runs a rescue only when the signature recovers the account itself.
- Its [sweep](https://etherscan.io/address/0x8b768a897c8b0097f6bff5729d73c0ab123eaa57#code) runs only when called by the deployed service, and its ERC-1271 answer accepts only the account's key.
- The [account](https://etherscan.io/address/0x2f65321aa08e38322fdf3ddc129c8ccca6baf85d) delegates to this logic, has nonce 78 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Rescuefi 0x8b768a897c8b0097f6bff5729d73c0ab123eaa57 (verified). rescue (contract context) checks that the account's code is the 23-byte indicator to this deployment, then requires the recovered EIP-712 signer to equal the account (line 630) and calls executeRescue on the account, which runs only when msg.sender is the deployment (line 445). isValidSignature compares with address(this) (line 372). The stored owner sets fees and pauses, but cannot authorise a rescue. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x8b768a897c8b0097f6bff5729d73c0ab123eaa57)
- the delegate 0x8b768a897c8b0097f6bff5729d73c0ab123eaa57 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x2f65321aa08e38322fdf3ddc129c8ccca6baf85d: not verified
- Sourcify/Blockscout/Routescan for 0x8b768a897c8b0097f6bff5729d73c0ab123eaa57: verified, name Rescuefi
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read (src/Rescuefi.sol): rescue checks the delegation (line 418) and the signer (line 630); executeRescue is gated by msg.sender == _SELF (line 445); isValidSignature (line 372).
- Ruled out: the stored owner as a signer: its functions (lines 475-559) set fees, referrers, pause and blocks; none moves an account's funds.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == the logic's own address on the account's side, and that address calls an account only once the recovered signer equals it. Trust point, not a signer: the stored owner can raise the fee (setFeeBps, line 501) up to 100% after a rescue was signed, since the fee rate is not in the signed struct; the owner cannot start a rescue. As real code the account fails the 0xef0100 check, recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.

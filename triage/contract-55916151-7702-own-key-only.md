---
id: contract-55916151-7702-own-key-only
format: 2
title: Permit2-helper account can no longer act if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x55916151276081684fb899adb0e987b9c09fed53"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x55916151276081684fb899adb0e987b9c09fed53#code
  proxy_of:
  copies: 2
  family: '0xa4932598be7b20ad745faf80c59067e36c252e4b86eac5eaad04503cd928ec54'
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
  code: '0x55916151276081684fb899adb0e987b9c09fed53'
  is: delegation
  target: '0x77f0daa0d6c527876b99b2f6a18484b563608ed3'
  says: the account's code is an EIP-7702 delegation to an unverified Permit2 and WETH helper
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x55916151276081684fb899adb0e987b9c09fed53'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x55916151276081684fb899adb0e987b9c09fed53'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x77f0daa0d6c527876b99b2f6a18484b563608ed3'
  has: '306001600160a01b038216036107265750630b135d3f60e11b'
  says: 'the code subtracts an address from ADDRESS (the account) and, when they are equal, builds the ERC-1271 magic value 0x1626ba7e'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0x77f0daa0d6c527876b99b2f6a18484b563608ed3'
  fn: isValidSignature(bytes32,bytes)
  says: 'the code has the selector of isValidSignature(bytes32,bytes)'
  for:
  - what
- id: permit2
  bytecode: '0x77f0daa0d6c527876b99b2f6a18484b563608ed3'
  has: '6e22d473030f116ddee9f6b43ac78ba39063edd9444b90833061064260'
  says: 'the code pushes the Permit2 address and the selector 0xedd9444b and passes ADDRESS as an argument'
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
reviews: []
related: []
---

## What happens

This account runs an unverified Permit2 helper through an EIP-7702 delegation, which keeps working. Its ERC-1271 check, which Permit2 relies on for its transfers, accepts only the account's own key. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0x77f0daa0d6c527876b99b2f6a18484b563608ed3#code) returns the ERC-1271 magic value only when the recovered signer equals the account's own address.
- The [same code](https://etherscan.io/address/0x77f0daa0d6c527876b99b2f6a18484b563608ed3#code) calls Permit2's permitTransferFrom with the account itself as owner, so Permit2 asks that check.
- The [account](https://etherscan.io/address/0x55916151276081684fb899adb0e987b9c09fed53) delegates to this logic, has nonce 2 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x77f0daa0d6c527876b99b2f6a18484b563608ed3 (bytecode only, 2,678 bytes). Read from a disassembly: isValidSignature recovers (STATICCALL at pc 0x6e6) and returns 0x1626ba7e only when the result equals ADDRESS (SUB at pc 0x70e). Entry 0x0488df3b wraps ETH into WETH, approves Permit2 and calls Permit2.permitTransferFrom (0xedd9444b) with owner = address(this) (pc 0x635), so Permit2 checks the signature through this account's isValidSignature, which is the own key. No stored key or owner was found. The same structure as 0x5ddc2b7e1a5a1a7813b82a6e5a5d15d7be88ffc2, in different bytecode. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x77f0daa0d6c527876b99b2f6a18484b563608ed3)
- the delegate 0x77f0daa0d6c527876b99b2f6a18484b563608ed3 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x55916151276081684fb899adb0e987b9c09fed53: not verified
- Sourcify/Blockscout/Routescan for 0x77f0daa0d6c527876b99b2f6a18484b563608ed3: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key, owner or module: the only recovered address is compared with ADDRESS.
- Copies: 2 accounts delegate to 0x77f0daa0d6c527876b99b2f6a18484b563608ed3 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.

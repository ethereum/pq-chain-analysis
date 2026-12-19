---
id: contract-ef753252-7702-own-key-only
format: 2
title: Batch-transfer account can no longer act if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xef7532523ad21d827f434c6cdd09f43faf5cb2a0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xef7532523ad21d827f434c6cdd09f43faf5cb2a0#code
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
evidence_level: bytecode
checks:
- id: deleg
  code: '0xef7532523ad21d827f434c6cdd09f43faf5cb2a0'
  is: delegation
  target: '0xe2595eca4b4aafe226e24505e9755338f82698bc'
  says: the account's code is an EIP-7702 delegation to an unverified batch transfer helper
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xef7532523ad21d827f434c6cdd09f43faf5cb2a0'
  is: 4
  says: 'the account''s transaction nonce is 4: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xef7532523ad21d827f434c6cdd09f43faf5cb2a0'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: own
  bytecode: '0xe2595eca4b4aafe226e24505e9755338f82698bc'
  has: '8073ffffffffffffffffffffffffffffffffffffffff163073ffffffffffffffffffffffffffffffffffffffff16146103ff576040517f08c379a0'
  says: 'ADDRESS (the account) is compared by EQ with a masked address, else the code reverts with a reason'
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - notes
  - what
- id: sel
  selector: '0xe2595eca4b4aafe226e24505e9755338f82698bc'
  fn: batchTransfer(address[],address[],uint256[],bytes)
  says: 'the code has the selector of batchTransfer'
  for:
  - evidence-2
  - notes
  - what
- id: ecrec
  bytecode: '0xe2595eca4b4aafe226e24505e9755338f82698bc'
  has: '6020604051602081039080840390855afa15'
  says: 'batchTransfer recovers the signer through the ecrecover precompile with all gas'
  for:
  - evidence-1
  - evidence-2
  - notes
  - what
- id: call-eth
  bytecode: '0xe2595eca4b4aafe226e24505e9755338f82698bc'
  has: '5f6040518083038185875af192'
  says: 'the ETH branch of batchTransfer CALLs the recipient with the amount (pc 0x51d-0x528)'
  for:
  - evidence-2
  - what
  - notes
- id: call-tok
  bytecode: '0xe2595eca4b4aafe226e24505e9755338f82698bc'
  has: '6020604051808303815f875af192'
  says: 'the token branch of batchTransfer CALLs the token transfer (pc 0x62e-0x63a)'
  for:
  - evidence-2
  - what
  - notes
- id: xfer
  bytecode: '0xe2595eca4b4aafe226e24505e9755338f82698bc'
  has: '63a9059cbb'
  says: 'batchTransfer uses the ERC-20 transfer selector 0xa9059cbb'
  for:
  - evidence-2
  - what
  - notes
- id: bad-sig
  call: '0xef7532523ad21d827f434c6cdd09f43faf5cb2a0'
  data: '0x119a66ed000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Only admin
  says: 'batchTransfer with an invalid signature reverts Only admin'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xe2595eca4b4aafe226e24505e9755338f82698bc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'the code offers no ERC-1271 path'
  for:
  - what
  - notes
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
- who: "skylenet:T-01a28c2b-918e-7707-b998-0054b0a696e4, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the code recovers the signer through ecrecover and compares it with ADDRESS (pc 0x392-0x3c4) before its only two CALLs; no SSTORE and no ERC-1271 path; an invalid signature reverts"
  claims: "8f7a84e73eee9ade44fda76b9f9c0f055fc405da7c564e06c506f7d00bd74ba2"
related: []
---

## What happens

This account runs an unverified batch transfer helper through an EIP-7702 delegation, which keeps working. A signed batch of transfers runs only when the signature recovers the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0xe2595eca4b4aafe226e24505e9755338f82698bc#code) reverts a signed batchTransfer unless the recovered signer equals the account's own address.
- The [same code](https://etherscan.io/address/0xe2595eca4b4aafe226e24505e9755338f82698bc#code) makes its only two CALLs inside batchTransfer, after the signature check.
- The [account](https://etherscan.io/address/0xef7532523ad21d827f434c6cdd09f43faf5cb2a0) delegates to this logic, has nonce 4 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xe2595eca4b4aafe226e24505e9755338f82698bc (bytecode only, 17,433 bytes). Read from a disassembly: batchTransfer(address[],address[],uint256[],bytes) (0x119a66ed) recovers a signer (STATICCALL at pc 0x376) and requires it to EQ ADDRESS (pc 0x392-0x3c4, else the error string 'Only admin'), then makes the transfers: for a zero token address it CALLs the recipient with the amount (pc 0x528), else it calls the token's transfer(recipient, amount) (selector 0xa9059cbb, CALL at pc 0x63a). The code has no SSTORE; the other eleven selectors are views (SLOADs and STATICCALLs only). No stored key or ERC-1271 path exists. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xe2595eca4b4aafe226e24505e9755338f82698bc)
- the delegate 0xe2595eca4b4aafe226e24505e9755338f82698bc is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xef7532523ad21d827f434c6cdd09f43faf5cb2a0: not verified
- Sourcify/Blockscout/Routescan for 0xe2595eca4b4aafe226e24505e9755338f82698bc: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key, owner or module: the only CALLs are the two in batchTransfer after the recovery check; no SSTORE; the other selectors are views; no ERC-1271.
- Second reading (#3606): the two CALLs (pc 0x528 and 0x63a) are inside batchTransfer after the ecrecover result is compared with ADDRESS; the code has no SSTORE; the other eleven selectors return data through SLOADs and STATICCALLs. As real code the account recovers nothing and cannot send; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3606: second reading from the delegate's bytecode: batchTransfer is the only entry that changes state or moves value; its CALLs follow the recovery check; the other selectors are views; a call with an invalid signature reverts Only admin; checks added.

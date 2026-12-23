---
id: contract-f837e11a-7702-own-key-only
format: 2
title: Batch-call account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xf837e11ad1834a606f526074b5e0d6bca38c165a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf837e11ad1834a606f526074b5e0d6bca38c165a#code
  proxy_of:
  copies: 2
  family: '0xb6b6c5f4e846d0db045da3869e0d7d41217b130c1a5753b2208898001cb85646'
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
  code: '0xf837e11ad1834a606f526074b5e0d6bca38c165a'
  is: delegation
  target: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  says: 'the account''s code is an EIP-7702 delegation to this logic'
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xf837e11ad1834a606f526074b5e0d6bca38c165a'
  is: 119
  says: 'the account''s transaction nonce is 119: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf837e11ad1834a606f526074b5e0d6bca38c165a'
  is: '0'
  says: 'the account holds no ETH'
  for:
  - evidence-3
- id: entry
  bytecode: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  has: '63b0b49641'
  says: 'the code dispatches selector 0xb0b49641'
  for:
  - what
- id: own
  bytecode: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  has: '3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614'
  says: 'ADDRESS (the account) is compared by EQ with a masked address'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  has: '3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614'
  says: 'ADDRESS is compared by EQ with CALLER and the code branches on it'
  for:
  - action
  - evidence-2
  - what
- id: self-sel
  bytecode: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  has: '63353e6aec14'
  says: 'the dispatcher compares the selector with 0x353e6aec, the unsigned batch'
  for:
  - evidence-2
  - what
- id: ecrec
  bytecode: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  has: '6020604051602081039080840390855afa15'
  says: 'the signed batch recovers the signer through the ecrecover precompile'
  for:
  - evidence-1
  - what
- id: chg
  bytecode: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  has: '5f5f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146103ef57'
  says: 'changeOwner loads slot 0 and requires CALLER to equal it, else it reverts'
  for:
  - notes
- id: chgw
  bytecode: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  has: '805f5f6101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff160217905550'
  says: 'changeOwner stores only into slot 0'
  for:
  - notes
- id: owner
  storage: '0xf837e11ad1834a606f526074b5e0d6bca38c165a'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the account storage slot 0 is address 0; changeOwner cannot pass its gate'
  for:
  - notes
- id: sweep
  bytecode: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  has: '5f4790505f8111610195576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161018c90610ec4565b60405180910390fd5b5f7f0000000000000000000000008127401a2550e327e8205b13870ef3391a80094a73ffffffffffffffffffffffffffffffffffffffff16826040516101da90610f0f565b5f6040518083038185875af1'
  says: 'the fallback checks SELFBALANCE and CALLs the fixed recipient 0x8127401a2550e327e8205b13870ef3391a80094a'
  for:
  - notes
- id: recip
  call: '0xf837e11ad1834a606f526074b5e0d6bca38c165a'
  data: '0x66d003ac'
  is: '0x0000000000000000000000008127401a2550e327e8205b13870ef3391a80094a'
  says: 'the account view 0x66d003ac returns the fixed recipient 0x8127401a2550e327e8205b13870ef3391a80094a'
  for:
  - notes
- id: batch-nonce
  call: '0xf837e11ad1834a606f526074b5e0d6bca38c165a'
  data: '0xaffed0e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: 'the account batch nonce in slot 1 is 2'
  for:
  - notes
- id: no-1271
  selector: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'the code offers no ERC-1271 path'
  for:
  - what
  - notes
- id: bad-sig
  call: '0xf837e11ad1834a606f526074b5e0d6bca38c165a'
  data: '0xb0b4964100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412ff6bd56e3c0fd8b8061ad7f3ceece2f9e9df706e7d675faa994ea930207b20d409b98e0a8883adb6eaf4c91e2383ae6ac50d7e1cf913d8b7b3955f682eba4cf1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid signature
  says: 'a signed batch with a signature from a different key reverts Invalid signature'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call
  call: '0xf837e11ad1834a606f526074b5e0d6bca38c165a'
  data: '0x353e6aec00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid authority
  says: 'the unsigned batch from an outside sender reverts Invalid authority'
  for:
  - action
  - evidence-2
  - what
- id: chg-call
  call: '0xf837e11ad1834a606f526074b5e0d6bca38c165a'
  data: '0xa6f9dae1000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Caller is not owner
  says: 'changeOwner from a non-owner reverts Caller is not owner'
  for:
  - notes
- id: sweep-call
  call: '0xf837e11ad1834a606f526074b5e0d6bca38c165a'
  data: '0xdeadbeef'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: No ETH to sweep
  says: 'the fallback reverts No ETH to sweep: the account holds no ETH'
  for:
  - notes
  - evidence-3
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
- who: "skylenet:T-01a28c2b-918e-7707-b998-0054b0a696e4, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the bytecode requires ECDSA.recover == ADDRESS for a signed batch and CALLER == ADDRESS for the unsigned batch; changeOwner's gate is address 0 and the fallback pays only the fixed recipient"
  claims: "010c8f77f8d0c3d426a70d2cb3dc9fb719ab4e0e7c2019e4040f377cf397ec6b"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A signed batch needs a signature recovering the account itself; an unsigned batch needs its own call. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x2287bebc41fd56b30ea0cfc278b91de503015148#code) compares the recovered signer of a batch with the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0x2287bebc41fd56b30ea0cfc278b91de503015148#code) runs only when the account calls itself.
- The [account](https://etherscan.io/address/0xf837e11ad1834a606f526074b5e0d6bca38c165a) delegates to this logic, has nonce 119 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA with the EIP-7702 indicator to 0x2287bebc41fd56b30ea0cfc278b91de503015148 (unverified, 6,241 bytes). Read from a disassembly: the unsigned batch 0x353e6aec requires CALLER == ADDRESS (pc 0x29b-0x2c9, else 'Invalid authority'); the signed batch 0xb0b49641 hashes the nonce and calls with the eth-signed prefix, recovers a signer (STATICCALL at pc 0xb8e) and requires it to EQ ADDRESS (pc 0x683-0x6b1, else 'Invalid signature'). changeOwner(address) 0xa6f9dae1 requires CALLER == slot 0 (pc 0x362-0x3b4) and writes only slot 0 (pc 0x515); slot 0 is address 0 on this account, so it cannot run. The fallback and receive send the ETH balance to the fixed recipient 0x8127401a2550e327e8205b13870ef3391a80094a (pc 0x150-0x1e7), which needs no key and grants none. No ERC-1271 path exists. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover returns nothing and EIP-3607 stops it sending, so it could no longer act. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x2287bebc41fd56b30ea0cfc278b91de503015148)
- the delegate 0x2287bebc41fd56b30ea0cfc278b91de503015148 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xf837e11ad1834a606f526074b5e0d6bca38c165a: not verified
- Sourcify/Blockscout/Routescan for 0x2287bebc41fd56b30ea0cfc278b91de503015148: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Bytecode read: signer check at pc 0x683-0x6b1; self gate at 0x29b-0x2c9.
- Ruled out: the stored owner as a signer: slot 0 gates only changeOwner and is address 0 here; the fallback pays only the fixed recipient.
- At the block: account slot 0 is address 0, batch nonce (slot 1) is 2, view 0x66d003ac returns 0x8127401a..., fallback reverts No ETH to sweep.
- Second reading (#3606): every bytecode path to SSTORE or CALL, per selector, needs a signature recovering ADDRESS or CALLER == ADDRESS; changeOwner needs CALLER == slot 0 and writes only slot 0; the fallback sends ETH to 0x8127401a...; no ERC-1271. As real code the account recovers nothing and cannot send; this settles the replay question.
- Copies: 2 accounts delegate to 0x2287bebc41fd56b30ea0cfc278b91de503015148 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3606: second reading from the bytecode: every value-moving path requires the account's own key or its own call; slot 0 gates only changeOwner and is address 0 here; the fallback sends ETH to 0x8127401a...; `copies` (2) is the finder's scan count until its list is published.

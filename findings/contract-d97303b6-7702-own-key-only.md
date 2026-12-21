---
id: contract-d97303b6-7702-own-key-only
format: 2
title: Batch-signing account can no longer act if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xd97303b627563aef52adf26878c57534f4079a47"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd97303b627563aef52adf26878c57534f4079a47#code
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
  code: '0xd97303b627563aef52adf26878c57534f4079a47'
  is: delegation
  target: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  says: the account's code is an EIP-7702 delegation to an unverified batch executor
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xd97303b627563aef52adf26878c57534f4079a47'
  is: 50
  says: 'the account''s transaction nonce is 50: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd97303b627563aef52adf26878c57534f4079a47'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: bal-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd97303b627563aef52adf26878c57534f4079a47'
  is: '945282'
  says: the account holds 0.000000000000945282 SHIB
  for:
  - evidence-3
- id: own
  bytecode: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  has: '3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146106f0576040517f08c379a0'
  says: 'ADDRESS (the account) is compared by EQ with a masked address, else the code reverts with a reason'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  has: '3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461030857'
  says: 'ADDRESS is compared by EQ with CALLER and the code jumps only when they match'
  for:
  - action
  - evidence-2
  - what
- id: entry
  bytecode: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  has: '63b0b49641'
  says: 'the code pushes the selector 0xb0b49641, the signed batch entry'
  for:
  - what
- id: self-sel
  bytecode: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  has: '63353e6aec14'
  says: 'the dispatcher compares the selector with 0x353e6aec, the unsigned batch'
  for:
  - evidence-2
  - what
- id: ecrec
  bytecode: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  has: '6020604051602081039080840390855afa15'
  says: 'the signed batch recovers the signer through the ecrecover precompile'
  for:
  - evidence-1
  - what
- id: chg
  bytecode: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  has: '5f5f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146103ef57'
  says: 'changeOwner loads slot 0 and requires CALLER to equal it, else it reverts'
  for:
  - notes
- id: chgw
  bytecode: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  has: '805f5f6101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff160217905550'
  says: 'changeOwner stores only into slot 0'
  for:
  - notes
- id: owner
  storage: '0xd97303b627563aef52adf26878c57534f4079a47'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the account storage slot 0 is address 0; changeOwner cannot pass its gate'
  for:
  - notes
- id: sweep
  bytecode: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  has: '5f4790505f8111610195576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161018c90610ec4565b60405180910390fd5b5f7f0000000000000000000000000afcf7828ea8ba77f8568d8616e708740f41f84c73ffffffffffffffffffffffffffffffffffffffff16826040516101da90610f0f565b5f6040518083038185875af1'
  says: 'the fallback checks SELFBALANCE and CALLs the fixed recipient 0x0afcf7828ea8ba77f8568d8616e708740f41f84c'
  for:
  - notes
- id: recip
  call: '0xd97303b627563aef52adf26878c57534f4079a47'
  data: '0x66d003ac'
  is: '0x0000000000000000000000000afcf7828ea8ba77f8568d8616e708740f41f84c'
  says: 'the account view 0x66d003ac returns the fixed recipient 0x0afcf7828ea8ba77f8568d8616e708740f41f84c'
  for:
  - notes
- id: batch-nonce
  call: '0xd97303b627563aef52adf26878c57534f4079a47'
  data: '0xaffed0e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the account batch nonce in slot 1 is 0'
  for:
  - notes
- id: no-1271
  selector: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'the code offers no ERC-1271 path'
  for:
  - what
  - notes
- id: bad-sig
  call: '0xd97303b627563aef52adf26878c57534f4079a47'
  data: '0xb0b496410000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b416815446dc1d53081123c53adbf4be38f036a2e9d09fb70347355e9b37d9c705e1d3bf4d85e4a0a917d6cc6121ea6d5815501064e2acd0720f0c6c8c80b8ae1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid signature
  says: 'a signed batch with a signature from a different key reverts Invalid signature'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call
  call: '0xd97303b627563aef52adf26878c57534f4079a47'
  data: '0x353e6aec00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid authority
  says: 'the unsigned batch from an outside sender reverts Invalid authority'
  for:
  - action
  - evidence-2
  - what
- id: chg-call
  call: '0xd97303b627563aef52adf26878c57534f4079a47'
  data: '0xa6f9dae1000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Caller is not owner
  says: 'changeOwner from a non-owner reverts Caller is not owner'
  for:
  - notes
- id: sweep-call
  call: '0xd97303b627563aef52adf26878c57534f4079a47'
  data: '0xdeadbeef'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: No ETH to sweep
  says: 'the fallback reverts No ETH to sweep: the account holds no ETH'
  for:
  - notes
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: the bytecode requires ECDSA.recover == ADDRESS for a signed batch and CALLER == ADDRESS for the unsigned batch; changeOwner's gate is address 0 and the fallback pays only the fixed recipient"
  claims: "e62bf6d41bf6d0ffafadf6d59c89c28a5d56391bf469bdc83a789f317215a013"
related: []
---

## What happens

This account runs an unverified batch executor through an EIP-7702 delegation, which keeps working. A batch runs only on a signature recovering the account itself, or when the account calls itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0x13c61554d839c15554693878b6b34ef805cd74d9#code) runs a signed batch only when the recovered signer equals the account's own address.
- The [same code](https://etherscan.io/address/0x13c61554d839c15554693878b6b34ef805cd74d9#code) runs its unsigned batch only when the account calls itself.
- The [account](https://etherscan.io/address/0xd97303b627563aef52adf26878c57534f4079a47) delegates to this logic, has nonce 50 and holds no ETH and 0.000000000000945282 SHIB.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x13c61554d839c15554693878b6b34ef805cd74d9 (bytecode only, 6,241 bytes). Read from a disassembly: the unsigned batch 0x353e6aec requires CALLER == ADDRESS (pc 0x29b-0x2c9, else 'Invalid authority'); the signed batch 0xb0b49641 hashes the calls with the slot-1 nonce and the eth-signed prefix, recovers a signer (STATICCALL at pc 0xb8e) and requires it to EQ ADDRESS (pc 0x683-0x6b1, else 'Invalid signature'). changeOwner(address) 0xa6f9dae1 requires CALLER == the slot-0 owner (pc 0x362-0x3b4) and writes only slot 0 (pc 0x515); slot 0 is address 0 on this account, so it cannot run. The fallback and receive send the whole ETH balance to the fixed recipient 0x0afcf7828ea8ba77f8568d8616e708740f41f84c (pc 0x150-0x1e7), which needs no key and grants none. No ERC-1271 path exists. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover returns nothing for it and EIP-3607 stops it sending, so it could no longer act. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x13c61554d839c15554693878b6b34ef805cd74d9)
- the delegate 0x13c61554d839c15554693878b6b34ef805cd74d9 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xd97303b627563aef52adf26878c57534f4079a47: not verified
- Sourcify/Blockscout/Routescan for 0x13c61554d839c15554693878b6b34ef805cd74d9: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- At the block: account slot 0 is address 0, batch nonce (slot 1) is 0, view 0x66d003ac returns 0x0afcf782..., fallback reverts No ETH to sweep.
- Ruled out: another key: slot 0 gates only changeOwner and is address 0 here; the signed path compares the recovered address with ADDRESS; the fallback pays only the fixed recipient.
- Second reading (#3606): every bytecode path to SSTORE or CALL, per selector with its comparisons, needs a signature recovering ADDRESS or CALLER == ADDRESS; changeOwner needs CALLER == slot 0 and writes only slot 0; the fallback sends ETH to the fixed address 0x0afcf782...; no ERC-1271. As real code the account recovers nothing and cannot send; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3606: second reading from the delegate's bytecode: every value-moving path requires the account's own key or its own call; slot 0 gates only changeOwner and is address 0 here; the fallback sends ETH to 0x0afcf782...; balance check now names the SHIB it holds.

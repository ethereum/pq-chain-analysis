---
id: contract-ccdc45f3-7702-own-key-only
format: 2
title: Sweep-signing account can no longer act if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xccdc45f3f83da87b6aa43a27414e56bbb77f8430"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xccdc45f3f83da87b6aa43a27414e56bbb77f8430#code
  proxy_of:
  copies: 3
  family: '0xa269e72864698406faa623a1840ada5c922347d5936584c40024da46f157e51a'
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
  code: '0xccdc45f3f83da87b6aa43a27414e56bbb77f8430'
  is: delegation
  target: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  says: the account's code is an EIP-7702 delegation to an unverified batch executor with a signed sweep
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xccdc45f3f83da87b6aa43a27414e56bbb77f8430'
  is: 5
  says: 'the account''s transaction nonce is 5: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xccdc45f3f83da87b6aa43a27414e56bbb77f8430'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  has: '6001600160a01b038116301461031f5760405162461bcd'
  says: 'the code compares an address with ADDRESS (the account) and otherwise reverts with a reason'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sweep
  selector: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  fn: sweep(address,bytes)
  says: 'the code has the selector of sweep(address,bytes)'
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  has: '3330146100d25760405162461bcd'
  says: 'the code compares CALLER with ADDRESS and otherwise reverts with a reason'
  for:
  - action
  - evidence-2
  - what
- id: exec
  selector: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  fn: execute((address,uint256,bytes)[])
  says: 'the code has the selector of execute(calls)'
  for:
  - evidence-2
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
- id: sweep-nonce
  call: '0xccdc45f3f83da87b6aa43a27414e56bbb77f8430'
  data: '0xaffed0e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the sweep nonce in slot 0 is 1 at the block
  for:
  - notes
- id: ecrec
  bytecode: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  has: '6020604051602081039080840390855afa15'
  says: sweep recovers the signer through the ecrecover precompile
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  has: '19457468657265756d205369676e6564204d6573736167653a0a3332'
  says: sweep hashes the eth-signed message prefix
  for:
  - evidence-1
  - what
- id: call-bal
  bytecode: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  has: '4780156103cc575f886001600160a01b0316826040515f6040518083038185875a'
  says: after bumping the nonce, sweep checks SELFBALANCE and CALLs the signed recipient
  for:
  - evidence-1
  - notes
- id: no-1271
  selector: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - what
  - notes
- id: exec-call
  call: '0xccdc45f3f83da87b6aa43a27414e56bbb77f8430'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Not authorized
  says: execute from an outside sender reverts Not authorized
  for:
  - action
  - evidence-2
  - what
- id: exec-run
  call: '0xccdc45f3f83da87b6aa43a27414e56bbb77f8430'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xccdc45f3f83da87b6aa43a27414e56bbb77f8430'
  is: '0x'
  says: execute succeeds when the account calls itself
  for:
  - action
  - evidence-2
  - what
- id: bad-sig
  call: '0xccdc45f3f83da87b6aa43a27414e56bbb77f8430'
  data: '0xd96b6eb200000000000000000000000000000000000000000000000000000000000000b100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041a3eb8a3051b84c92c81278bac5dc78fd5e2ac6a81052422e66857cce4f8db5ed1fb707adf6fffd4da49a83cd6b99708ef135fda19abb51a38afc6c8aa7d032161b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid signature
  says: sweep with a signature from another key reverts Invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28d67-cb5d-747c-85ec-d07e05ec2967, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires CALLER == ADDRESS; sweep binds the recipient and nonce in an eth-signed digest, recovers through ecrecover and requires ADDRESS before sending the balance; calls confirm the guards; no stored key or ERC-1271 path exists."
  claims: "01bca2dd27bff444ae71cb29cda36b2cf3f6cff80ec0e5c1eb1a1514f2185087"
related: []
---

## What happens

This account runs an unverified batch executor through an EIP-7702 delegation, which keeps working. A batch runs only when the account calls itself, and a sweep only on a signature recovering the account. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0x2d7c4472ce9b00093d6ead19bde6b56deb799309#code) runs a signed sweep only when the recovered signer equals the account's own address.
- The [same code](https://etherscan.io/address/0x2d7c4472ce9b00093d6ead19bde6b56deb799309#code) runs execute(calls) only when the account calls itself.
- The [account](https://etherscan.io/address/0xccdc45f3f83da87b6aa43a27414e56bbb77f8430) delegates to this logic, has nonce 5 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x2d7c4472ce9b00093d6ead19bde6b56deb799309 (bytecode only, 2,097 bytes). Read from a disassembly: execute((address,uint256,bytes)[]) requires msg.sender == address(this) (pc 0x8e). sweep(address,bytes) hashes abi.encodePacked(nonce in slot 0, recipient) with the EIP-191 prefix, recovers the signer (STATICCALL at pc 0x5c6), requires it to EQ ADDRESS (pc 0x2de), else reverts with "Invalid signature", then bumps the nonce in slot 0 (1 at the block) and sends the balance. No stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 3 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x2d7c4472ce9b00093d6ead19bde6b56deb799309)
- the delegate 0x2d7c4472ce9b00093d6ead19bde6b56deb799309 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xccdc45f3f83da87b6aa43a27414e56bbb77f8430: not verified
- Sourcify/Blockscout/Routescan for 0x2d7c4472ce9b00093d6ead19bde6b56deb799309: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key, owner or module: the only recovered address is compared with ADDRESS.
- Copies: 3 accounts delegate to 0x2d7c4472ce9b00093d6ead19bde6b56deb799309 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- At the block the sweep nonce in slot 0 is 1; execute reverts Not authorized from an outside sender and succeeds from the account itself; sweep with another key's signature reverts Invalid signature; no stored key or ERC-1271.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3625: second reading from the bytecode and calls at the block: every path to CALL or SSTORE needs a signature recovering the account or the account's own call; sweep binds the recipient and nonce in its eth-signed digest and sends the balance only after the recovery check; no stored key or ERC-1271; as real code the account recovers nothing and cannot send, which settles the replay question.
- 2026-12-24: copies stay 3, every account on the delegate at block 26,650,000 (#3670).

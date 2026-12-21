---
id: contract-e381c59b-7702-own-key-only
format: 2
title: BatchCallAndSponsor account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xe381c59bb3055afda99166361a02b5a8dd9e289d"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x73e16effc32df9e232b753e07dc925f450f6eeb2#code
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
  code: '0xe381c59bb3055afda99166361a02b5a8dd9e289d'
  is: delegation
  target: '0x73e16effc32df9e232b753e07dc925f450f6eeb2'
  says: 'the account''s code is an EIP-7702 delegation to BatchCallAndSponsor'
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0xe381c59bb3055afda99166361a02b5a8dd9e289d'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe381c59bb3055afda99166361a02b5a8dd9e289d'
  is: '0'
  says: 'the account holds no ETH'
  for:
  - evidence-3
- id: name
  source: '0x73e16effc32df9e232b753e07dc925f450f6eeb2'
  file: BatchCallAndSponsor.sol
  line: 22
  has: 'contract BatchCallAndSponsor {'
  says: 'the verified logic is BatchCallAndSponsor'
  for:
  - name
  - what
- id: own
  source: '0x73e16effc32df9e232b753e07dc925f450f6eeb2'
  file: BatchCallAndSponsor.sol
  lines:
  - 59
  - 60
  has: 'require(recovered == address(this), "Invalid signature");'
  says: 'a signed batch runs only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: self
  source: '0x73e16effc32df9e232b753e07dc925f450f6eeb2'
  file: BatchCallAndSponsor.sol
  line: 72
  has: 'require(msg.sender == address(this), "Invalid authority");'
  says: 'an unsigned batch runs only when the account calls itself'
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x73e16effc32df9e232b753e07dc925f450f6eeb2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'the logic offers no ERC-1271 path'
  for:
  - what
  - notes
- id: bad-sig
  call: '0xe381c59bb3055afda99166361a02b5a8dd9e289d'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041866152cac13049277d17efe33fa2c88d555e3baacba5d4646c6ce821809777746773611769f748d4f8ee09ce9b75d84eea223c29906100bb7c05bf683f64b9821c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid signature
  says: 'a signed batch with a signature from a different key reverts Invalid signature'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call
  call: '0xe381c59bb3055afda99166361a02b5a8dd9e289d'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid authority
  says: 'the unsigned batch from an outside sender reverts Invalid authority'
  for:
  - action
  - evidence-2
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
- who: "skylenet:T-01a28c2b-918e-7707-b998-0054b0a696e4, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BatchCallAndSponsor.sol requires recovered == address(this) (lines 59-60) and msg.sender == address(this) (line 72); wrong-key and outside calls revert as checked"
  claims: "f6042742f05554574cdba06043f5e4017c11a84b10076f67388d4e1778b38c52"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [verified logic](https://eth.blockscout.com/address/0x73e16effc32df9e232b753e07dc925f450f6eeb2?tab=contract) (verified on Blockscout/Routescan, not on Etherscan) runs a signed batch only when the signature recovers the account itself.
- The [logic](https://eth.blockscout.com/address/0x73e16effc32df9e232b753e07dc925f450f6eeb2?tab=contract) runs an unsigned batch only on the account's own call.
- The [account](https://etherscan.io/address/0xe381c59bb3055afda99166361a02b5a8dd9e289d) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x73e16effc32df9e232b753e07dc925f450f6eeb2 (verified on Blockscout/Routescan, not on Etherscan). execute(calls, signature) (0x6171d1c9) hashes the batch with the stored nonce (1 on this account), recovers the signer with ECDSA and requires it to equal address(this) (lines 59-60). execute(calls) (0x3f707e6b, line 72) runs a batch only when msg.sender is the account itself. The only state is the batch nonce; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x73e16effc32df9e232b753e07dc925f450f6eeb2)
- the delegate 0x73e16effc32df9e232b753e07dc925f450f6eeb2 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xe381c59bb3055afda99166361a02b5a8dd9e289d: not verified
- Sourcify/Blockscout/Routescan for 0x73e16effc32df9e232b753e07dc925f450f6eeb2: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read (BatchCallAndSponsor.sol, verified on Blockscout/Routescan): the signed path compares the recovered address with address(this) (lines 59-60); the unsigned path requires msg.sender == address(this) (line 72); the only storage is the nonce (1 on this account).
- Ruled out: another key, owner or module: no state beside the nonce and no ERC-1271 function.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas to the precompile.
- Second reading (#3606): the source and calls at the block: the signed batch requires ECDSA.recover == address(this) (lines 59-60); the unsigned batch requires msg.sender == address(this) (line 72); no ERC-1271; a signature from a different key reverts Invalid signature and the unsigned batch from an outside sender reverts Invalid authority. As real code the account recovers nothing and cannot send; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3606: second reading from the verified source and calls at the block: signed and unsigned paths require the account's own key or its own call; Evidence now links the source on Blockscout/Routescan; checks for the signature and authority guards added.

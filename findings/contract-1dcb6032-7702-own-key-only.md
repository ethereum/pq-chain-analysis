---
id: contract-1dcb6032-7702-own-key-only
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
  address: "0x1dcb6032d00f6bc0b8b8914f121671f06c34b6f0"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x04533806720c4375d7dace794a7a177f7d1ed59c#code
  proxy_of:
  copies: 2
  family: '0x850ca37f7aded8d33da84702a5afbe8924db3c22cc9d0e444764fb34a5f205da'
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
  code: '0x1dcb6032d00f6bc0b8b8914f121671f06c34b6f0'
  is: delegation
  target: '0x04533806720c4375d7dace794a7a177f7d1ed59c'
  says: 'the account''s code is an EIP-7702 delegation to BatchCallAndSponsor'
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0x1dcb6032d00f6bc0b8b8914f121671f06c34b6f0'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1dcb6032d00f6bc0b8b8914f121671f06c34b6f0'
  is: '0'
  says: 'the account holds no ETH'
  for:
  - evidence-3
- id: name
  source: '0x04533806720c4375d7dace794a7a177f7d1ed59c'
  file: src/BatchCallAndSponsor.sol
  line: 22
  has: 'contract BatchCallAndSponsor {'
  says: 'the verified logic is BatchCallAndSponsor'
  for:
  - name
  - what
- id: own
  source: '0x04533806720c4375d7dace794a7a177f7d1ed59c'
  file: src/BatchCallAndSponsor.sol
  lines:
  - 77
  - 78
  has: 'require(recovered == address(this), InvalidSignature());'
  says: 'a signed batch runs only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: self
  source: '0x04533806720c4375d7dace794a7a177f7d1ed59c'
  file: src/BatchCallAndSponsor.sol
  line: 90
  has: 'require(msg.sender == address(this), InvalidAuthority());'
  says: 'an unsigned batch runs only when the account calls itself'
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
- id: sel-signed
  selector: '0x04533806720c4375d7dace794a7a177f7d1ed59c'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the logic has the signed batch entry execute(calls, signature)
  for:
  - what
- id: sel-self
  selector: '0x04533806720c4375d7dace794a7a177f7d1ed59c'
  fn: execute((address,uint256,bytes)[])
  says: the logic has the unsigned batch entry execute(calls)
  for:
  - what
- id: batch-nonce
  call: '0x1dcb6032d00f6bc0b8b8914f121671f06c34b6f0'
  fn: nonce()(uint256)
  is: '0'
  says: the account batch nonce is 0 at the block
  for:
  - notes
- id: bad-sig
  call: '0x1dcb6032d00f6bc0b8b8914f121671f06c34b6f0'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a3eb8a3051b84c92c81278bac5dc78fd5e2ac6a81052422e66857cce4f8db5ed1fb707adf6fffd4da49a83cd6b99708ef135fda19abb51a38afc6c8aa7d032161b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: '0x8baa579f'
  says: a signed batch with a signature from another key reverts InvalidSignature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call
  call: '0x1dcb6032d00f6bc0b8b8914f121671f06c34b6f0'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: '0xded4370e'
  says: the unsigned batch from an outside sender reverts InvalidAuthority
  for:
  - action
  - evidence-2
  - what
- id: self-run
  call: '0x1dcb6032d00f6bc0b8b8914f121671f06c34b6f0'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1dcb6032d00f6bc0b8b8914f121671f06c34b6f0'
  is: '0x'
  says: the unsigned batch succeeds when the account calls itself
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x04533806720c4375d7dace794a7a177f7d1ed59c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - what
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: The verified BatchCallAndSponsor requires ECDSA.recover == address(this) for signed batches and msg.sender == address(this) for unsigned batches; calls at the block confirm the guards and no stored key or ERC-1271 path exists."
  claims: "5c01663c8ea59f712817feb07063ee8d9191c36101917cf024fd91f9afc6f6dd"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [verified logic](https://etherscan.io/address/0x04533806720c4375d7dace794a7a177f7d1ed59c#code) runs a signed batch only when the signature recovers the account itself.
- The [logic](https://etherscan.io/address/0x04533806720c4375d7dace794a7a177f7d1ed59c#code) runs an unsigned batch only on the account's own call.
- The [account](https://etherscan.io/address/0x1dcb6032d00f6bc0b8b8914f121671f06c34b6f0) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x04533806720c4375d7dace794a7a177f7d1ed59c (verified). execute(calls, signature) (0x6171d1c9) hashes the batch with the stored nonce, recovers the signer with ECDSA and requires it to equal address(this) (lines 77-78). execute(calls) (0x3f707e6b, line 90) runs a batch only when msg.sender is the account itself. The only state is the batch nonce (0 at the block); there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x04533806720c4375d7dace794a7a177f7d1ed59c)
- the delegate 0x04533806720c4375d7dace794a7a177f7d1ed59c is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x1dcb6032d00f6bc0b8b8914f121671f06c34b6f0: not verified
- Sourcify/Blockscout/Routescan for 0x04533806720c4375d7dace794a7a177f7d1ed59c: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read (src/BatchCallAndSponsor.sol): the signed path compares the recovered address with address(this) (lines 77-78); the unsigned path requires msg.sender == address(this) (line 90); the only storage is the nonce.
- Ruled out: another key, owner or module: no state beside the nonce and no ERC-1271 function.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas to the precompile.
- Copies: 2 accounts delegate to 0x04533806720c4375d7dace794a7a177f7d1ed59c at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- At the block the batch nonce is 0; a signed batch with a signature from another key reverts InvalidSignature(), an outside call to the unsigned batch reverts InvalidAuthority(), and the unsigned batch succeeds from the account itself.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3625: second reading from the verified source and calls at the block: every path to CALL or SSTORE needs a signature recovering the account or the account's own call; no stored key or ERC-1271; guards exercised; as real code the account recovers nothing and cannot send, which settles the replay question.
- 2026-12-24: copies stay 2, every account on the delegate at block 26,650,000 (#3670).

---
id: contract-16bd096d-7702-own-key-only
format: 2
title: Account's own-key-only batch logic locks its funds if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x16bd096d6d73e3c846d607c89b34a7df0d8e765a"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd0f210c83b4b3ebf75efd8e2654c75c29451763f#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x16bd096d6d73e3c846d607c89b34a7df0d8e765a'
  is: delegation
  target: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  says: the account's code is an EIP-7702 delegation to unverified batch logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x16bd096d6d73e3c846d607c89b34a7df0d8e765a'
  is: 101
  says: 'the account''s transaction nonce is 101: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x16bd096d6d73e3c846d607c89b34a7df0d8e765a'
  is: '3333160150449015'
  says: the account holds 0.00333 ETH
  for:
  - evidence-3
- id: sel-signed
  selector: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the logic has the signed batch entry execute(calls, signature)
  for:
  - what
- id: sel-self
  selector: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  fn: execute((address,uint256,bytes)[])
  says: the logic has the unsigned batch entry execute(calls)
  for:
  - evidence-2
- id: name
  source: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  file: EIP7702Batch.sol
  line: 22
  has: 'contract BatchCallAndSponsor {'
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
- id: own
  source: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  file: EIP7702Batch.sol
  lines:
  - 59
  - 60
  has: 'require(recovered == address(this), "Invalid signature");'
  says: a signed batch runs only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  file: EIP7702Batch.sol
  line: 72
  has: 'require(msg.sender == address(this), "Invalid authority");'
  says: an unsigned batch runs only when the account calls itself
  for:
  - action
  - evidence-2
  - what
- id: msg
  bytecode: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  has: 496e76616c6964207369676e6174757265
  says: the code holds the revert text 'Invalid signature'
  for:
  - notes
- id: no-1271
  selector: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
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
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x16bd096d6d73e3c846d607c89b34a7df0d8e765a'
  is: '167'
  says: the account holds 0.000167 USDT
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EIP7702Batch.sol requires recovered == address(this) (lines 59-60) and msg.sender == address(this) (line 72); the USDT balance matches the block"
  claims: "f093b8ba4b00cc149e6a4b7163a283ce06f4e077bd62b34872d7fa84bc19d218"
related: []
---

## What happens

This account delegates to batch logic that runs a sponsored batch only when the signature recovers the account itself, or when the account calls itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [logic](https://eth.blockscout.com/address/0xd0f210c83b4b3ebf75efd8e2654c75c29451763f?tab=contract) (verified on Blockscout/Routescan, not on Etherscan) compares the recovered signer with the address the code runs at, and reverts otherwise.
- Its [unsigned batch](https://eth.blockscout.com/address/0xd0f210c83b4b3ebf75efd8e2654c75c29451763f?tab=contract) runs only when the account calls itself.
- The [account](https://etherscan.io/address/0x16bd096d6d73e3c846d607c89b34a7df0d8e765a) delegates to this logic, has nonce 101 and holds 0.00333 ETH and 0.000167 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xd0f210c83b4b3ebf75efd8e2654c75c29451763f (verified on Blockscout/Routescan as EIP7702Batch.sol, not on Etherscan, 4,624 bytes), a build of the BatchCallAndSponsor design with three entries: execute(calls, signature) 0x6171d1c9, execute(calls) 0x3f707e6b and nonce(). The signed entry hashes the batch with the nonce, recovers the signer (eth-signed digest) and compares it with ADDRESS (EQ at pc 0x02a9), else reverts with a string ('Invalid signature' is in the code). execute(calls) requires CALLER == ADDRESS (EQ at pc 0x00cb). No stored key, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xd0f210c83b4b3ebf75efd8e2654c75c29451763f)
- the delegate 0xd0f210c83b4b3ebf75efd8e2654c75c29451763f is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x16bd096d6d73e3c846d607c89b34a7df0d8e765a: not verified
- Sourcify/Blockscout/Routescan for 0xd0f210c83b4b3ebf75efd8e2654c75c29451763f: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 1 priced token = $5
- Read: the source verified on Blockscout/Routescan (EIP7702Batch.sol: lines 59-60, 72) and the disassembly of the delegate's runtime code at block 26,650,000; the dispatcher has three selectors (0x3f707e6b, 0x6171d1c9, 0xaffed0e0 nonce()).
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the delegate's source (EIP7702Batch.sol) is verified on Blockscout/Routescan, not on Etherscan, so the card now reads verified and links it; balance check now names the priced token it holds.

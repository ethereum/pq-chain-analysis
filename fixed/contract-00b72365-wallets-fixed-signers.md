---
id: contract-00b72365-wallets-fixed-signers
format: 2
title: Multisig owners cannot be replaced if their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if three of its five owners move their accounts to real code; then nothing it holds can
  leave.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  code: bytecode
  code_url: https://etherscan.io/address/0x00b7236575162e7ab49e86b9ba86906e6e0f60a1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move anything the wallet holds to a new wallet before a third owner moves its account to real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  has: 6080604052600436106100595760003560e01c8063336444381461006857806342cde4e8146100a5578063a0ab9653146100d0578063aa5df9e2146100f9578063affed0e014610136578063ed24911d1461016157610063565b3661006357600080fd5b600080fd
  says: the dispatcher has exactly six functions and reverts on any other call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  has: 6000805b6001548110156105c65760006001848e
  says: execute loops threshold times and calls precompile 1 (ecrecover) for each signature
  for:
  - evidence-1
  - justification
  - what
- id: recover-call
  bytecode: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  has: 6020604051602081039080840390855afa1580156104e0573d6000803e3d6000fd
  says: the recovery is a STATICCALL with all remaining gas that reverts on failure
  for:
  - notes
- id: owner-cmp
  bytecode: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  has: 8273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161180156105705750600260008273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff165b6105af
  says: the recovered address must exceed the previous one and be marked an owner in the mapping at slot 2
  for:
  - evidence-1
  - justification
  - what
- id: exec-call
  bytecode: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  has: 5b5060016000546105d69190610f31565b60008190555060008080885160208a018b8d8af1
  says: after the signatures pass, execute increments the nonce and makes the call with the given value and data
  for:
  - action
  - justification
- id: no1271
  selector: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners-len
  storage: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  slot: '0x3'
  is: 5
  says: the owners array has five entries
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-0
  call: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x3c7812f87709f2aed7b9a09332a3ac1b4b81e00c'
  says: first owner
  for:
  - evidence-2
- id: owner-4
  call: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  fn: ownersArr(uint256)(address)
  args:
  - 4
  is: '0x96caa90104af85dd5b9cb6b6d28d68cd6d53a2fb'
  says: fifth owner
  for:
  - evidence-2
- id: owner-5
  call: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  fn: ownersArr(uint256)(address)
  args:
  - 5
  reverts: true
  says: there is no sixth owner
  for:
  - evidence-2
- id: code-0
  code: '0x3c7812f87709f2aed7b9a09332a3ac1b4b81e00c'
  is: empty
  says: owner has no code
  for:
  - evidence-3
- id: code-1
  code: '0x4cea53726b72e55236ae57e40a7edd697c1746e5'
  is: empty
  says: owner has no code
  for:
  - evidence-3
- id: code-2
  code: '0x6d597cdbfce6ab1b4344ceddc67e220f821045a7'
  is: empty
  says: owner has no code
  for:
  - evidence-3
- id: code-3
  code: '0x6e8891a315d1dbdb76828d0e2230b8108a53fa4d'
  is: empty
  says: owner has no code
  for:
  - evidence-3
- id: code-4
  code: '0x96caa90104af85dd5b9cb6b6d28d68cd6d53a2fb'
  is: empty
  says: owner has no code
  for:
  - evidence-3
- id: nonce-0
  nonce: '0x3c7812f87709f2aed7b9a09332a3ac1b4b81e00c'
  is: 0
  says: owner never sent a transaction
  for:
  - evidence-3
- id: nonce-1
  nonce: '0x4cea53726b72e55236ae57e40a7edd697c1746e5'
  is: 0
  says: owner never sent a transaction
  for:
  - evidence-3
- id: nonce-2
  nonce: '0x6d597cdbfce6ab1b4344ceddc67e220f821045a7'
  is: 0
  says: owner never sent a transaction
  for:
  - evidence-3
- id: nonce-3
  nonce: '0x6e8891a315d1dbdb76828d0e2230b8108a53fa4d'
  is: 0
  says: owner never sent a transaction
  for:
  - evidence-3
- id: nonce-4
  nonce: '0x96caa90104af85dd5b9cb6b6d28d68cd6d53a2fb'
  is: 0
  says: owner never sent a transaction
  for:
  - evidence-3
- id: wallet-nonce
  call: '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  fn: nonce()(uint256)
  is: 0
  says: execute has never succeeded
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00b7236575162e7ab49e86b9ba86906e6e0f60a1'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-00b72365, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified SimpleMultiSig-style wallet: execute needs 3 of 5 fixed owners'' ECDSA signatures
    in rising order; no function changes the owners, the only storage write is the nonce, there is no ERC-1271 path,
    and the recovery gets all remaining gas. The old row said four owners; there are five. Re-rated from HIGH to
    INFORMATIONAL (PQ-17, migration notice): it locks only once three owners move their accounts to real code. It
    holds 0 ETH, has never executed, and none of the owners has code or has sent a transaction. The refuter agrees;
    no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact holds on the node. The wallet's owners or signers are fixed at creation with no setter and no ERC-1271 path, they have no code, and the recovery is not gas-capped, so nothing breaks until enough key holders move their accounts to real code: a migration notice (INFORMATIONAL, PQ-17), as AGENTS.md rules. Holdings match the reads."
  claims: "72d053eb1972c12a6628ce44e34fa360bd7256484d67fc091c57d050f0e6eb82"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; an owner sends execute (the signed executor argument names the sender, or zero for anyone) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This multisig wallet makes a call when three of its five fixed owners sign it with ECDSA; no function replaces an owner. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds no ETH and has never made a call.

## Evidence

- [execute](https://etherscan.io/address/0x00b7236575162e7ab49e86b9ba86906e6e0f60a1#code) recovers each signature with ecrecover and accepts only stored owners, in rising order; it never asks an owner with code.
- [The wallet](https://etherscan.io/address/0x00b7236575162e7ab49e86b9ba86906e6e0f60a1#code) stores five owners and a threshold of three, and none of its six functions changes them.
- [All five owners](https://etherscan.io/address/0x00b7236575162e7ab49e86b9ba86906e6e0f60a1#readContract) are accounts without code that have never sent a transaction.

## Reviewer notes

### Mechanism

Unverified bytecode of the SimpleMultiSig kind. execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256) first requires the executor argument to be the caller or zero (0x294). It then loops threshold (slot 1) times (0x3cc): each (v,r,s) goes to the ecrecover precompile (address 1) by STATICCALL with all remaining gas, reverting if the call fails (0x4b2). The recovered address must be above the previous one and have isOwner set (mapping at slot 2) (0x4ed); otherwise it reverts. It then stores nonce+1 in slot 0 and makes the CALL with the given value, data and gas (0x5c6). The dispatcher (0x00-0x67) has six functions: permitMessage, threshold, execute, ownersArr, nonce, getDomainSeparator; anything else, including plain ETH transfers, reverts. Owners (ownersArr, slot 3, length 5) and threshold are set at deployment; no function writes them. Under EIP-8151 an owner whose account has real code recovers to nothing and cannot be counted; with five owners and threshold three, the wallet stops when three owners have moved.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code.
- Ruled out: a direct path: the caller is compared only with the executor argument (0x294) and never counts as a signature.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all remaining gas (GAS opcode before STATICCALL), so the change breaks nothing by itself.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and the code has no DELEGATECALL.
- Ruled out: the earlier note said four owners; ownersArr has five entries (index 5 reverts) and threshold is three.
- Ruled out: owners already on code: all five owners have no code and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

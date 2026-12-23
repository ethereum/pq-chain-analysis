---
id: contract-c7013759-wallets-fixed-signers
format: 2
title: Wallet with three fixed owners locks its ETH if two move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc701375986d192a2c8299716e09703a6a050c972'
  code: decompiled
  code_url: code/0x5867ffbfe6fd6a695cd7761624e5ce8440821a68f048f6ba78835b432ebab2a9.sol
  copies: 5
  family: ebcf43877957e77b6b49b3bb707fdeda
  upgradeable: 'no'
value:
  usd: 523
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves its account to real code, have two owners sign a transfer of the funds to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xc701375986d192a2c8299716e09703a6a050c972'
  has: 20604051602081039080840390855afa158015
  says: each signature is recovered by a STATICCALL to the precompile forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: executor
  bytecode: '0xc701375986d192a2c8299716e09703a6a050c972'
  has: 0160a060020a0382163314806103925750600160a060020a038216155b151561039d57600080fd5b
  says: execute compares msg.sender only with the executor argument (or accepts a zero executor)
  for:
  - what
- id: order
  bytecode: '0xc701375986d192a2c8299716e09703a6a050c972'
  has: 600160a060020a031681600160a060020a031611801561056d5750600160a060020a03811660009081526002602052604090205460ff165b151561057857600080fd5b
  says: each recovered address must exceed the previous one and be flagged as an owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xc701375986d192a2c8299716e09703a6a050c972'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)
  says: execute is the dispatcher's only state-changing function; it only increments the nonce
  for:
  - action
  - justification
- id: thr
  call: '0xc701375986d192a2c8299716e09703a6a050c972'
  fn: threshold()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: owners
  call: '0xc701375986d192a2c8299716e09703a6a050c972'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  reverts: true
  says: 'there is no fourth owner: the wallet has three'
  for:
  - justification
- id: o0
  call: '0xc701375986d192a2c8299716e09703a6a050c972'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x3b66698c45b8f169e5b549a3298e1b9bc6ddfecf'
  says: owner 0 at the block
  for:
  - action
  - justification
- id: o1
  call: '0xc701375986d192a2c8299716e09703a6a050c972'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x5055e2e771cad9006aab97a38d973ff36a722e29'
  says: owner 1 at the block
  for:
  - action
  - justification
- id: o2
  call: '0xc701375986d192a2c8299716e09703a6a050c972'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0x707b24953da39006c98c2e2e3be355d9d57e9f9b'
  says: owner 2 at the block
  for:
  - action
  - justification
- id: c0
  code: '0x3b66698c45b8f169e5b549a3298e1b9bc6ddfecf'
  is: empty
  says: owner 0 has no code
  for:
  - action
- id: c1
  code: '0x5055e2e771cad9006aab97a38d973ff36a722e29'
  is: empty
  says: owner 1 has no code
  for:
  - action
- id: c2
  code: '0x707b24953da39006c98c2e2e3be355d9d57e9f9b'
  is: empty
  says: owner 2 has no code
  for:
  - action
- id: no1271a
  selector: '0xc701375986d192a2c8299716e09703a6a050c972'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xc701375986d192a2c8299716e09703a6a050c972'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc701375986d192a2c8299716e09703a6a050c972'
  is: '290000000000000000'
  says: the wallet holds 0.29 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-c7013759, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified SimpleMultiSig clone (0.29 ETH): 2 of 3 fixed owners sign with ECDSA; execute compares
    msg.sender only to the executor argument; threshold 2 in storage; no setter. Locks once two owners take real
    code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fixed owners lose; anyone (or the signed executor) sends execute (code/0x5867ffbfe6fd6a695cd7761624e5ce8440821a68f048f6ba78835b432ebab2a9.sol:42, executor check :47, card check executor), so a migrated owner sends it and its wallet vouches first (ecrecover :56, owner check :59); the payout (:51, printed as .transfer) is CALL 0x59a with the signed gasLimit, value and destination, no 0x08fc stipend in the code."
related: []
---

## What happens

This wallet pays out when two of its three fixed owners sign with ECDSA; an executor argument only restricts who relays the call. An owner whose account takes real code can no longer sign; a delegation still works. Once two take real code, the 0.29 ETH locks.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xc701375986d192a2c8299716e09703a6a050c972) recovers each signature with ecrecover, requires owners in increasing order, two of three.

## Reviewer notes

### Mechanism

Unverified code with the SimpleMultiSig layout. The dispatcher exposes threshold(), chainId(), execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256), ownersArr(uint256), nonce(); read from the disassembly, matching the verified template at 0x0657bfbf. execute checks msg.sender equals its executor argument or that argument is zero (restricting who relays, not an approval), then for threshold signatures calls precompile 1 with all remaining gas, requires each recovered address to exceed the previous one and be flagged as an owner, and increments the nonce. No function writes the owners array or the threshold; the only storage write in execute is the nonce increment.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the runtime code.
- Ruled out: a direct path for an owner: the only caller check compares msg.sender with the executor argument; it never replaces a signature.
- Ruled out: a way to replace owners or threshold: no selector besides execute writes storage, and execute only increments the nonce.
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas via GAS before the STATICCALL, not a fixed amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

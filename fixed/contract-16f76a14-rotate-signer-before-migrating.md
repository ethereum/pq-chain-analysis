---
id: contract-16f76a14-rotate-signer-before-migrating
format: 2
title: Points purchases stop if the witness key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Purchases need the witness key's ECDSA signature; the live owner can set a new witness before that
  account moves.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  code: bytecode
  code_url: https://etherscan.io/address/0x16f76a14894fdb2638b37cb521ed289f025f6022#code
  copies: 1
  upgradeable: 'no'
  admin: '0xddf7d18da539b756ed97d2a37f67bb86ab5fcd9f'
value:
  usd: 139
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new witness key with setWitness before the current witness account takes real code.
evidence_level: bytecode
checks:
- id: buy
  selector: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  fn: buyPoints(uint256,uint256,address,address,uint256,uint256,uint256,bytes)
  says: the code has the buyPoints function
  for:
  - notes
- id: cmp
  bytecode: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  has: 5b600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16610945826109378680519060200120610c4a565b610c8090919063ffffffff16565b73ffffffffffffffffffffffffffffffffffffffff161461099b57
  says: buyPoints loads the witness (slot 2), recovers the message signer and reverts unless the two are equal
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: msg
  bytecode: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  has: 457468657265756d205369676e6564204d6573736167653a
  says: the code hashes the message with the Ethereum signed-message prefix before recovery
  for:
  - evidence-1
- id: gas
  bytecode: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  has: 602081039080840390855afa
  says: the recovery staticcall forwards all remaining gas (GAS before STATICCALL), no fixed amount
  for:
  - notes
- id: no1271
  bytecode: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271old
  bytecode: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: witness
  storage: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  slot: '0x2'
  is: '0x000000000000000000000000946a53bd77b170e0a9545533fbcc0e2386836919'
  says: the stored witness key is 0x946a...6919
  for:
  - evidence-1
  - what
- id: witness2023
  storage: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  slot: '0x2'
  is: '0x000000000000000000000000946a53bd77b170e0a9545533fbcc0e2386836919'
  at: 18179134
  says: the same witness was stored when the 2023 purchase was accepted
  for:
  - evidence-2
- id: wcode
  code: '0x946a53bd77b170e0a9545533fbcc0e2386836919'
  is: empty
  says: the witness account has no code at the block
  for:
  - notes
- id: verifyfail
  call: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  data: '0x4919f0840000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000008e1bc9bf040000000000000000000000000000ddf7d18da539b756ed97d2a37f67bb86ab5fcd9f0000000000000000000000009e07f3aa54d5805abc7494a4056c0a8a2c6cfaa10000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041828e468125a583b9613ef79acafb8e3868d68067ae1c69b6c6011f8bbc565a8d723297ae60b3b05745aec72d956a4be814108270decc2a4d7ec79e56a5874ad71b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xddf7d18da539b756ed97d2a37f67bb86ab5fcd9f'
  reverts_with: Signature verify failed
  says: at the block, a purchase with a future deadline passes the expiry check and is refused at the witness comparison
  for:
  - evidence-1
  - what
- id: tx
  tx: '0x50e0e23842fb263c2d5787386e5647b3f8e5983e74ab5231ce22fc6a5d002064'
  to: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  ok: true
  says: a buyPoints call paying 0.04 ETH with a witness signature succeeded in September 2023
  for:
  - evidence-2
  - what
- id: owner
  call: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  fn: owner()(address)
  is: '0xddf7d18da539b756ed97d2a37f67bb86ab5fcd9f'
  says: the owner is 0xddf7...cd9f
  for:
  - action
  - evidence-3
- id: ownercode
  code: '0xddf7d18da539b756ed97d2a37f67bb86ab5fcd9f'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
- id: ownernonce
  nonce: '0xddf7d18da539b756ed97d2a37f67bb86ab5fcd9f'
  min: 114
  says: 'the owner account has sent 114 transactions: it is live'
  for:
  - evidence-3
  - justification
- id: setw
  call: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  data: '0x0bc14f8b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xddf7d18da539b756ed97d2a37f67bb86ab5fcd9f'
  is: 0x
  says: setWitness succeeds when the owner calls it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setwonly
  call: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  data: '0x0bc14f8b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: setWitness refuses any caller but the owner
  for:
  - evidence-3
  - justification
  - what
- id: setwcode
  bytecode: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  has: 5b610221610b08565b80600260006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff16021790555050565b
  says: setWitness runs the owner check and writes its argument to slot 2, the witness slot buyPoints reads
  for:
  - action
  - evidence-3
- id: wdonly
  call: '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  data: '0xf3fef3a300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: withdraw is refused to callers other than the owner
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x16f76a14894fdb2638b37cb521ed289f025f6022'
  is: '77000000000000000'
  says: the contract holds 0.077 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-16f76a14, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified points sale: buyPoints accepts a paid purchase only with an ECDSA signature recovering
    to the witness in slot 2 (no code, nonce 0); the owner (no code, 114 txs) can replace it with setWitness. Re-rated
    LOW -> INFORMATIONAL (PQ-17 notice): nothing breaks unless the witness moves to real code, and claim() and withdraw
    need no signature. Whose the 0.077 ETH is stays open. The refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Bytecode shows buyPoints (0x4919f084) compares the recovered signer with slot 2 (witness) unconditionally, no 1271 path; setWitness is owner-only and the owner is live; verifyfail and the 2023 tx confirm it."
  claims: "90976bfc45da8f828df1e36e2e4a5743791d2098d79d5cdc4d7a2aba49118111"
related: []
---

## What happens

buyPoints accepts a paid purchase only with an ECDSA signature from the stored witness key, which the owner can replace. If the witness account takes real code, its signatures stop counting and every purchase reverts. An EIP-7702 delegation keeps working.

## Evidence

- [buyPoints](https://etherscan.io/address/0x16f76a14894fdb2638b37cb521ed289f025f6022#code) recovers the purchase's signer and reverts with "Signature verify failed" unless it is the stored witness.
- [A purchase in September 2023](https://etherscan.io/tx/0x50e0e23842fb263c2d5787386e5647b3f8e5983e74ab5231ce22fc6a5d002064) paid 0.04 ETH with the witness's signature.
- [setWitness](https://etherscan.io/address/0x16f76a14894fdb2638b37cb521ed289f025f6022#code) replaces the key; only the owner, a live account without code, can call it.

## Reviewer notes

### Mechanism

Unverified code (Solidity, OpenZeppelin Ownable and ECDSA). buyPoints (0x4919f084, payable) checks the deadline ("Signature expired", 0x8a8), then at 0x8ea loads slot 2 (the witness), hashes the message with the Ethereum signed-message prefix, recovers it through ECDSA.recover (staticcall with all gas, 0xed7), and reverts with "Signature verify failed" unless the recovered address equals the witness. setWitness (0x0bc14f8b) runs the onlyOwner check (0xb08) and writes slot 2; setPool writes slot 1. withdraw(address,uint256) is owner-only. Under EIP-8151, a witness account with real code makes the recovery fail, so every purchase reverts until the owner sets a new witness.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a second path: the code has neither isValidSignature selector and a single staticcall (the recovery).
- Ruled out: a fixed gas amount: the recovery staticcall forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a closed path: at the block, a purchase with a future deadline passes the expiry check and reaches the witness comparison; the witness is set and the owner (nonce 114, no code) can replace it.
- Ruled out: a rechecked signature: the witness signature is checked in the same call the buyer makes; nobody holds it for a later on-chain check.
- Ruled out: locked funds: withdraw is owner-only, so the 0.077 ETH held does not depend on the witness.

### Questions

- Who holds the witness key 0x946a53bd77b170e0a9545533fbcc0e2386836919 (it has sent no transaction)? The owner sets it, but it may be a backend service's key.
- Whose is the 0.077 ETH the contract holds: buyers' payments the owner can withdraw, or balances owed to users through claim()? The code is unverified.
- The last known witness recovery is at block 19,522,254 (March 2024) and no transaction called the contract in the 90 days to the block; is the points sale still in use?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

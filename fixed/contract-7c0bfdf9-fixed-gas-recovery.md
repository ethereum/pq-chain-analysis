---
id: contract-7c0bfdf9-fixed-gas-recovery
format: 2
title: Random-number contract can never accept an oracle proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The 3,000 gas is fixed in code that has no upgrade path, so every proof fails for good.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3'
  code: bytecode
  code_url: https://etherscan.io/address/0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this contract and use one whose proof check gives the signature recovery all its gas; this code cannot
  change.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3'
  has: 60208160808360006001610bb8f1
  says: the call to precompile 0x01 gets a constant 3,000 gas (0x0bb8)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3'
  has: 5b60ff16141515610273576103cf56
  says: when the proof check's return code is not 0 the callback jumps past the store
  for:
  - evidence-2
  - what
- id: store
  bytecode: '0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3'
  has: '80600581905550'
  says: the passed branch stores the random number in slot 5
  for:
  - evidence-2
  - what
- id: cb-sender
  bytecode: '0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3'
  has: 73ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614151561025757600080fd
  says: the callback reverts unless the caller is the address the oracle connector names
  for:
  - what
- id: callback
  selector: '0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3'
  fn: __callback(bytes32,string,bytes)
  says: the oracle's callback with a proof is present
  for:
  - evidence-2
  - what
- id: never
  call: '0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3'
  fn: randomNumber()(uint256)
  is: '0'
  says: no random number has ever been stored
  for:
  - what
- id: no-proxy
  storage: '0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: connector
  storage: '0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3'
  slot: '0x1'
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the contract uses oracle connector 0x3dbd...dcf6
  for:
  - notes
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector can register a new callback sender
  for:
  - notes
- id: conn-owner
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's owner, who alone registers senders
  for:
  - notes
- id: conn-owner-live
  nonce: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: 640
  says: the connector's owner is an account that has sent transactions
  for:
  - notes
- id: oraclize-1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: known Oraclize sender count at block 12,000,000
  for:
  - what
- id: oraclize-1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the same sender has sent nothing since
  for:
  - what
- id: oraclize-2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the other known sender at block 13,000,000
  for:
  - what
- id: oraclize-2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: the same sender at block 14,000,000 (January 2022)
  for:
  - what
- id: oraclize-2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: it has sent nothing since January 2022
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-7c0bfdf9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize random-number contract: its only precompile call has a fixed 3,000 gas, and
    a failed proof skips the only write of randomNumber; no proxy or upgrade. Re-rated MEDIUM to CRITICAL, PQ-14.
    Dormant (randomNumber is 0; no known sender registered on the connector, whose live owner could register one).
    Refuter agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified Oraclize random-number contract: its only precompile call has a fixed 3,000 gas, and a failed proof skips the only write of randomNumber; no proxy or upgrade. Re-rated MEDIUM to CRITICAL..."
  claims: "af045dd056e6f65f63fe96af4f122d1e2b8bba5b91d7a222bf73a5b26d238712"
related: []
---

## What happens

It asks an oracle for a random number and stores it only when the signed proof passes. The proof's signature check gets a fixed 3,000 gas, so under EIP-8151 every proof fails and no number is stored. It has never stored one, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3#code) calls the signature check with a constant 3,000 gas.
- In the [deployed code](https://etherscan.io/address/0x7c0bfdf96a77d05aa8b037f1b19da8f40fab42c3#code) the callback stores the number only when the proof check returns 0.

## Reviewer notes

### Mechanism

Unverified code with four functions: __callback(bytes32,string), __callback(bytes32,string,bytes), update() and randomNumber(). The three-argument callback (0x0213) requires msg.sender to equal the connector's cbAddress() (0x021e-0x0256), then runs the Ledger proof check (0x0761). If its return code is not 0 it jumps to the end (0x0264-0x0272) and does nothing; otherwise it logs the result, reduces keccak256(result) modulo 2^56 and stores it in slot 5 (0x038f-0x0394), which randomNumber() returns. The proof check reaches the signature routine at 0x3398 (from 0x270a and 0x27c2), which calls precompile 0x01 with a constant 3,000 gas (0x33bf-0x33c4) and reads its output buffer as the signer; under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, the signer never matches the Ledger key, and every proof fails. The recovery runs in this address's runtime code, not in code it deploys. Dormant: randomNumber() is 0 at the block, so no proof ever passed here; update() has no caller check and anyone could ask for a new number, but a callback must come from a sender the connector (slot 1, 0x3dbd...dcf6) has registered with its owner-only addCbAddress; the connector's owner (slot 3) is an account that has sent 640 transactions. Neither known Oraclize sender is registered on this connector at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a result that gates nothing: a failed proof skips the store into slot 5 and both events (0x0264-0x0272); a passed one stores the number.
- Ruled out: an upgrade or second path: no EIP-1967 implementation, no upgradeTo, and the dispatcher has only the four functions; no owner function exists.
- Ruled out: the recovery only inside creation code: the 3,000-gas call is in the runtime code read at this address at the block.
- Ruled out: funds at stake: the address holds 0 ETH; no contract known to the study reads randomNumber() from it.

### Questions

- Which callback senders, if any, the oracle connector 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6 has registered at the block (its addCbAddress logs); the two known senders are not registered there.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

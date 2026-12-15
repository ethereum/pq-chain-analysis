---
id: contract-c97c01ab-rotate-signer-before-migrating
format: 2
title: Signature check refuses its signer once that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the stored signer takes real code, and the congress can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc97c01ab261abeee8c633065e560cf46b09ea5a1'
  project: chainport
  code: bytecode
  code_url: https://etherscan.io/address/0xc97c01ab261abeee8c633065e560cf46b09ea5a1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signatory through the congress before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: sig-key
  call: '0xc97c01ab261abeee8c633065e560cf46b09ea5a1'
  fn: signatory()(address)
  is: '0x75187213ef5b4dde3febdf779b12504e078069b0'
  says: signatory() returns the key the check compares against
  for:
  - evidence-3
  - justification
  - what
- id: congress
  call: '0xc97c01ab261abeee8c633065e560cf46b09ea5a1'
  fn: congress()(address)
  is: '0xb6b4c7ac240b1f176c5589d064733066a83884a1'
  says: congress() returns the only address the setter accepts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: congress-name
  call: '0xb6b4c7ac240b1f176c5589d064733066a83884a1'
  fn: name()(string)
  is: ChainportCongress
  says: the congress names itself ChainportCongress on chain
  for:
  - action
  - project
  - what
- id: signer-code
  code: '0x75187213ef5b4dde3febdf779b12504e078069b0'
  is: empty
  bytes: 0
  says: the signer's account holds no code at the block
  for:
  - evidence-3
  - what
- id: recovers
  call: '0xc97c01ab261abeee8c633065e560cf46b09ea5a1'
  fn: verifySignature(bytes32,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x10f5362dd795f96f53da6b379dff894e8d2377531e1170757d8931fee2fe8d6665ae617f1486192c525346101b8a9acfd69ef81bb10a24761f1ffb0d2d8334f41b'
  is: true
  override:
    '0xc97c01ab261abeee8c633065e560cf46b09ea5a1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: a signature by the key in slot 0 returns true
  for:
  - evidence-1
  - what
- id: not-other
  call: '0xc97c01ab261abeee8c633065e560cf46b09ea5a1'
  fn: verifySignature(bytes32,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x10f5362dd795f96f53da6b379dff894e8d2377531e1170757d8931fee2fe8d6665ae617f1486192c525346101b8a9acfd69ef81bb10a24761f1ffb0d2d8334f41b'
  is: false
  override:
    '0xc97c01ab261abeee8c633065e560cf46b09ea5a1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000000000000000000000000000000000000000dead'
  says: the same signature returns false when slot 0 holds another address
  for:
  - evidence-1
  - what
- id: zero-revert
  call: '0xc97c01ab261abeee8c633065e560cf46b09ea5a1'
  fn: verifySignature(bytes32,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  reverts_with: 'ECDSA: invalid signature'
  says: a signature that recovers no address reverts with the ECDSA error
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0xc97c01ab261abeee8c633065e560cf46b09ea5a1'
  has: 63b80caf54
  says: the runtime carries a function whose selector is 0xb80caf54
  for:
  - evidence-2
  - what
- id: stranger
  call: '0xc97c01ab261abeee8c633065e560cf46b09ea5a1'
  data: '0xb80caf54000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts: true
  says: a call to the setter from another address reverts
  for:
  - evidence-2
  - what
- id: congress-sets
  call: '0xc97c01ab261abeee8c633065e560cf46b09ea5a1'
  data: '0xb80caf54000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xb6b4c7ac240b1f176c5589d064733066a83884a1'
  is: 0x
  says: the setter accepts a call from the congress address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-store
  bytecode: '0xc97c01ab261abeee8c633065e560cf46b09ea5a1'
  has: 806000806101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: the setter's body masks its argument into slot 0 and stores it
  for:
  - evidence-2
  - what
- id: proposal-count
  call: '0xb6b4c7ac240b1f176c5589d064733066a83884a1'
  fn: proposalCount()(uint256)
  is: 78
  says: the congress has counted 78 proposals, so it is a live proposal system
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c97c01ab, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The contract at 0xc97c01ab stores one signer in slot 0 and one congress in slot 1; its verify function
    recovers the signer with the ecrecover precompile over an Ethereum-signed message and returns true only when
    the recovered address equals the stored signer, reverting when nothing recovers. Its only SSTORE to that slot
    is the setter 0xb80caf54, gated on the congress 0xb6b4c7ac (ChainportCongress, a live congress whose execute
    CALLs proposal targets), which reverts for any other caller; the signer 0x75187213 holds no code. The bridge
    that uses this check pays out in the same redemption call. A signer whose account takes real code is refused
    until the congress replaces it through a proposal and vote: PQ-17 migration notice, INFORMATIONAL; the code
    is unverified, so the card is a candidate.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the card's block. The contract stores one signer in slot 0 and one congress in slot 1; its verify function recovers the signer with the ecrecover precompile over an Ethereum-signed message and returns true only when the recovered address equals the stored signer, reverting when the recovery is empty. The setter 0xb80caf54 is the contract's only SSTORE to that slot and passes only from the congress 0xb6b4c7ac (whose own name() is ChainportCongress), reverting for any other caller; the signer 0x75187213 holds no code. A signer whose account takes real code is refused until the congress replaces it: PQ-17 migration notice, INFORMATIONAL, correctly a candidate because the code is unverified."
  claims: "f6d894fac473df9a1c8c96c2961f2e717ed8ad98dbc79bc410849b2e794ecc18"
related: []
---

## What happens

It answers whether a signature came from one stored signer key, recovering it with ECDSA over an Ethereum-signed message. Only the ChainportCongress contract can replace that key. If the key's account takes real code, the recovery returns nothing and the check reverts until a new key is set.

## Evidence

- [The contract's code](https://etherscan.io/address/0xc97c01ab261abeee8c633065e560cf46b09ea5a1#code) compares the recovered address with the stored signer and reverts when no address comes back.
- The [ChainportCongress contract](https://etherscan.io/address/0xb6b4c7ac240b1f176c5589d064733066a83884a1) is the only address this contract lets replace the stored key.
- The [signer's account](https://etherscan.io/address/0x75187213ef5b4dde3febdf779b12504e078069b0) holds no code today, so it signs as an ordinary key.

## Reviewer notes

### Mechanism

Four selectors and no fallback: signatory() reads slot 0, congress() reads slot 1, 0xb80caf54(address) is the only writer, and verifySignature(bytes32,bytes) returns a bool. The check rebuilds the Ethereum signed-message digest from the hash, requires 65 bytes, s at most half the curve order and v of 27 or 28, calls the precompile at 0x01 with all remaining gas, reverts with 'ECDSA: invalid signature' when the recovered address is zero, and returns whether it equals the stored signer. The writer requires msg.sender to be the congress address, refuses zero and the value already stored, and masks its argument into slot 0. Under the change a signer whose account holds real code recovers as nothing, the returned word is read as zero and the check reverts; an EIP-7702 delegation at the signer still recovers. The name ChainportCongress comes from the congress's own name(), not from an explorer label.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed amount of gas to the precompile: the call forwards GAS, so the higher price alone cannot fail it and no fixed-gas finding applies.
- Ruled out: An ERC-1271 or code-size branch that keeps a signer with code working: the code only recovers and compares, and never asks the address anything.
- Ruled out: A signature from any other key returning true: with slot 0 replaced by a test key, a signature by that key returns true and the same signature returns false with another address in slot 0.
- Ruled out: Another writer of the stored key: the runtime dispatches four selectors, two getters, the setter and the check, and reverts on everything else; the setter is the only function that stores.
- Ruled out: The stored key already being a contract: 0x75187213 has no code and a nonce of 0, so it is a key used off chain.
- Ruled out: Another party holding the signature for a later check: the study's trace window records two STATICCALLs to this code (blocks 26,350,376 and 26,350,384), both in transactions to the same contract, so the answer is used where the check is made; the trace was not re-run here.
- Ruled out: Copies with other state: this code runs at one address only.
- Ruled out: The congress being dead: name() and proposalCount() answer at the block, so it is a live proposal system, but which addresses may vote is registry state that only logs show.

### Questions

- Can the congress still pass a proposal? Its members come from a registry that one function sets and another reads, and only logs would show who may vote.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

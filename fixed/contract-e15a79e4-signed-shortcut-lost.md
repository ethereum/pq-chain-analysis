---
id: contract-e15a79e4-signed-shortcut-lost
format: 2
title: Signature check refuses its one key once that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the key's holder gives its account real code; only a new deployment can change
  the key.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe15a79e4b332fd0b50b4ec4f91638e62a82d6e56'
  code: bytecode
  code_url: https://etherscan.io/address/0xe15a79e4b332fd0b50b4ec4f91638e62a82d6e56#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Act through the key's direct call, or deploy a contract that asks it through ERC-1271, before the key's
  account takes real code.
evidence_level: bytecode
checks:
- id: sel
  selector: '0xe15a79e4b332fd0b50b4ec4f91638e62a82d6e56'
  fn: isValidSignature(bytes32,bytes)
  says: the code dispatches isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: sig65
  bytecode: '0xe15a79e4b332fd0b50b4ec4f91638e62a82d6e56'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21865114156103a657630b135d3f60e11b8252602082f3
  says: the 65-byte branch recovers with precompile 1 and returns 0x1626ba7e only if the result equals the constant
    0xad71…9b21
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig64
  bytecode: '0xe15a79e4b332fd0b50b4ec4f91638e62a82d6e56'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b218751141561043857630b135d3f60e11b8352602083f3
  says: the 64-byte branch does the same against the same constant
  for:
  - action
  - evidence-1
  - what
- id: gate
  bytecode: '0xe15a79e4b332fd0b50b4ec4f91638e62a82d6e56'
  has: 5b6101743373ad7149152a65e6ec97add7b1b1f917dcafcf9b211461044e56
  says: the owner functions are gated by msg.sender equal to the same constant key
  for:
  - action
  - what
  - whose
- id: ownercode
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the key's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe15a79e4b332fd0b50b4ec4f91638e62a82d6e56'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: dcall-entry
  bytecode: '0xe15a79e4b332fd0b50b4ec4f91638e62a82d6e56'
  has: 63c89e4361811461015557
  says: the dispatcher routes function 0xc89e4361 to the block that checks the caller against the key
  for:
  - what
- id: dcall
  bytecode: '0xe15a79e4b332fd0b50b4ec4f91638e62a82d6e56'
  has: 60401c6001600160a01b03165af4
  says: that function delegate-calls an address taken from the calldata, so the key runs any code as this contract
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-e15a79e4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19): the fixed key 0xad71 still runs the contract by a caller-gated
    delegatecall; refuters agreed with PQ-17 and then with the PQ-19 card'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: sig65/sig64 settle the ERC-1271 check accepts only constant key 0xad71\u20269b21, ownercode shows that account is a 7702 delegation, and gate+dcall settle the surviving direct call"
  claims: "6b5befd03230b86d85ad2de10545de1a73edff622f9cafac6ecb6f736d8aa1c5"
related: []
---

## What happens

This contract answers ERC-1271 signature checks by recovering an ECDSA signature and accepting it only from one key written into its code. If that key's account takes real code, every signature is refused; the key still acts here by direct call, and its EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xe15a79e4b332fd0b50b4ec4f91638e62a82d6e56#code) returns the accepted value only when the recovered address equals one constant key.
- [The key's account](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation, not real code.

## Reviewer notes

### Mechanism

Unverified bytecode, 3,198 bytes, no storage reads or writes. Selector 0x1626ba7e (isValidSignature(bytes32,bytes)) jumps to 0x030f: a 65-byte signature (0x032d) or a 64-byte compact one (0x03ac) is checked against the low-s bound, recovered with a STATICCALL to precompile 1 forwarding all gas, and compared with the PUSH20 constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21; on a match it returns 0x1626ba7e (0x0b135d3f shifted left by one), otherwise it returns the hash. The same constant gates selfdestruct (0x83197ef0) and an arbitrary delegatecall (0xc89e4361) by msg.sender; other functions check the caller or tx.origin against a fixed list of eight addresses. The contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored or replaceable key: the code has no SLOAD or SSTORE and the key is a PUSH20 constant; the owner's delegatecall can change storage only, not the constant.
- Ruled out: a proxy or upgrade: no EIP-1967 or other proxy slot is set (scaffold), and the code is not a forwarder.
- Ruled out: a fixed gas amount: both recoveries forward GAS to the precompile, so nothing fails under the change with nobody migrating.
- Ruled out: an ERC-1271 call to the key's account: isValidSignature never asks the key's account; it only recovers.
- Ruled out: the msg.sender and tx.origin gates: they compare the caller, which EIP-8151 does not change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

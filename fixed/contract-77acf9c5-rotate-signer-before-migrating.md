---
id: contract-77acf9c5-rotate-signer-before-migrating
format: 2
title: Swap contract stops taking signed trades if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77acf9c55106e20fa41f418e2453cdae7ba62f2f'
  code: bytecode
  code_url: https://etherscan.io/address/0x77acf9c55106e20fa41f418e2453cdae7ba62f2f#code
  proxy_of: '0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9ef4df48a429c462e8959953c6a16cae95ae0d6c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new trusted signer with setSigner before moving the current signer's account to real code.
evidence_level: bytecode
checks:
- id: prefix
  bytecode: '0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332000000006000908152601c91909152603c90209056
  says: the signed hash is wrapped in the Ethereum signed-message prefix
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59'
  has: 5b6001549091506001600160a01b0380831691161461051a5760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e617475726560
  says: the recovered address is compared with storage slot 1 and the call reverts with Invalid signature when they
    differ
  for:
  - evidence-1
  - justification
  - what
- id: compare2
  bytecode: '0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59'
  has: 5b6001549091506001600160a01b03808316911614610c3d5760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e617475726560
  says: the second signed entry point makes the same comparison with slot 1
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setter
  selector: '0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59'
  fn: setSigner(address)
  says: the code has setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: store
  bytecode: '0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59'
  has: 5b600180546001600160a01b0319166001600160a01b0392909216919091179055
  says: setSigner writes the new address into slot 1, the trusted signer
  for:
  - action
  - justification
  - what
- id: onlyowner
  bytecode: '0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59'
  has: 5b6108ad611000565b6001600160a01b03811661
  says: setSigner first runs the owner check (msg.sender against the owner) and refuses the zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x77acf9c55106e20fa41f418e2453cdae7ba62f2f'
  fn: TrustedSigner()(address)
  is: '0x9ef4df48a429c462e8959953c6a16cae95ae0d6c'
  says: the trusted signer at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x77acf9c55106e20fa41f418e2453cdae7ba62f2f'
  fn: owner()(address)
  is: '0x9ef4df48a429c462e8959953c6a16cae95ae0d6c'
  says: the owner at the block is the same address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eoa
  code: '0x9ef4df48a429c462e8959953c6a16cae95ae0d6c'
  is: empty
  says: the signer and owner has no code at the block
  for:
  - evidence-2
- id: sent
  nonce: '0x9ef4df48a429c462e8959953c6a16cae95ae0d6c'
  is: 44
  says: the signer and owner has sent 44 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-77acf9c5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if the signer moves its account to code, and the owner can replace
    it with setSigner; stays a candidate on unverified code; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show both signed entry points compare the recovered signer with slot 1, no ERC-1271; owner = signer EOA can call onlyOwner setSigner to rotate."
  claims: "569fd113e27fa530767bb73971461362a34a81facc6f938fb01c00041553f647"
related: []
---

## What happens

This contract runs a trade only when it carries an ECDSA signature that recovers to its stored trusted signer, which is also its owner. If that signer's account takes real code, signed trades revert; an EIP-7702 delegation keeps working. The owner can replace the signer with setSigner.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59#code) recovers the signer with ECDSA and reverts with "Invalid signature" unless it is the stored signer.
- The signer and the owner, who can call setSigner, are both [0x9ef4…0d6c](https://etherscan.io/address/0x9ef4df48a429c462e8959953c6a16cae95ae0d6c), an account without code.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind an EIP-1967 proxy. Both signed entry points hash msg.sender with the order, wrap it in the Ethereum signed-message prefix (code at 0x453 and 0xbb7), recover it with OpenZeppelin-style ECDSA (s-value bound, precompile 1 called with all remaining gas at 0x1819), compare the result with storage slot 1 (TrustedSigner) and revert with "Invalid signature" when it differs (0x4c1 and 0xbe9). setSigner (selector 0x6c19e783, body at 0x8a5) calls the owner check at 0x1000 (msg.sender against the OpenZeppelin Ownable namespaced slot), refuses the zero address and writes slot 1. The owner is the same EOA as the signer; since setSigner checks msg.sender and no signature, the owner can still rotate after its own account takes real code. The owner can also upgrade through upgradeToAndCall.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation holds neither the selector 0x1626ba7e nor its shifted form, and no code-size branch precedes the signer comparison.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so the higher price alone breaks nothing.
- Ruled out: a key already with code: the signer 0x9ef4…0d6c has no code at the block and has sent 44 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

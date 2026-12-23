---
id: contract-b57eb580-7702-own-key-only
format: 2
title: This account loses signature validation if it adopts its delegate as real code
status: confirmed
severity: INFORMATIONAL
justification: Delegation keeps working. The same logic as real code cannot recover the account’s own address.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb57eb580329a9ab9ed122997b785bc1a5f89c6cc'
  code: bytecode
  code_url: https://etherscan.io/address/0xb57eb580329a9ab9ed122997b785bc1a5f89c6cc#code
  copies: 22320
  family: 15d256645f5c5739cf6a3dff35ebbbff
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the delegation or switch to logic that accepts another key before adopting real code.
evidence_level: bytecode
checks:
- id: account
  code: '0xb57eb580329a9ab9ed122997b785bc1a5f89c6cc'
  target: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  says: This account delegates to the runtime checked below.
  is: delegation
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: selector
  bytecode: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  has: '0x631626ba7e14610141'
  says: The ERC-1271 selector branches to 0x141.
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: entry
  bytecode: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  has: '0x5b34801561014d57600080fd5b5061010b61015c366004610b8e565b61037356'
  says: The entry calls 0x373.
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: result
  bytecode: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  has: '0x5b600061037f83836105c5565b61038a5760006103ac565b7f1626ba7e000000000000000000000000000000000000000000000000000000005b'
  says: The function returns zero on failure and ERC-1271 magic on success.
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: self
  bytecode: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  has: '0x5b60008060006105d48585610654565b50909250905060008160038111156105ee576105ee610e55565b148015610610575073ffffffffffffffffffffffffffffffffffffffff821630145b'
  says: Success requires error-free recovery and equality with ADDRESS.
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: sig
  bytecode: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  has: '0x5b6000806000835160410361068e5760208401516040850151606086015160001a6106808882858561075f56'
  says: A 65-byte signature goes to ECDSA recovery.
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  has: '0x60019060a0016020604051602081039080840390855afa1580156107ee573d6000803e3d6000fd5b50506040517fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0015191505073ffffffffffffffffffffffffffffffffffffffff81166108455750600092506001915082905061084f56'
  says: The call forwards gas to precompile 1 and rejects a zero result.
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: test
  call: '0xb57eb580329a9ab9ed122997b785bc1a5f89c6cc'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  says: The account rejects an empty signature.
  is: '0x00000000'
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-b57eb580, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-157, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The delegate accepts a signature only for the executing account. It has no vouch instruction.
    Delegation works, but installing this logic as real code loses signature validation. Keep delegation or choose
    another signing key. LOW to INFORMATIONAL under PQ-20. Refuter agreed. No correction.'
- who: "reader-157"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegation, ERC-1271 branch, recovery comparison to ADDRESS and zero result on an empty signature support the validation notice."
  claims: "866175c443460b6dd2d9e88f041666946b6390976b75967d3d51af6f0429aa09"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: the delegate's ERC-1271 routine returns the magic value only for an error-free recovery equal to ADDRESS; empty signature returned zero as the notes say."
  claims: "32da646fbc20306c0246cc1982c9d237df1d0b9f93c336f341c93eeb3048c065"
related: []
---

## What happens

This account delegates to a wallet that validates signatures by recovering the account’s own address. EIP-8151 still allows that check under delegation. If the account installs the same logic as real code, its signatures fail validation.

## Evidence

- [The account](https://etherscan.io/address/0xb57eb580329a9ab9ed122997b785bc1a5f89c6cc#code) delegates under EIP-7702.
- [The delegate](https://etherscan.io/address/0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2#code) compares the recovered signer with the account address before accepting a signature.

## Reviewer notes

### Mechanism

Selector 0x1626ba7e reaches 0x373 through 0x141. The routine calls 0x5c5, which checks recovery status and compares the signer with ADDRESS at 0x60e. Under delegation that is the account. The 65-byte branch at 0x654 reaches precompile 1 at 0x7dd. Failed validation returns zero instead of the ERC-1271 magic value.

### Checks

- Header facts: this address alone, at block 26,438,999; 22,320 addresses run this code.
- Ruled out: The address is itself a delegation, not the implementation.
- Ruled out: The validator does not consult another signer or write a transient vouch. Recovery uses GAS.
- Ruled out: The impact describes signature validation alone. No asset lock is asserted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.

---
id: contract-8fa38b0a-rotate-signer-before-migrating
format: 2
title: Order signers must be replaced before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer's account moves to real code; the owner can replace both signer keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fa38b0a1c6cc0ddaddf4da8fd54d3cea1266a77'
  code: bytecode
  code_url: https://etherscan.io/address/0x8fa38b0a1c6cc0ddaddf4da8fd54d3cea1266a77#code
  proxy_of: '0x1fe638b2a72235c6a0538f7bffa42951ead9796a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa710cee5c17874906783ecf8fa3656550e805612'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 175
impact: liveness
action: Replace a signer key through the owner's signer setter before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: verify
  bytecode: '0x1fe638b2a72235c6a0538f7bffa42951ead9796a'
  has: 6005546006546001600160a01b0391821691168161426357604051632abb22db60e11b815260040160405180910390fd5b5f6142716020850185615a4b565b915050600281146142985760405163cc29180160e01b815260048101829052602401610a8256
  says: the signature check loads the signers from slots 5 and 6, reverts when the first is unset and requires exactly
    two signatures
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  bytecode: '0x1fe638b2a72235c6a0538f7bffa42951ead9796a'
  has: 856001600160a01b0316826001600160a01b0316141580156143385750846001600160a01b0316826001600160a01b031614155b156143615760405163e74c68bb60e01b81526001600160a01b0383166004820152602401610a8256
  says: a recovered address that is neither stored signer reverts; the same comparison runs for the second, and
    the two must differ
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x1fe638b2a72235c6a0538f7bffa42951ead9796a'
  has: 60019060a0016020604051602081039080840390855afa
  says: signatures are recovered by a staticcall to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x1fe638b2a72235c6a0538f7bffa42951ead9796a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so a signer with code is not asked another way
  for:
  - evidence-1
  - what
- id: order
  bytecode: '0x1fe638b2a72235c6a0538f7bffa42951ead9796a'
  has: 5b612854848461423256
  says: the order check calls the signature check before it marks the order id used
  for:
  - what
- id: setter
  bytecode: '0x1fe638b2a72235c6a0538f7bffa42951ead9796a'
  has: 5b611dcc612176565b6001600160a01b0382161580611de957506001600160a01b038116155b80611e055750806001600160a01b0316826001600160a01b0316145b15611e2357604051635e231fff60e01b815260040160405180910390fd5b600580546001600160a01b03199081166001600160a01b03858116918217909355600680549092169284169283179091556040517f2e8fa8c70e87b9d5397cf0f23a0b49dc05a05638d84aca5f3ad312946b13a6cf905f90a3
  says: after the owner check, the setter requires two non-zero, different addresses and writes them to slots 5
    and 6
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dispatch
  bytecode: '0x1fe638b2a72235c6a0538f7bffa42951ead9796a'
  has: 5b348015610808575f80fd5b5061030b610817366004615437565b611dc456
  says: selector 0x974867d0 leads to the signer setter
  for:
  - action
  - evidence-2
- id: onlyowner
  bytecode: '0x1fe638b2a72235c6a0538f7bffa42951ead9796a'
  has: 5b3361217f611d90565b6001600160a01b0316146112365760405163118cdaa7
  says: the setter's guard compares the caller with the owner and reverts otherwise
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x8fa38b0a1c6cc0ddaddf4da8fd54d3cea1266a77'
  fn: owner()(address)
  is: '0xa710cee5c17874906783ecf8fa3656550e805612'
  says: the owner that can replace the signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xa710cee5c17874906783ecf8fa3656550e805612'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: signer1
  storage: '0x8fa38b0a1c6cc0ddaddf4da8fd54d3cea1266a77'
  slot: '0x5'
  is: '0x000000000000000000000000a011786047596d0b92178cd7086252fc48498764'
  says: the first stored signer
  for:
  - what
- id: signer2
  storage: '0x8fa38b0a1c6cc0ddaddf4da8fd54d3cea1266a77'
  slot: '0x6'
  is: '0x000000000000000000000000ab91e5282a2ab3c589d420e1c8a71d24404aab2c'
  says: the second stored signer
  for:
  - what
- id: paused
  call: '0x8fa38b0a1c6cc0ddaddf4da8fd54d3cea1266a77'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - evidence-2
- id: replay
  replay: '0xaf9f86bed469e0fe1a81c3b10ea9143ee97303eea5b3eabbe125d0f21b4a5045'
  run: eip8151
  ok: true
  says: a real bundle that calls this proxy succeeds under EIP-8151 with nobody migrating
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8fa38b0a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified proxy: a signed order needs ECDSA signatures from both stored signers (slots 5 and 6),
    no ERC-1271; the owner (live EOA) can replace both with the owner-only setter 0x974867d0, so the old row''s
    ''no setter'' was wrong. The dossier''s replay succeeds under EIP-8151 alone. Moved from signer-upgrade-only
    to rotate-signer-before-migrating (PQ-17), INFORMATIONAL, candidate (bytecode; who holds the signer keys is
    open). Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode at block 26438999: 0x4232 needs two signatures recovered from signers in slots 5/6, no 1271; selector 0x974867d0 -> 0x1dc4, onlyOwner (0x2176), rewrites both slots; owner is an EOA"
  claims: "26687a44fa48cf0a1ab3e09e9882412761bb7121a84af8ba3c9b6063f88ca09b"
related: []
---

## What happens

This contract accepts a signed order only with two ECDSA signatures, one from each of its two stored signer keys. If either signer's account moves to real code, signed orders fail until the owner replaces that key; an EIP-7702 delegation keeps working.

## Evidence

- Its [code](https://etherscan.io/address/0x1fe638b2a72235c6a0538f7bffa42951ead9796a#code) requires exactly two signatures, recovers each with ECDSA and requires the two stored signers, both distinct.
- The [owner](https://etherscan.io/address/0xa710cee5c17874906783ecf8fa3656550e805612) can replace both signer keys in one call; the contract is not paused.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x1fe6…796a (unverified). An internal order check (offset 0x27c8, reached from three external functions) rejects a zero or used order id and a passed deadline, then calls the signature check at 0x4232 and marks the order id used. The check at 0x4232 loads the two signers from slots 5 and 6, reverts if the first is unset, requires exactly two signatures, recovers each with OpenZeppelin ECDSA.recover (tryRecover then throw; the staticcall to precompile 1 forwards all gas), requires each recovered address to equal one of the two signers and the two to differ. Under EIP-8151 a signer whose account has real code recovers nothing, ECDSA.recover reverts, and every signed order fails. The setter (selector 0x974867d0, offset 0x1dc4) is onlyOwner (0x2176 compares the caller with the ERC-7201 Ownable slot, error 0x118cdaa7), requires both new signers non-zero and different, and writes slots 5 and 6.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key replaceable only by an upgrade, as the row said: the owner-only setter 0x974867d0 writes both signer slots, so this is a rotation notice.
- Ruled out: an ERC-1271 path: the implementation holds neither 0x1626ba7e nor 0x20c13b0b, and the recovered address is only compared with slots 5 and 6.
- Ruled out: a fixed gas amount for the recovery: the staticcall to precompile 1 passes GAS.
- Ruled out: a break with nobody migrating: the family's replay 0xaf9f86be… (an EntryPoint bundle that calls this proxy) succeeds under EIP-8151 alone; the direct order 0x779c6bb3… used 303,865 of its 700,000 gas limit.
- Ruled out: an unset or contract key: both signers are set at the block and hold no code; the owner is an account without code and no ownership transfer is pending.
- Ruled out: a paused or closed path: paused() is false and the contract made 175 calls in the 90 days to the block.

### Questions

- Who holds the two signer keys 0xa011…8764 and 0xab91…ab2c? Neither has sent a transaction; the owner's account submits the signed orders, which suggests the same operator, but no check shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: contract-18428a1e-signed-shortcut-lost
format: 2
title: Signed owner orders stop working for owners whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until an owner moves its account to real code, and that owner can still call directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18428a1ee4dc771f40b68d4f496b9dc653351a13'
  code: bytecode
  code_url: https://etherscan.io/address/0x18428a1ee4dc771f40b68d4f496b9dc653351a13#code
  copies: 2
  family: 74647d21407a1cb6782596e9faab340c
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Have owners send their operations by direct call, not by signature, before moving their accounts to real
  code.
evidence_level: bytecode
checks:
- id: signed-entry
  bytecode: '0x18428a1ee4dc771f40b68d4f496b9dc653351a13'
  has: 5b6040949294516020810190610a3781610a294630888c8c8961143f565b03601f1981018352826108e4565b5190206133eb565b
  says: the signed entry hashes the chain id, this address and its arguments and passes the hash to the recovery
    routine
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x18428a1ee4dc771f40b68d4f496b9dc653351a13'
  has: 5b61340292916133f9916153c0565b90939193615418565b60018060a01b0382165f525f602052600160ff60405f2054161515036101e9576001600160a01b0382165f9081526001602052604090205481111561345c57
  says: the recovered address must be flagged in the owner mapping (slot 0), and its nonce in slot 1 must increase
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x18428a1ee4dc771f40b68d4f496b9dc653351a13'
  has: 6082015282805260015afa1561064657
  says: the recovery is a static call to the ecrecover precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: direct-owner
  bytecode: '0x18428a1ee4dc771f40b68d4f496b9dc653351a13'
  has: 335f525f602052600160ff60405f2054161515036101e9576105285f6103aa926106a3610bea565b6106bf6106b86106b1610b6e565b93806112e3565b3691611318565b611d9a56
  says: function 0xbc73ddf0 requires the caller to be an owner and runs the same operation routine (0x1d9a) without
    a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x18428a1ee4dc771f40b68d4f496b9dc653351a13'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: add-owner
  selector: '0x18428a1ee4dc771f40b68d4f496b9dc653351a13'
  fn: addOwner(address)
  says: the code has addOwner, which an owner calls directly
  for:
  - evidence-2
- id: remove-owner
  selector: '0x18428a1ee4dc771f40b68d4f496b9dc653351a13'
  fn: removeOwner(address)
  says: the code has removeOwner, which an owner calls directly
  for:
  - evidence-2
- id: sweep-eth
  bytecode: '0x18428a1ee4dc771f40b68d4f496b9dc653351a13'
  has: 335f525f602052600160ff60405f2054161515036101e9575f80808047818115610703575b3390
  says: recoverEth sends the whole ETH balance to the calling owner
  for:
  - whose
- id: sweep-token
  bytecode: '0x18428a1ee4dc771f40b68d4f496b9dc653351a13'
  has: 335f525f602052600160ff60405f2054161515036101e9576001600160a01b031690801561
  says: recoverToken is owner-only and transfers a token to the calling owner
  for:
  - whose
- id: owner-1
  call: '0x18428a1ee4dc771f40b68d4f496b9dc653351a13'
  fn: checkOwner(address)(bool)
  args:
  - '0x8cc8c0cb623072cd9332e11fe29d03cfbbc8065d'
  is: true
  says: this account is an owner at the block
  for:
  - evidence-3
- id: owner-1-code
  code: '0x8cc8c0cb623072cd9332e11fe29d03cfbbc8065d'
  is: empty
  says: the owner is a plain account with no code at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18428a1e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified multi-owner executor: its two signed entries (0xe994e355, 0xf4724de3) recover with ecrecover
    only, require a marked owner and a rising nonce; an owner can run the same routine directly (0xbc73ddf0). Moved
    from PQ-17 to PQ-19 signed-shortcut-lost, INFORMATIONAL (was LOW), bytecode evidence, so a candidate. Refuter
    agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; the card's pattern and rating follow from its checks"
  claims: "99c6614d5ef484dde5c38a89d4d643a6ddeae6de21cb54214c53903f880b929b"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: the signed entry needs a flagged owner with a rising nonce through ecrecover, and 0xbc73ddf0 runs the same routine by direct call"
  claims: "99c6614d5ef484dde5c38a89d4d643a6ddeae6de21cb54214c53903f880b929b"
related: []
---

## What happens

This contract runs a list of operations when an owner calls it directly, or when a caller submits the list with an owner's ECDSA signature. An owner whose account takes real code loses the signed route but keeps the direct call; an EIP-7702 delegation keeps signing.

## Evidence

- The [code](https://etherscan.io/address/0x18428a1ee4dc771f40b68d4f496b9dc653351a13#code) recovers the signer of a signed call and requires a stored owner with a rising nonce.
- The same [code](https://etherscan.io/address/0x18428a1ee4dc771f40b68d4f496b9dc653351a13#code) lets an owner run the operations by direct call, and add or remove owners.
- [0x8cc8…065d](https://etherscan.io/address/0x8cc8c0cb623072cd9332e11fe29d03cfbbc8065d) is an owner and a plain account with no code at this block.

## Reviewer notes

### Mechanism

Bytecode only. Selector 0xe994e355 (bytes, uint256, bytes) hashes the chain id, this address and its arguments (offset 0x0a00) and jumps to 0x33eb, which calls OpenZeppelin-style ECDSA recovery (precompile 0x01 called with all remaining gas, 0x54d9), requires the recovered address to be flagged in the owner mapping at slot 0 (else revert NOT_OWNER at 0x01e9), requires the nonce stored for that signer in mapping slot 1 to increase (NONCE_NOT_INCREASING), stores it, and then runs the operation routine at 0x1d9a. Selector 0xbc73ddf0 (offset 0x064b) requires the caller to be flagged in the same owner mapping and runs the same routine at 0x1d9a. addOwner and removeOwner are callable by any owner. recoverEth and recoverToken send the contract's ETH or a token balance to a calling owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old root issue (a stored signer to rotate): an owner can do the same act by direct call through 0xbc73ddf0, so the signed route is a shortcut, not the only way.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS (bytes 0x6001 5a fa).
- Ruled out: the two latest traced transactions (0x52d2f940…, 0x7c57adad…) were sent to another contract, 0x6338afee…, which is not an owner here and runs different code; they are not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

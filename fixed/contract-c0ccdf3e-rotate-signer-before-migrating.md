---
id: contract-c0ccdf3e-rotate-signer-before-migrating
format: 2
title: Wallet's ECDSA owner keys stop counting once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a secp256k1 owner moves its account to real code; the wallet can add another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0ccdf3e22c9418b04392208215d288737a3e86c'
  code: decompiled
  code_url: code/0x3c24ef2039e74fc9db30eda38f613065c6370ffa505c2e4d2ee3995d12bf8fba.sol
  proxy_of: '0xcef0aac642f0f9b9cd575cc08faa511afdf54743'
  copies: 6
  family: ce9018e4c89a6066827cf32f0bf65b78
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Add a replacement owner key and remove the secp256k1 key before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: proxycode
  code: '0xc0ccdf3e22c9418b04392208215d288737a3e86c'
  is: contract
  bytes: 93
  says: the address holds real contract code (the proxy), not an EIP-7702 delegation
  for:
  - notes
- id: selfkey
  bytecode: '0xcef0aac642f0f9b9cd575cc08faa511afdf54743'
  has: 5b90611ca692612c96565b50506001600160a01b03163003611c4a57630b135d3f60e11b9056
  says: the 65-byte isValidSignature branch accepts a signature only when the recovered address is the wallet's
    own address
  for:
  - notes
- id: ownerkey
  bytecode: '0xcef0aac642f0f9b9cd575cc08faa511afdf54743'
  has: 612c96565b50506001600160a01b0381161561309357604051613810816104676020820194856014916bffffffffffffffffffffffff199060601b1681520190565b519020149056
  says: the secp256k1 key check recovers an address with ECDSA, rejects zero, and compares keccak256 of the recovered
    address with the stored key
  for:
  - evidence-1
  - justification
  - what
- id: keytypes
  bytecode: '0xcef0aac642f0f9b9cd575cc08faa511afdf54743'
  has: 60018214612e6a5760028214612e5f5760209394612e1860405196879586948594639b2c81d360e01b865260048601612dad565b03915afa5f9181612e2e575b50610a9857505f90565b612e5191925060203d602011612e58575b612e4981836108fb565b810190612d75565b905f612e24565b503d612e3f565b9050610a989361394a565b9050610a98936137ab56
  says: the key type picks the check, type 1 ECDSA at 0x37ab, type 2 another scheme at 0x394a, others an external
    verifier (0x9b2c81d3)
  for:
  - evidence-1
  - what
- id: addowner
  selector: '0xcef0aac642f0f9b9cd575cc08faa511afdf54743'
  fn: addOwner(bytes32,address,uint256)
  says: the wallet has a function that registers a new owner key
  for:
  - action
  - justification
- id: removeowner
  selector: '0xcef0aac642f0f9b9cd575cc08faa511afdf54743'
  fn: removeOwner(bytes32)
  says: the wallet has a function that removes an owner key
  for:
  - action
- id: owner
  call: '0xc0ccdf3e22c9418b04392208215d288737a3e86c'
  fn: hasOwner(bytes32)(bool)
  args:
  - '0x9749b43197c94b61a189ab175bf73fb7813d3ba441288ab76163e153bfc299ff'
  is: true
  says: an owner key whose id is keccak256 of the address 0xe1c56e76a2ae0c7e3e9d676b8e1733a17a9da988 is registered
    at the block
  for:
  - notes
- id: owners
  call: '0xc0ccdf3e22c9418b04392208215d288737a3e86c'
  fn: ownerCount()(uint256)
  is: 2
  says: the wallet has two owner keys at the block
  for:
  - what
- id: key-flag
  storage: '0xc0ccdf3e22c9418b04392208215d288737a3e86c'
  slot: '0x8aff5c9ab347929602962a17c4cfe018d73e9b86af008058b2052e46d0b41506'
  is: '0x0000000000000100000000000000000000000000000000000000000000000000'
  says: "the owner key's word: self-call flag at bit 200 set, expiry 0, no hook"
  for:
  - notes
- id: key-type
  storage: '0xc0ccdf3e22c9418b04392208215d288737a3e86c'
  slot: '0x26c9565caf7380edf40bdfad5b6dcd9f87946f013037ba9f63f3f6a361e79a96'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner key exists and is type 1, secp256k1
  for:
  - notes
- id: exec-direct
  bytecode: '0xcef0aac642f0f9b9cd575cc08faa511afdf54743'
  has: 5b6040513360601b6001600160601b03191660208201908152610afc91610af48160348101610467565b5190206123d956
  says: execute takes the key id as keccak256(msg.sender), with no EntryPoint gate
  for:
  - notes
- id: exec-gate
  bytecode: '0xcef0aac642f0f9b9cd575cc08faa511afdf54743'
  has: 5b91906001600160a01b0316158015610b64575b610b5157
  says: the direct call reverts only if the key is missing or expired
  for:
  - notes
- id: expiry
  bytecode: '0xcef0aac642f0f9b9cd575cc08faa511afdf54743'
  has: 5b60a01c64ffffffffff1680151590816123d2575090565b905042119056
  says: an expiry of 0 never expires
  for:
  - notes
- id: self-flag
  bytecode: '0xcef0aac642f0f9b9cd575cc08faa511afdf54743'
  has: 5b6001600160a01b03821692909160c81c60ff1660011490
  says: the self-call permission is the key word's byte at bit 200 equal to 1
  for:
  - notes
- id: self-revert
  bytecode: '0xcef0aac642f0f9b9cd575cc08faa511afdf54743'
  has: 5b636d9677b160e01b5f5260045ffd5b5083156131f356
  says: a call to the wallet itself reverts unless that flag is set
  for:
  - notes
- id: add-self
  bytecode: '0xcef0aac642f0f9b9cd575cc08faa511afdf54743'
  has: 5b3461033a57610e3e36610e0d565b9130330361074e57
  says: addOwner accepts only the wallet itself as caller
  for:
  - notes
- id: remove-self
  bytecode: '0xcef0aac642f0f9b9cd575cc08faa511afdf54743'
  has: 5b3461033a57602036600319011261033a5760043530330361074e57
  says: removeOwner accepts only the wallet itself as caller
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c0ccdf3e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified code behind a proxy, read from its bytes: a smart wallet with two owner keys whose secp256k1
    keys are checked by ECDSA recovery against the stored key; one such key is an unexpired admin key, so the wallet
    can add a replacement first. The address is a proxy, so its own-address branch never matches: moved from LOW
    PQ-20 to INFORMATIONAL PQ-17, a migration notice; a candidate at bytecode level. The refuter agreed after one
    read; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: secp256k1 owner keys are checked by ECDSA recovery against the stored key (ownerkey, keytypes); addOwner and removeOwner exist (addowner, removeowner); two owners (owners)"
  claims: "680e3373a76fda6439969af098cc74adfa523971ae710b46a0a36f10ec283d9c"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the secp256k1 owner key's own address calls the wallet's execute directly (exec-direct, exec-gate; the key never expires: key-flag, expiry), and its self-call flag (key-flag, self-flag, self-revert) lets that batch call the wallet's addOwner and removeOwner (add-self, remove-self), adding a replacement key without recovering the old one."
related: []
---

## What happens

This smart wallet has two owner keys and accepts their signatures; for a secp256k1 key it recovers the signer's address with ECDSA and compares it with the stored key. If that owner's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [Wallet code](https://etherscan.io/address/0xcef0aac642f0f9b9cd575cc08faa511afdf54743#code) picks the check by key type and, for a secp256k1 key, compares the recovered address with the stored owner.

## Reviewer notes

### Mechanism

The address is a 93-byte EIP-1967 proxy whose implementation is unverified code naming itself SmartWallet 2.0.0. A keyed signature starts with a 32-byte key id and a 6-byte expiry; the key is loaded and its type picks the check (bytes at 0x2de5): type 1 jumps to 0x37ab, which recovers the address with ECDSA (helper 0x2c96, precompile 0x01) and requires keccak256 of the 20-byte recovered address to equal the stored key value; type 2 goes to 0x394a (P-256 through the 0x100 precompile and SHA-256, WebAuthn); any other type asks an external verifier contract with selector 0x9b2c81d3. Owners are managed by addOwner(bytes32,address,uint256), updateOwner and removeOwner(bytes32), each callable only by the wallet itself (ADDRESS CALLER SUB before the body), so a change is made through a call signed by an existing key. Under EIP-8151 the recovery for a secp256k1 owner whose account has real code returns nothing and the type-1 check fails; a delegation still recovers. At the block the wallet has 2 owner keys, and hasOwner is true for key id keccak256 of 0xe1c56e76a2ae0c7e3e9d676b8e1733a17a9da988, the address recovered in its transaction of block 26,386,880; the type of each key is not read.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: The row's claim that the code accepts only the account's own key: the 65-byte branch of isValidSignature compares the recovered address with the wallet's own address (bytes at 0x1c9c), but this address holds real proxy code, so no key signs for it; the keyed owner path is what runs here, and the real recovery the study saw returned an address other than the wallet.
- Ruled out: Owner keys of other types (P-256, WebAuthn, external verifier contracts) do not go through ECDSA and are not affected.
- Ruled out: Other addresses running the same implementation are not this card's subject.

### Questions

- Which key type does each of the wallet's two owner keys have at the block, and is the key with id 0x9749b431... (keccak256 of 0xe1c56e76a2ae0c7e3e9d676b8e1733a17a9da988) of type 1, secp256k1? The wallet's OwnerAdded and OwnerUpdated logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the owner key calls execute directly and adds a replacement owner.

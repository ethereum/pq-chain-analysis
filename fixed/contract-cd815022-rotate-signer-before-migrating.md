---
id: contract-cd815022-rotate-signer-before-migrating
format: 2
title: PMM vault operator must be replaced before its key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator moves its account to real code; the owner Safe can list a new operator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd81502214d405f40ff14884f2b3962a2f822d67'
  code: bytecode
  code_url: https://etherscan.io/address/0xcd81502214d405f40ff14884f2b3962a2f822d67#code
  proxy_of: '0x2e9f95c5327e3c6c30d6601b4bb1b527defea577'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0a19711f1b1696bf1fb93478bb3e5f454a3ab07b'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: List a new operator with setOperator before the current operator's account moves to real code.
evidence_level: bytecode
checks:
- id: unset
  call: '0xcd81502214d405f40ff14884f2b3962a2f822d67'
  data: '0x558a7297000000000000000000000000199eda525acfa49383197e2452beb5a44c49b6b10000000000000000000000000000000000000000000000000000000000000000'
  from: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  is: 0x
  says: a call from the owner Safe to setOperator(0x199eda52, false) succeeds
  for:
  - action
  - evidence-2
  - justification
- id: op-cannot-set
  call: '0xcd81502214d405f40ff14884f2b3962a2f822d67'
  data: '0x558a7297000000000000000000000000199eda525acfa49383197e2452beb5a44c49b6b10000000000000000000000000000000000000000000000000000000000000000'
  from: '0x199eda525acfa49383197e2452beb5a44c49b6b1'
  reverts_with: '0x118cdaa7000000000000000000000000199eda525acfa49383197e2452beb5a44c49b6b1'
  says: the operator cannot call setOperator (owner only)
  for:
  - action
- id: sel-isvalidsig
  selector: '0x2e9f95c5327e3c6c30d6601b4bb1b527defea577'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation exposes the ERC-1271 check
  for:
  - evidence-1
  - what
- id: ecdsa-err
  bytecode: '0x2e9f95c5327e3c6c30d6601b4bb1b527defea577'
  has: f645eedf
  says: the code carries OpenZeppelin ECDSA's invalid-signature error
  for:
  - evidence-1
  - what
- id: sel-isoperator
  selector: '0x2e9f95c5327e3c6c30d6601b4bb1b527defea577'
  fn: isOperator(address)
  says: the vault keeps an operator list
  for:
  - evidence-1
  - what
- id: sel-setoperator
  selector: '0x2e9f95c5327e3c6c30d6601b4bb1b527defea577'
  fn: setOperator(address,bool)
  says: setOperator is in the code
  for:
  - evidence-2
- id: ownererr
  bytecode: '0x2e9f95c5327e3c6c30d6601b4bb1b527defea577'
  has: 118cdaa7
  says: owner-only functions revert with OwnableUnauthorizedAccount
  for:
  - evidence-2
  - whose
- id: owner
  call: '0xcd81502214d405f40ff14884f2b3962a2f822d67'
  fn: owner()(address)
  is: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  says: the owner is Safe 0x91fd0998
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: admin-owner
  call: '0x0a19711f1b1696bf1fb93478bb3e5f454a3ab07b'
  fn: owner()(address)
  is: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  says: the proxy admin is owned by the same Safe
  for:
  - notes
- id: threshold
  call: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owners must sign
  for:
  - evidence-2
  - justification
- id: op
  call: '0xcd81502214d405f40ff14884f2b3962a2f822d67'
  fn: isOperator(address)(bool)
  args:
  - '0x199eda525acfa49383197e2452beb5a44c49b6b1'
  is: 'true'
  says: the key recovered in past orders is still an operator
  for:
  - what
- id: opcode
  code: '0x199eda525acfa49383197e2452beb5a44c49b6b1'
  is: empty
  says: that operator is a plain key
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcd81502214d405f40ff14884f2b3962a2f822d67'
  is: '0'
  says: the vault holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cd815022, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Market-maker vault (unverified; ERC-1271 maker): its isValidSignature accepts an order only when
    ECDSA recovers an address on its operator list; the listed operator 0x199eda52 is plain, so if it moves its
    account to real code the vault refuses its orders. The 2-of-5 owner Safe can list a new operator first (setOperator
    from the Safe succeeds; from the operator it reverts). A separate issue from this address''s LOW PQ-4 card (forgeable
    operator key): INFORMATIONAL PQ-17 notice. Holds 0 ETH. Stays a candidate (decompiled code). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature, the ECDSA error, isOperator(0x199eda52)=true on a plain key, and owner-only setOperator callable by the 2-of-5 Safe owner all pass on the node"
  claims: "dc0d2b055c39638348d9743a258f53d057ee8ef67b140c9c8fa4ee4d25ff0fbb"
related: []
---

## What happens

This vault approves PMM orders as an ERC-1271 maker when ECDSA recovers an address on its operator list. If the listed operator moves its account to real code, its signatures stop recovering and orders fail; an EIP-7702 delegation keeps working. It holds no ETH at the block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xcd81502214d405f40ff14884f2b3962a2f822d67#code) recovers the signer with ECDSA and checks the operator list.
- [setOperator](https://etherscan.io/address/0xcd81502214d405f40ff14884f2b3962a2f822d67#code) is owner-only; the owner is a 2-of-5 Safe that can list another operator.

## Reviewer notes

### Mechanism

EIP-1967 proxy over unverified implementation 0x2e9f95c5. Decompiled isValidSignature (0x1626ba7e) requires a 65-byte signature, recovers it with OpenZeppelin ECDSA (errors in bytecode) and returns the magic value only when the recovered address is flagged in the operator mapping (isOperator). Under EIP-8151 an operator whose account holds real code recovers nothing, so its orders are refused. setOperator (0x558a7297) is owner-only (OwnableUnauthorizedAccount); owner() is a Safe with threshold 2, which can flag a new operator; the ProxyAdmin is owned by the same Safe.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: the decompiled check only recovers ECDSA.
- Ruled out: sameness with the quantum-exposure card of this vault (operator key forgeable by a quantum attacker): that is a different issue (forgery today's key) under another category; this notice is about the operator migrating, so it stands as its own card and the reader links the two.
- Ruled out: the sender-gas-limits row of this address was settled removed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

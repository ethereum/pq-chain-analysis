---
id: contract-b6807524-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the assignee key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the stored assignee key moves its account to real code; the admin can then set a new
  assignee.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6807524f9b2a5c980a836a8b1ee2d8b0ac42c97'
  code: bytecode
  code_url: https://etherscan.io/address/0xb6807524f9b2a5c980a836a8b1ee2d8b0ac42c97#code
  proxy_of: '0x70a6f5a39cb433e31472c61488201e907ed48820'
  copies: 1
  upgradeable: 'yes'
  admin: '0x18121e7e4a42c81f3023ce851145c89727ffac9e'
value:
  usd: 1565
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new assignee key with setAssignee before moving the current assignee's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x70a6f5a39cb433e31472c61488201e907ed48820'
  has: '0x015afa15'
  says: the code calls the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x70a6f5a39cb433e31472c61488201e907ed48820'
  has: '0x9092919261575c565b1603611e6c5780'
  says: the recovered address is compared with the stored assignee and the claim reverts if they differ
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: msg
  bytecode: '0x70a6f5a39cb433e31472c61488201e907ed48820'
  has: '0x696e76616c69642061737369676e6565'
  says: the revert reason "invalid assignee" is in the code
  for:
  - evidence-1
- id: slot8
  bytecode: '0x70a6f5a39cb433e31472c61488201e907ed48820'
  has: '0x01600160a01b03600854168015'
  says: the claim loads the assignee address from slot 8 and requires it nonzero
  for:
  - notes
- id: assignee
  storage: '0xb6807524f9b2a5c980a836a8b1ee2d8b0ac42c97'
  slot: '0x8'
  is: '0x00000000000000000000000265851398a256be44900645e6224a645e72675777'
  says: the proxy's slot 8 holds the assignee 0x65851398a256be44900645e6224a645e72675777 (and the closed-sale state
    byte 2)
  for:
  - action
  - what
- id: assignee-code
  code: '0x65851398a256be44900645e6224a645e72675777'
  is: empty
  says: the assignee key has no code at the block
  for:
  - notes
- id: payout
  bytecode: '0x70a6f5a39cb433e31472c61488201e907ed48820'
  has: '0x1d3857600080808084335af1611c'
  says: the claim sends ETH to the caller with a full-gas call
  for:
  - what
  - whose
- id: setter
  bytecode: '0x70a6f5a39cb433e31472c61488201e907ed48820'
  has: '0x166001600160a01b0319600854161760085560'
  says: setAssignee replaces the address in slot 8
  for:
  - action
  - justification
  - what
- id: setter-sel
  selector: '0x70a6f5a39cb433e31472c61488201e907ed48820'
  fn: setAssignee(address)
  says: setAssignee is a function of the implementation
  for:
  - notes
- id: guard
  bytecode: '0x70a6f5a39cb433e31472c61488201e907ed48820'
  has: '0x3360009081527fb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d602052604090205460ff161561'
  says: setAssignee and recoverNative require the caller to hold DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: admin
  call: '0xb6807524f9b2a5c980a836a8b1ee2d8b0ac42c97'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x12d365730293cec9658ce39f58c9437efacf893a'
  is: 'true'
  says: the EOA 0x12d36573 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - justification
  - what
- id: admin-nonce
  nonce: '0x12d365730293cec9658ce39f58c9437efacf893a'
  is: 72
  says: the admin account is in use
  for:
  - notes
- id: rescue
  bytecode: '0x70a6f5a39cb433e31472c61488201e907ed48820'
  has: '0x2d0361471e565b600080808047335af150'
  says: recoverNative sends the whole balance to the admin caller with a full-gas call
  for:
  - notes
- id: no1271
  bytecode: '0x70a6f5a39cb433e31472c61488201e907ed48820'
  says: the code does not hold the ERC-1271 selector 0x1626ba7e
  has: '0x1626ba7e'
  absent: true
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb6807524f9b2a5c980a836a8b1ee2d8b0ac42c97'
  is: '769115000000000000'
  says: the proxy holds 0.769115 ETH
  for:
  - notes
- id: no1271-legacy
  bytecode: '0x70a6f5a39cb433e31472c61488201e907ed48820'
  has: '0x20c13b0b'
  absent: true
  says: the code does not hold the legacy ERC-1271 selector 0x20c13b0b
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
- who: r-b6807524, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy (EIP-1967) of the unverified implementation 0x70a6f5a3. A reward claim (selector 0xb270c4d0)
    pays the caller only with an ECDSA signature from the stored assignee key 0x6585…, read from slot 8, with no
    ERC-1271 path. The admin (DEFAULT_ADMIN_ROLE, a live EOA) can replace the assignee with setAssignee. The sale
    is closed, but the claim path does not read that state, so it stays open. recoverNative and recoverErc20 pay
    the admin, not a claimant. Re-rated LOW -> INFORMATIONAL PQ-17, liveness. Holds 0.769 ETH. Candidate on bytecode
    evidence; what is owed to claimants needs logs. Added in review as the proxy of a removed implementation. The
    refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim 0xb270c4d0 ecrecovers and reverts 'invalid assignee' unless equal to slot-8 key 0x65851398 (no code); setAssignee admin-guarded, admin live; no ERC-1271"
  claims: "e5e4c14dbf5307320903e6a96b26e209aee8d6e7828972729887911c24d27123"
related: []
---

## What happens

This sale contract pays a claim to its caller only when the claim carries an ECDSA signature of one stored assignee key. If that key's account takes real code, every claim fails until the admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's code](https://etherscan.io/address/0x70a6f5a39cb433e31472c61488201e907ed48820#code) recovers the signer with ecrecover and reverts with "invalid assignee" unless it equals the stored key.

## Reviewer notes

### Mechanism

Unverified implementation 0x70a6f5a3 (EIP-712 domain TokensAcquireContract V1). Selector 0xb270c4d0 takes two dynamic arguments, a deadline and v, r, s. It requires the assignee (low 20 bytes of slot 8) to be nonzero and the deadline to be in the future, builds an EIP-712 digest that includes the caller, recovers it with ecrecover (precompile 0x01, all gas) and reverts with "invalid assignee" unless the result equals slot 8. It then marks the hash used and sends the caller the amounts it records (ETH by a full-gas call, tokens by transfer). setAssignee (0x98b558df) rewrites the low 20 bytes of slot 8 and is guarded by DEFAULT_ADMIN_ROLE, which the EOA 0x12d36573 holds at the block. The sale itself is closed (byte 20 of slot 8 is 2), but the claim path does not read that byte.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds neither 0x1626ba7e nor 0x20c13b0b, and the recovered address is compared directly with slot 8.
- Ruled out: a dead setter: setAssignee is guarded by DEFAULT_ADMIN_ROLE, held at the block by the EOA 0x12d36573 (nonce 72), which also owns the ProxyAdmin.
- Ruled out: the assignee as a contract today: 0x65851398 has no code at the block.
- Ruled out: funds-locked: recoverNative sends the whole ETH balance to a DEFAULT_ADMIN_ROLE caller with a full-gas call, so the 0.769 ETH is not stuck behind a 2,300-gas transfer.

### Questions

- How much of the 0.769 ETH and of the token balance is owed to claimants rather than to the team? The amounts are kept per claim code, which the reader cannot list without logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

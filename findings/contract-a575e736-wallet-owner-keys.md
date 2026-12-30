---
id: contract-a575e736-wallet-owner-keys
format: 2
title: 'Wallet with seven fixed ECDSA owners: forging three of their keys moves its ETH'
status: candidate
severity: CRITICAL
justification: Three of seven forged owner keys take everything; nothing changes the owners, and the money isn't shown as theirs.
category: quantum-exposure
pattern: PQ-12
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  code: bytecode
  code_url: https://etherscan.io/address/0xa575e736f8140a3ca3d336e593e99f369a1ca31e#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 5053
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: lencheck
  bytecode: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
- id: loop
  bytecode: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls the ecrecover precompile
  for:
  - evidence-1
- id: recover
  bytecode: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  fn: getOwners()
  says: one selector lists the owners
  for:
  - evidence-2
  - what
- id: selisowner
  selector: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  fn: isOwner(address)
  says: one selector is the owner lookup
  for:
  - evidence-2
  - what
- id: selthreshold
  selector: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  fn: threshold()
  says: one selector is the threshold getter
  for:
  - evidence-2
  - what
- id: no1271a
  selector: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: threshold
  call: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  fn: getOwners()(address[])
  is:
  - '0x2aa9557cabcbd241c0701e0db81cd954f8e18cb0'
  - '0x3f7fafd5b48a5bdd5c08932f3f28b1cae9d06d0c'
  - '0xa78cc365f426c8bce832c79f3c6f95fa9ceface2'
  - '0xce60a9ac749febcf8ee84c2c1949573f72165caa'
  - '0xea66be1379e04677c292f193363f700022227494'
  - '0xeb3fe81f97d4e12f228e352895e553122f041f9e'
  - '0xeed4b9f3056185891ed8f764709aa08729296b77'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  fn: nonce()(uint256)
  is: 2
  says: two signed executes have run
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  is: '2800000000000000000'
  says: the wallet holds 2.8 ETH
  for:
  - what
- id: o1
  code: '0x2aa9557cabcbd241c0701e0db81cd954f8e18cb0'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: n1
  nonce: '0x2aa9557cabcbd241c0701e0db81cd954f8e18cb0'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - evidence-3
- id: o2
  code: '0x3f7fafd5b48a5bdd5c08932f3f28b1cae9d06d0c'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: n2
  nonce: '0x3f7fafd5b48a5bdd5c08932f3f28b1cae9d06d0c'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - evidence-3
- id: o3
  code: '0xa78cc365f426c8bce832c79f3c6f95fa9ceface2'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: n3
  nonce: '0xa78cc365f426c8bce832c79f3c6f95fa9ceface2'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - evidence-3
- id: o4
  code: '0xce60a9ac749febcf8ee84c2c1949573f72165caa'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: n4
  nonce: '0xce60a9ac749febcf8ee84c2c1949573f72165caa'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - evidence-3
- id: o5
  code: '0xea66be1379e04677c292f193363f700022227494'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: n5
  nonce: '0xea66be1379e04677c292f193363f700022227494'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - evidence-3
- id: o6
  code: '0xeb3fe81f97d4e12f228e352895e553122f041f9e'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: n6
  nonce: '0xeb3fe81f97d4e12f228e352895e553122f041f9e'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - evidence-3
- id: o7
  code: '0xeed4b9f3056185891ed8f764709aa08729296b77'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
- id: n7
  nonce: '0xeed4b9f3056185891ed8f764709aa08729296b77'
  is: 0
  says: owner 7 has sent no transaction
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Brief checks show 3-of-7 ecrecover owners in storage, only the nonce written, no ERC-1271 selector or owner setter, 2.8 ETH held; PQ-12 covers owner keys of a wallet holding assets."
  claims: "2a3198c54fe9c22f1ec44459aa4dd2e2b14d912f8b1a00c9b9e310a24497f913"
related: []
---

## What happens

This wallet pays out once three of its seven owners sign with ECDSA; it holds 2.8 ETH. No function changes the owners or the code, so forging three owner keys takes everything. An owner that upgrades its own account stays forgeable: the wallet never asks it.

## Evidence

- [Its code](https://etherscan.io/address/0xa575e736f8140a3ca3d336e593e99f369a1ca31e#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0xa575e736f8140a3ca3d336e593e99f369a1ca31e#code), only execute writes state, and only the nonce: nothing adds or replaces an owner.
- None of its [seven owners](https://etherscan.io/address/0xa575e736f8140a3ca3d336e593e99f369a1ca31e#readContract) has real code or has sent a transaction.

## Reviewer notes

### Mechanism

Same code as the filed wallet (family 41d5f6fd, unverified, read from bytecode): execute requires exactly threshold signatures (slot 1, 3 here), recovers each with precompile 0x01, requires ascending owner addresses marked in the isOwner mapping (slot 2), then writes nonce+1 and calls the signed destination. Only that nonce is written; no owner setter, no ERC-1271 selector. This address's own state: 7 owners, 2.8 ETH, nonce 2.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: owner change or upgrade: the sstore check shows the only storage write is the nonce.
- Ruled out: a check of an owner's account: neither ERC-1271 selector is present, so an owner that upgrades in place stays forgeable.
- Ruled out: owners already moved: all seven accounts are empty with nonce 0 at the block, presumed live.
- Ruled out: the EIP-8151 effect: a separate migration notice would carry it; this card is the quantum exposure alone.
- Ruled out: other copies: 621 more addresses run this code; this card is this address alone (2.8 ETH, two executes).

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.

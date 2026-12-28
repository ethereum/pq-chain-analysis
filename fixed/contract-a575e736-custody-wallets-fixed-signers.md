---
id: contract-a575e736-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its ETH if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if five owners move accounts to real code; three owners can first move the ETH.
category: migration-notice
pattern: PQ-17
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
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000fa98f99206f0733d251010ce48b95dd955a145f8000000000000000000000000000000000000000000000000000051dac207a0000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000377ff485062db36ec724dac0edbdb8d0d870bf40bcfff3cffde40f5f9f7edbb69d9eb38894c17e29c9328ff5964b2ed6dc3ea9e409d239320bcb7c7561d037e16a8fa1640f7263e86b88ce4137271bb9618a538bfefe7fc4751daec46c6e5554300000000000000000000000000000000000000000000000000000000000000030cd9ae6c265b965b20d8d1dfc6521c40c12608f7f97ec6dbfe16ce0a09404f2925482580f6c9392a2a422ae2b46101fe5c47c4a174008e65668abc86f20e04ce47e62eba7bbe8a9dcf4aaefb3218b59746b09438f6a8b297991497d5c2c30acf0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 24376433
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000fa98f99206f0733d251010ce48b95dd955a145f8000000000000000000000000000000000000000000000000000051dac207a0000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000377ff485062db36ec724dac0edbdb8d0d870bf40bcfff3cffde40f5f9f7edbb69d9eb38894c17e29c9328ff5964b2ed6dc3ea9e409d239320bcb7c7561d037e16a8fa1640f7263e86b88ce4137271bb9618a538bfefe7fc4751daec46c6e5554300000000000000000000000000000000000000000000000000000000000000030cd9ae6c265b965b20d8d1dfc6521c40c12608f7f97ec6dbfe16ce0a09404f2925482580f6c9392a2a422ae2b46101fe5c47c4a174008e65668abc86f20e04ce47e62eba7bbe8a9dcf4aaefb3218b59746b09438f6a8b297991497d5c2c30acf0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 24376433
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: lencheck
  bytecode: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
  - what
- id: loop
  bytecode: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2
  for:
  - evidence-1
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
  - justification
- id: selgetowners
  selector: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  fn: getOwners()
  says: one selector lists the owners
  for:
  - evidence-2
- id: selisowner
  selector: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  fn: isOwner(address)
  says: one selector is the owner lookup
  for:
  - evidence-2
- id: selthreshold
  selector: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  fn: threshold()
  says: one selector is the threshold getter
  for:
  - evidence-2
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
  - action
  - justification
  - what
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
- id: nonce
  call: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  fn: nonce()(uint256)
  is: 2
  says: two signed executes have run
  for:
  - what
- id: nonce-old
  call: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  fn: nonce()(uint256)
  is: 2
  at: 25000000
  says: the nonce was already 2 at block 25,000,000, so no execute ran since
  for:
  - what
- id: balance-old
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  is: '2800000000000000000'
  at: 25000000
  says: the wallet held the same 2.8 ETH at block 25,000,000
  for:
  - what
- id: code
  code: '0xa575e736f8140a3ca3d336e593e99f369a1ca31e'
  is: contract
  bytes: 5201
  says: the address runs 5,201 bytes of code, the size of the family's code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by brief.md: 3-of-7 fixed owners recovered with ecrecover, no ERC-1271 selector, only nonce written, 2.8 ETH; PQ-17 fits and the PQ-12 card is a different issue."
  claims: "c932547ba52c97538541a407cb2ace2d21afa4cb7edb5273bc76232c48c7780a"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the seven owners lose; an owner sends execute (the executor field the owners sign is the caller or zero, per the same-runtime card contract-40f9f920) after calling the signing owners' wallets, which vouch for the threshold signatures execute recovers (checks loop, recover); the payout is a call to the signed destination with the signed value and data (check callseg)."
related: [contract-a575e736-wallet-owner-keys]
---

## What happens

This wallet pays out when three of its seven fixed owners sign with ECDSA; it holds 2.8 ETH. An owner whose account takes real code stops counting; if five do, the ETH is locked. An EIP-7702 delegation keeps working. It has been idle since at least block 25,000,000.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xa575e736f8140a3ca3d336e593e99f369a1ca31e#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0xa575e736f8140a3ca3d336e593e99f369a1ca31e#code), only execute writes state, and only the nonce: nothing adds or replaces an owner.
- None of its [seven owners](https://etherscan.io/address/0xa575e736f8140a3ca3d336e593e99f369a1ca31e#readContract) has real code or has sent a transaction.

## Reviewer notes

### Mechanism

Same code as the filed wallet contract-40f9f920 (code hash 0xde6740cf…, unverified, read from bytecode): execute needs exactly threshold signatures (slot 1, 3 here), recovers each with precompile 0x01, requires ascending owner addresses marked in the isOwner mapping (slot 2), writes nonce+1 and calls the signed destination. No owner setter, no ERC-1271 selector, no delegatecall. This address: 7 owners (not the parent's), 2.8 ETH, nonce 2, idle at least since block 25,000,000. The forged-key exposure is the PQ-12 card of this address; this card is the EIP-8151 notice.

Who can send: the signers name the sender in what they sign, and execute refuses any other caller. The code also takes an empty name, but both payments this wallet had made by 2026-12-28 named 0xb5177838, the custodian's own account, which sends every call to this wallet and its sisters. So the custodian sends each payment, and its owners' wallets can vouch in that transaction: covered, also when the money is its customers', who neither sign nor send (patterns.md PQ-17; the census on #6156).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: owner change or upgrade: the only storage write is the nonce (sstore).
- Ruled out: an ERC-1271 path for owners with code: neither selector is present.
- Ruled out: owners already moved: all seven accounts are empty with nonce 0 at the block, presumed live.
- Ruled out: breaks by itself: the recovery gets all remaining gas (same code as the parent, whose replay under EIP-8151 alone succeeds).
- Ruled out: other copies: 621 more addresses run this code; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: the caller gate is checked: only the custodian's account sends (#6123, #6156).

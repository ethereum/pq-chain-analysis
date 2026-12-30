---
id: contract-cc40d729-wallet-owner-keys
format: 2
title: 'Wallet with seven fixed ECDSA owners: forging three of their keys moves its LINK'
status: candidate
severity: CRITICAL
justification: Three of seven forged owner keys take everything; nothing changes the owners, and the money isn't shown as theirs.
category: quantum-exposure
pattern: PQ-12
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  code: bytecode
  code_url: https://etherscan.io/address/0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 2155687
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: fallback
  bytecode: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - what
- id: executor
  bytecode: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - what
- id: lencheck
  bytecode: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
  - what
- id: loop
  bytecode: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
  - what
- id: selisowner
  selector: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
  - what
- id: selthreshold
  selector: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
  - what
- id: no1271a
  selector: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: threshold
  call: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  fn: getOwners()(address[])
  is:
  - '0x02c7880df6e60626edc2337acbd673146149ee50'
  - '0x572d5cfa3d0c1a717c520b325b497d9d27823aa8'
  - '0x630c88f7d74e32082f597234db34f8fa517db1b3'
  - '0xb311f0d928f73e014edbecff546fbe7bd7be798f'
  - '0xe478c4c7c613b978c7578e9711ed4247d7d3ca22'
  - '0xf1847d66b092fc336e87320b0eb87db57b09c2e0'
  - '0xf6e6034803d92b901abe31bb0ef4b2a10880ec4c'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - justification
  - what
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  is: '235047037460000000000000'
  says: the wallet holds 235,047.03 LINK
  for:
  - evidence-3
  - what
- id: noeth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: nonce
  call: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  fn: nonce()(uint256)
  is: 2
  says: two signed executes have run
  for:
  - notes
- id: nonce-early
  call: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  fn: nonce()(uint256)
  is: 0
  at: 25000000
  says: no execute had run by block 25,000,000
  for:
  - notes
- id: o1
  code: '0x02c7880df6e60626edc2337acbd673146149ee50'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: n1
  nonce: '0x02c7880df6e60626edc2337acbd673146149ee50'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - notes
- id: o2
  code: '0x572d5cfa3d0c1a717c520b325b497d9d27823aa8'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: n2
  nonce: '0x572d5cfa3d0c1a717c520b325b497d9d27823aa8'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - notes
- id: o3
  code: '0x630c88f7d74e32082f597234db34f8fa517db1b3'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: n3
  nonce: '0x630c88f7d74e32082f597234db34f8fa517db1b3'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - notes
- id: o4
  code: '0xb311f0d928f73e014edbecff546fbe7bd7be798f'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: n4
  nonce: '0xb311f0d928f73e014edbecff546fbe7bd7be798f'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - notes
- id: o5
  code: '0xe478c4c7c613b978c7578e9711ed4247d7d3ca22'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: n5
  nonce: '0xe478c4c7c613b978c7578e9711ed4247d7d3ca22'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - notes
- id: o6
  code: '0xf1847d66b092fc336e87320b0eb87db57b09c2e0'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: n6
  nonce: '0xf1847d66b092fc336e87320b0eb87db57b09c2e0'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - notes
- id: o7
  code: '0xf6e6034803d92b901abe31bb0ef4b2a10880ec4c'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
- id: n7
  nonce: '0xf6e6034803d92b901abe31bb0ef4b2a10880ec4c'
  is: 0
  says: owner 7 has sent no transaction
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show execute recovers 3 of 7 stored ECDSA owners, nonce is the only SSTORE, no ERC-1271 selector, owners have no code; holds 235,047 LINK; PQ-12 fits."
  claims: "a5525461de6b23fb45c983babdfd350a0325d79b370e3f2bf99cce3566e9a06c"
related: []
---

## What happens

This wallet makes any call once three of its seven owners sign with ECDSA; it holds 235,047.03 LINK and no ETH. No function changes the owners or the code, so forging three owner keys moves everything. An owner that upgrades its own account stays forgeable: the wallet never asks it.

## Evidence

- [Its code](https://etherscan.io/address/0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22#code), only execute writes state, and only the nonce: nothing adds, removes or replaces an owner, and nothing upgrades it.
- [Its LINK balance](https://etherscan.io/token/0x514910771af9ca656af840dff83e8264ecf986ca?a=0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22) is 235,047.03 and none of the seven owners has real code.

## Reviewer notes

### Mechanism

Unverified; same runtime code hash as the filed card contract-40f9f920-wallet-owner-keys (0xde6740cf...). execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256) requires exactly threshold signatures (slot 1), recovers each with precompile 0x01, requires ascending addresses marked in the owner mapping (slot 2), writes nonce+1 (the only SSTORE) and calls the signed destination with the signed value and data. The executor filter continues to the recovery. Owners differ from the parent; this address holds LINK, not ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: eleven selectors, ten getters; execute writes only the nonce.
- Ruled out: an ERC-1271 check of an owner: neither selector is in the code; the one STATICCALL is the recovery.
- Ruled out: owners who already moved: all seven accounts are empty with nonce 0 at the block (keys used only to sign), presumed live.
- Ruled out: the EIP-8151 effect: a migration notice, not this card; copies: 621 other addresses run this code, this card is this address alone.

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.

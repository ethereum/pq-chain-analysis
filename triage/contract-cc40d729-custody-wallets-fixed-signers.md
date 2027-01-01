---
id: contract-cc40d729-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its LINK if they move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; three owners can first move the LINK to a
  new wallet.
category: migration-notice
pattern: PQ-17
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
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the LINK to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003d7df24b208c9d5e078e0056e9e0ee9b84eae13fd03000dfeea34ab016f4242cfa39b270849abb2168d4d58e0012ab35630b2f7377d449d3b24c140b19485c77bd82bc47eefa862c9cfdda64088e3d8be6ad6c159fdeae5c846d350cef2036e7f0000000000000000000000000000000000000000000000000000000000000003026bb72a1ff8fdff2bef3931015dc0b4c535bf5d1af74eeebc2f8b521f19ff1804a5b94806890b91582e1b00a0f3457d2818b832d0862dc59ed9595a52ed38d029fae800e7d3dec363aea41c7e1e27072e70f5ae702a9df6b6250246d6edae6a0000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000018e24850fdeceee577da1e08c63b260cff69b96200000000000000000000000000000000000000000000152d02c7e14af680000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 26685348
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003d7df24b208c9d5e078e0056e9e0ee9b84eae13fd03000dfeea34ab016f4242cfa39b270849abb2168d4d58e0012ab35630b2f7377d449d3b24c140b19485c77bd82bc47eefa862c9cfdda64088e3d8be6ad6c159fdeae5c846d350cef2036e7f0000000000000000000000000000000000000000000000000000000000000003026bb72a1ff8fdff2bef3931015dc0b4c535bf5d1af74eeebc2f8b521f19ff1804a5b94806890b91582e1b00a0f3457d2818b832d0862dc59ed9595a52ed38d029fae800e7d3dec363aea41c7e1e27072e70f5ae702a9df6b6250246d6edae6a0000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000018e24850fdeceee577da1e08c63b260cff69b96200000000000000000000000000000000000000000000152d02c7e14af680000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 26685348
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: dispatch
  bytecode: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: loop
  bytecode: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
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
  - evidence-2
  - what
- id: callseg
  bytecode: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selgetowners
  selector: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - notes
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
  - what
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  is: '235047037460000000000000'
  says: the wallet holds 235,047.03 LINK
  for:
  - action
  - evidence-3
  - what
- id: nonce
  call: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  fn: nonce()(uint256)
  is: 2
  says: two signed executes have run
  for:
  - what
- id: nonce-early
  call: '0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22'
  fn: nonce()(uint256)
  is: 0
  at: 25000000
  says: no execute had run by block 25,000,000
  for:
  - what
- id: o1
  code: '0x02c7880df6e60626edc2337acbd673146149ee50'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: o2
  code: '0x572d5cfa3d0c1a717c520b325b497d9d27823aa8'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: o3
  code: '0x630c88f7d74e32082f597234db34f8fa517db1b3'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: o4
  code: '0xb311f0d928f73e014edbecff546fbe7bd7be798f'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: o5
  code: '0xe478c4c7c613b978c7578e9711ed4247d7d3ca22'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: o6
  code: '0xf1847d66b092fc336e87320b0eb87db57b09c2e0'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: o7
  code: '0xf6e6034803d92b901abe31bb0ef4b2a10880ec4c'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: The owners can name an executor or allow any sender. The executor can call the three signing wallets to vouch before execute in the same transaction. The code check concerns the destination, not the owners."
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show a 3-of-7 ecrecover loop, nonce as the only SSTORE, no ERC-1271 selectors, seven code-less owners and 235,047 LINK held, so five migrating owners lock it (PQ-17)."
  claims: "b72510bc34724c8cf83a13609f46ccff5b63b7fbc10a851df9c9d7b3c7f7a372"
related: [contract-cc40d729-wallet-owner-keys]
---

## What happens

This wallet moves its LINK only when three of seven fixed owners sign with ECDSA. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. If five of the seven do, the LINK is locked. It has run two signed calls.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22#code), none changes the owners; execute writes only the nonce and then calls the signed destination.
- [Its LINK balance](https://etherscan.io/token/0x514910771af9ca656af840dff83e8264ecf986ca?a=0xcc40d7299d0ec13aaa4e00cf8c7664a72a34ad22) is 235,047.03 and none of the seven owner accounts has real code.

## Reviewer notes

### Mechanism

execute requires exactly threshold signatures (slot 1), recovers each with precompile 0x01, requires ascending addresses marked in the owner mapping (slot 2), writes nonce+1 (the only SSTORE) and calls the signed destination with the signed value and data. An owner whose account has real code is still recovered by address today; under EIP-8151 the recovery returns nothing for it, and no ERC-1271 path exists. Same runtime code hash as contract-40f9f920 (0xde6740cf...); owners, token and balance are this address's own.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. Every one of the 3 payments this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: owner change or upgrade: eleven selectors, execute writes only the nonce; no delegatecall.
- Ruled out: ERC-1271 for owners: neither selector is in the code.
- Ruled out: owners already with real code: all seven accounts are empty at the block.
- Ruled out: forging owner keys with a quantum computer: the PQ-12 card of this address, not this one.
- Ruled out: a replay under EIP-8151: none cited for this address; the parent card replays a same-code wallet.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? It exchanges real sums with 0x18e24850, which has paid 220 accounts back that had paid ETH in (#6123). Is that enough to show customers' money?
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).

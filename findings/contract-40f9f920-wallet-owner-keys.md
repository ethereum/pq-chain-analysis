---
id: contract-40f9f920-wallet-owner-keys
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
  address: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  code: bytecode
  code_url: https://etherscan.io/address/0x40f9f920ece7cce223625c088a6c1281ef396cf2#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 36462814
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - justification
  - what
- id: fallback
  bytecode: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - what
- id: executor
  bytecode: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - what
- id: lencheck
  bytecode: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
  - evidence-3
  - what
- id: loop
  bytecode: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
- id: selisowner
  selector: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
- id: selthreshold
  selector: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
- id: no1271a
  selector: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: owners
  call: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  fn: getOwners()(address[])
  is:
  - '0x07f08a83e8be14a51e283e293aef7b30b3e9f679'
  - '0x166b4d6eb73d06ddeaef61f0fe3f4b1ac6c76a78'
  - '0x23c42048ac9a3e0bef1e75cfff6c3f341824353a'
  - '0xbe4ce2ca694f87c125aad17779ca70c93d1d75be'
  - '0xd9c19e0a49f2f7fabb0f5a36bb5ab34762dbcfac'
  - '0xed2be45f5819f873a8e6536ae365e0776c6a0adb'
  - '0xfad043f5dc616af8cc5235445c4fa596a39a0678'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  fn: nonce()(uint256)
  is: 16
  says: sixteen signed executes have run
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  is: '20205930730000000483328'
  says: the wallet holds 20,205.93 ETH
  for:
  - what
- id: exectx
  tx: '0xa5bca887d190eb57bb30e3a945255b44ae1f0cd12b5f3ba795706e60f22403df'
  to: '0x40f9f920ece7cce223625c088a6c1281ef396cf2'
  ok: true
  says: a signed execute on this wallet succeeded in November 2026
  for:
  - action
  - evidence-3
- id: o1
  code: '0x07f08a83e8be14a51e283e293aef7b30b3e9f679'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: n1
  nonce: '0x07f08a83e8be14a51e283e293aef7b30b3e9f679'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - notes
- id: o2
  code: '0x166b4d6eb73d06ddeaef61f0fe3f4b1ac6c76a78'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: n2
  nonce: '0x166b4d6eb73d06ddeaef61f0fe3f4b1ac6c76a78'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - notes
- id: o3
  code: '0x23c42048ac9a3e0bef1e75cfff6c3f341824353a'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: n3
  nonce: '0x23c42048ac9a3e0bef1e75cfff6c3f341824353a'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - notes
- id: o4
  code: '0xbe4ce2ca694f87c125aad17779ca70c93d1d75be'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: n4
  nonce: '0xbe4ce2ca694f87c125aad17779ca70c93d1d75be'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - notes
- id: o5
  code: '0xd9c19e0a49f2f7fabb0f5a36bb5ab34762dbcfac'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: n5
  nonce: '0xd9c19e0a49f2f7fabb0f5a36bb5ab34762dbcfac'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - notes
- id: o6
  code: '0xed2be45f5819f873a8e6536ae365e0776c6a0adb'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: n6
  nonce: '0xed2be45f5819f873a8e6536ae365e0776c6a0adb'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - notes
- id: o7
  code: '0xfad043f5dc616af8cc5235445c4fa596a39a0678'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
- id: n7
  nonce: '0xfad043f5dc616af8cc5235445c4fa596a39a0678'
  is: 0
  says: owner 7 has sent no transaction
  for:
  - notes
- id: from-sibling
  logs: "0x40f9f920ece7cce223625c088a6c1281ef396cf2"
  topic: "0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c"
  from: 25042510
  to: 25042510
  has: "0x354e1b45f31865132ca1c954c5b2ec9aa87c7fa8"
  says: "0x354e1b45, a sister custody wallet, paid 26,893.12 ETH into this wallet"
  for: [whose, notes]
- id: to-payout
  logs: "0x40f9f920ece7cce223625c088a6c1281ef396cf2"
  topic: "0x187ae0bfb8619f02a4db1cfef70a54e5722d00d8fcfe6811f1a1f044633ca0a7"
  from: 26183052
  to: 26183052
  has: "0x18e24850fdeceee577da1e08c63b260cff69b962"
  says: "the wallet sent 12,114 ETH to 0x18e24850, the custodian's payout account"
  for: [whose, notes]
- id: payout-busy
  nonce: "0x18e24850fdeceee577da1e08c63b260cff69b962"
  min: 11000
  says: "the payout account has sent more than ten thousand transactions"
  for: [whose, notes]
- id: customers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f5c8c4c88d4911a9d3d1bef83825e594ed87901/custody-wallets/README.md"
  says: "1,239 accounts paid ETH to the payout account and it paid 569; 220 of those had paid in first"
  for: [whose, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-40f9f920, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 're-rated: Quantum exposure (PQ-12): unverified wallet holding 20,205.93 ETH pays out on 3 of 7 fixed owners''
    ECDSA signatures; no caller path skips a recovery; owners and code cannot change, so the fix is the owners moving
    the funds to a new wallet. Re-rated HIGH to MEDIUM (a fix by a new deployment users move to). The card is this
    address''s own (622 copies). Refuter agreed with no objection.'
related: []
---

## What happens

This wallet makes any payment or call once three of its seven owners sign with ECDSA; it holds 20,205.93 ETH. No function changes the owners or the code, so forging three owner keys takes everything. An owner that upgrades its own account stays forgeable: the wallet never asks it.

## Evidence

- [Its code](https://etherscan.io/address/0x40f9f920ece7cce223625c088a6c1281ef396cf2#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0x40f9f920ece7cce223625c088a6c1281ef396cf2#code), only execute writes state, and only the nonce: nothing adds, removes or replaces an owner, and nothing upgrades it.
- [A payout](https://etherscan.io/tx/0xa5bca887d190eb57bb30e3a945255b44ae1f0cd12b5f3ba795706e60f22403df) in November 2026 carried three owner signatures; none of the seven owners has real code.

## Reviewer notes

### Mechanism

Unverified, read from the disassembly (offsets are program counters). execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256) requires exactly threshold signatures (slot 1, 3 at the block). Its one CALLER comparison (pc 0x461) requires the executor argument to be the caller or zero and reverts 0x3221267a otherwise; both branches meet at the JUMPDEST 0x4c5 (byte 0x5b), and the passing jump lands at 0x507 (0x5b), which builds the EIP-712 hash and enters the signature loop: no branch skips a recovery. Each signature goes to precompile 0x01 with all remaining gas; the recovered address must exceed the previous one and be marked in isOwner (mapping at slot 2), else revert. execute then writes nonce + 1 (slot 0, the only SSTORE) and calls the signed destination with the signed value, data and gas. No DELEGATECALL, CREATE or SELFDESTRUCT, so neither the owners (getOwners: seven, all code-less with nonce 0) nor the threshold can change. Whoever holds three owner keys, or forges them from public keys exposed by on-chain signatures, moves all 20,205.93 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: eleven selectors, ten are getters; execute writes only the nonce; the disassembly has no DELEGATECALL, CREATE or SELFDESTRUCT opcode.
- Ruled out: a check of an owner's account (ERC-1271 or code size): neither selector is in the code; the one STATICCALL is the recovery, so an owner who upgrades its account in place stays forgeable.
- Ruled out: a direct path without signatures: the only caller comparison is the executor filter, which continues to the recovery; the fallback only logs deposits.
- Ruled out: owners who already moved: all seven accounts are empty with nonce 0 at the block (keys used only to sign), presumed live.
- Ruled out: the EIP-8151 effect: the migration notice on this address (custody-wallets-fixed-signers) carries it; this card is the quantum exposure alone.
- Ruled out: copies: 621 more addresses run this code; this card is this address alone (sixteen executes, 20,205.93 ETH).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
- 2026-12-29: whose set to users by deposit and payout checks (#6493): a custodian's customers' money. CRITICAL stands.

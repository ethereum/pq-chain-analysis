---
id: contract-2dd6ffbe-7702-own-key-only
format: 2
title: Smart account locks if it moves to real code with logic that trusts only its key
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2dd6ffbe3264c69d691f5b6a7e6863a836cfa424'
  code: decompiled
  code_url: code/0x4a8dfa60dd54f140bae02fbb49a025b82d6c5d8b92f7c03709c11fe2e3ca1a83.sol
  copies: 7
  family: '0x2683f4eb6579e6049a3af0936918ec2260a8052818e9a0c240a877ecd8f754c3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x2dd6ffbe3264c69d691f5b6a7e6863a836cfa424'
  is: delegation
  target: '0xabc7702001069fd36a9823afa34b8cf8b943c3f0'
  says: the account's code is an EIP-7702 delegation to 0xabc77020
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: ep
  bytecode: '0xabc7702001069fd36a9823afa34b8cf8b943c3f0'
  has: 7f0000000000000000000000000000000071727de22e5e9d8baf0edac6f37da032
  says: the logic holds the ERC-4337 EntryPoint v0.7 address as a constant
  for:
  - evidence-2
  - what
- id: own
  bytecode: '0xabc7702001069fd36a9823afa34b8cf8b943c3f0'
  has: 6001600160a01b0316306001600160a01b031614
  says: validateUserOp compares the recovered address with the account's own address (ADDRESS)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xabc7702001069fd36a9823afa34b8cf8b943c3f0'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the user operation hash is signed as an Ethereum signed message
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0xabc7702001069fd36a9823afa34b8cf8b943c3f0'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a staticcall to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: guard1
  bytecode: '0xabc7702001069fd36a9823afa34b8cf8b943c3f0'
  has: 1614806101eb5750333014
  says: a call runs only when the caller is the EntryPoint or the account itself
  for:
  - action
  - evidence-2
  - what
- id: guard2
  bytecode: '0xabc7702001069fd36a9823afa34b8cf8b943c3f0'
  has: 1614806105db5750333014
  says: the second call path has the same EntryPoint-or-self guard
  for:
  - evidence-2
  - what
- id: wd
  bytecode: '0xabc7702001069fd36a9823afa34b8cf8b943c3f0'
  has: '33301461052157'
  says: withdrawDepositTo continues only when the caller is the account itself
  for:
  - evidence-2
- id: no1271
  selector: '0xabc7702001069fd36a9823afa34b8cf8b943c3f0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - notes
- id: tx
  tx: '0x4736276242bb3896db0e5ffa3f12ab2c2d6c5f3b36f20fc8d8b567c68ec4d5cb'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a handleOps transaction to the EntryPoint succeeded
  for:
  - evidence-3
  - whose
- id: uoe
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - null
  - '0x0000000000000000000000002dd6ffbe3264c69d691f5b6a7e6863a836cfa424'
  from: 25830368
  to: 25830368
  min: 1
  says: the EntryPoint logged a user operation of this account in block 25,830,368
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2dd6ffbe3264c69d691f5b6a7e6863a836cfa424'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: dep
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2dd6ffbe3264c69d691f5b6a7e6863a836cfa424'
  is: '0'
  says: the account has no deposit at the EntryPoint
  for:
  - evidence-3
- id: epnonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x2dd6ffbe3264c69d691f5b6a7e6863a836cfa424'
  - '0'
  is: '24'
  says: the EntryPoint has run 24 user operations of this account under key 0
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2dd6ffbe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-20: an EIP-7702 delegated ERC-4337 account whose logic accepts only its
    own key; it locks only if the account takes that logic as real code. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp accepts only an ecrecover result equal to ADDRESS (own, prefix, rec); all three execute paths are guarded to the EntryPoint or self, withdrawDepositTo to self; no 1271; delegation confirmed"
  claims: "ae023179a0b63b90625bd091646a3ab87392f5432c06d991f5c048cf5e2cde19"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: validateUserOp recovers to ADDRESS only, calls EntryPoint-or-self, deposit exit self-only, 24 uops ran, ETH and deposit 0; no duplicate."
  claims: "e56e925e51440ac5ec6e3c2df327317d326cd93b8c08b1d5963fdd371068e844"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (14 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "41094c918b5dacf07143b7da99c1a8c9ec61e401032d1b20c3b12b2197732596"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 7, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "1aa6291a1984ff4415b1aac2074713ee221db1b3acd00e2df3d52c7410e220b7"
related: []
---

## What happens

This account runs unverified ERC-4337 logic through an EIP-7702 delegation, which keeps working. It accepts a user operation only when the signature recovers its own address, and runs calls only for the EntryPoint or itself. As real code it could neither sign nor send, so what it holds locks.

## Evidence

- The [account logic](https://etherscan.io/address/0xabc7702001069fd36a9823afa34b8cf8b943c3f0#code) accepts a user operation only when its signature recovers the account's own address.
- In the [same logic](https://etherscan.io/address/0xabc7702001069fd36a9823afa34b8cf8b943c3f0#code), calls run only from the EntryPoint or the account, and its EntryPoint deposit leaves only on the account's own call.
- The [account](https://etherscan.io/address/0x2dd6ffbe3264c69d691f5b6a7e6863a836cfa424) ran a [user operation](https://etherscan.io/tx/0x4736276242bb3896db0e5ffa3f12ab2c2d6c5f3b36f20fc8d8b567c68ec4d5cb) through it; it holds no ETH and no EntryPoint deposit.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to 0xabc7702001069fd36a9823afa34b8cf8b943c3f0, unverified, 4,007 bytes, with the EntryPoint v0.7 address as a constant. validateUserOp (0x19822f7c) first requires the caller to be the EntryPoint ('account: not from EntryPoint'), hashes the userOpHash with the Ethereum signed-message prefix, recovers the signature with OpenZeppelin-style ECDSA (staticcall to precompile 1 with all remaining gas) and returns 0 only when the recovered address equals ADDRESS, else 1. execute and the batch functions require CALLER to be the EntryPoint or the account itself; withdrawDepositTo requires CALLER == ADDRESS. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, no user operation would validate, and EIP-3607 would stop it sending, so nothing could call execute or withdraw the deposit. At the block it holds no ETH, no EntryPoint deposit and no priced token; the EntryPoint's nonce for it is 24.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 accounts delegate to this code.
- Ruled out: another key, owner or module: the only comparison after the recovery is with ADDRESS (the 20-byte sequence of the own check); the decompiled reading shows no stored signer.
- Ruled out: ERC-1271: the selector 0x1626ba7e is not in the code, so there is no signature answer for other contracts to lose or keep.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating; no replay of this account is in the dossier, and a user operation's own verification gas limit was not measured.
- Ruled out: copies: the dossier says 7 more addresses run this code; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 8 -> 7, every account on the delegate at block 26,438,999 (#3670).

---
id: batchcallandsponsor-a170719f-7702-own-key-only
format: 2
title: Account's own-key-only batch logic stops working if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0xa170719fc08c92564a256ec86dcf63088bc2c759'
  name: BatchCallAndSponsor
  project: null
  label: null
  code: verified
  code_url: https://sourcify.dev/#/lookup/0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701
  proxy_of: null
  copies: 3
  family: '0x7c6965d737eb2b18f1cf4acc7f6c34474ec7b6995693c210bd37ea5ab7b02aa7'
  upgradeable: null
  admin: null
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code hash equals the confirmed twin's; signed batch needs recovery == address(this), unsigned a self-call; stand-in run passes for its own key only; delegation and holdings re-read: PQ-20."
  claims: "5da1f07d852e82dc1c32f1d4b680afa8767cf20ca1399f918df7b008aeebde18"
related:
- contract-6972738d-7702-own-key-only
checks:
- id: sel-signed
  selector: '0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the logic has the signed batch entry execute(calls, signature)
  for:
  - what
- id: sel-self
  selector: '0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701'
  fn: execute((address,uint256,bytes)[])
  says: the logic has the unsigned batch entry execute(calls)
  for:
  - evidence-2
- id: own
  bytecode: '0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701'
  has: 5b306001600160a01b039091160361018c57
  says: ADDRESS is subtracted from a value masked to 20 bytes and the code jumps to 0x018c when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-revert
  bytecode: '0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701'
  has: 5b60405162461bcd60e51b
  says: the code at 0x018c (and at 0x029e) starts a revert with an error string
  for:
  - evidence-1
- id: msg
  bytecode: '0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701'
  has: 70496e76616c6964207369676e6174757265
  says: the code pushes the text 'Invalid signature'
  for:
  - evidence-1
- id: self
  bytecode: '0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701'
  has: 5b9030330361029e57
  says: CALLER is subtracted from ADDRESS and the code jumps to 0x029e when they differ
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - what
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
- id: name
  source: '0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701'
  file: src/BatchCallAndSponsor.sol
  line: 23
  has: contract BatchCallAndSponsor {
  says: the delegate's verified source names the contract BatchCallAndSponsor
  for:
  - name
- id: deleg
  code: '0xa170719fc08c92564a256ec86dcf63088bc2c759'
  is: delegation
  target: '0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701'
  says: the account's code is an EIP-7702 delegation to the verified BatchCallAndSponsor logic
  for:
  - what
  - justification
  - action
  - evidence-3
  - whose
- id: nonce
  nonce: '0xa170719fc08c92564a256ec86dcf63088bc2c759'
  is: 1
  says: the account's transaction nonce is 1
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa170719fc08c92564a256ec86dcf63088bc2c759'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-3
- id: tok-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa170719fc08c92564a256ec86dcf63088bc2c759'
  is: 2000000
  says: the account holds 2 USDT
  for:
  - evidence-3
  - notes
- id: dcode
  code: '0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701'
  is: contract
  bytes: 1954
  says: the delegate holds 1,954 bytes of runtime code
  for: [notes]
- id: hash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args: ['0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701']
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0x307d16d029fc6fce1f81ea600c0ae3805d46503b7965df43dbb9c017797ebd09'
  says: keccak256 of the delegate's runtime code, read by EXTCODEHASH in a probe the call places at an unused address
  for: [notes, what]
- id: twinhash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args: ['0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1']
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0x307d16d029fc6fce1f81ea600c0ae3805d46503b7965df43dbb9c017797ebd09'
  says: the same probe gives the same hash for the related card's delegate, so both run the same code
  for: [notes, what]
- id: own-key-passes
  call: '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706'
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041105a211f659fdd24e05c12c83126f0748e04eb549173f78bad86e26763bd54535200db91b39a873dc0800b598994781c13581af31b3720f7c776700a056b22371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef0100e1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701'
  is: '0x'
  says: on a stand-in account with this delegation, the signed batch runs on the stand-in's own signature
  for: [what, notes]
- id: other-key-fails
  call: '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706'
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041026392ed8c8436f3a700b1f03983eb3476f08b0ce5ccb7c42ad14487af88de8d37bd087b5ce9d116fe597983b11293df093ca2010ca10b0c2c9f54c324d4d90b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef0100e1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701'
  reverts_with: 'Invalid signature'
  says: the same call signed by another key is refused
  for: [what, notes]
---

## What happens

This account delegates to batch logic that runs a sponsored batch only when the signature recovers the account itself, or when the account calls itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; what it holds locks.

## Evidence

- The [verified logic](https://sourcify.dev/#/lookup/0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701) compares the recovered signer with the address the code runs at, and reverts with 'Invalid signature' otherwise.
- Its [unsigned batch](https://sourcify.dev/#/lookup/0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701) runs only when the account calls itself.
- The [account](https://etherscan.io/address/0xa170719fc08c92564a256ec86dcf63088bc2c759) delegates to this logic, has nonce 1 and holds no ETH and 2 USDT.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to BatchCallAndSponsor. execute(calls, signature) recovers the signer with ECDSA and requires it to equal address(this), reverting 'Invalid signature' otherwise; execute(calls) requires msg.sender == address(this). The logic has no ERC-1271 path and keeps no stored key or owner. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither path can run.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0xe1cd82b4cc8ff8ca948b5d80a0b92915e3e5e701; the delegate's runtime code is 1,954 bytes and its hash (checks hash, twinhash) equals that of the related card's delegate 0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1. The account holds no ETH and 2 USDT and has nonce 1.
- The code reading is the carded twin's (contract-6972738d-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (contract-6972738d-7702-own-key-only).
- 2026-12-26: confirmed by a reader who is not the finder: every check re-run at the block, and the signed batch run on a stand-in account.

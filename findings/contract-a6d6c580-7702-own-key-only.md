---
id: contract-a6d6c580-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this batch-call logic as real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xa6d6c580e028dadb251d330bcc80dc36c9c4ac40"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa6d6c580e028dadb251d330bcc80dc36c9c4ac40#code
  proxy_of: 
  copies: 10
  family: '0x65c0bc6eb604f929f120727198f7057d26ad20eb71e597b2a61f5b563aec7d0b'
  upgradeable: 
  admin: 
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code."
evidence_level: bytecode
checks:
- id: "deleg"
  code: "0xa6d6c580e028dadb251d330bcc80dc36c9c4ac40"
  is: "delegation"
  target: "0x49adda88074e9a56078879d051d59c770b617495"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x49adda88074e9a56078879d051d59c770b617495"
  is: "contract"
  bytes: 3445
  says: "the delegate is a 3445-byte contract"
  for:
  - what
- id: "own"
  bytecode: "0x49adda88074e9a56078879d051d59c770b617495"
  has: "565b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146102b257"
  says: "the batch goes on only when the recovered address equals the account's own address"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0x49adda88074e9a56078879d051d59c770b617495"
  has: "60015afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-exec"
  selector: "0x49adda88074e9a56078879d051d59c770b617495"
  fn: "execute((address,uint256,bytes)[],bytes)"
  says: "the delegate has a signed batch entry point"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xa6d6c580e028dadb251d330bcc80dc36c9c4ac40"
  is: "10000000000005"
  says: "the account holds 0.00001 ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xa6d6c580e028dadb251d330bcc80dc36c9c4ac40"
  is: 17
  says: "the account's nonce is 17: its own key has signed for it"
  for:
  - whose
  - evidence-2
- id: "eip"
  ref: "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"
  says: "ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers"
  for:
  - action
  - justification
  - what
- id: "eip3607"
  ref: "https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md"
  says: "an account with real code cannot send transactions"
  for:
  - what
- id: own-key-passes
  call: '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706'
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041105a211f659fdd24e05c12c83126f0748e04eb549173f78bad86e26763bd54535200db91b39a873dc0800b598994781c13581af31b3720f7c776700a056b22371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef010049adda88074e9a56078879d051d59c770b617495'
  is: '0x'
  says: on a stand-in account with this delegation, the signed batch runs on the stand-in's own signature
  for: [what, notes]
- id: other-key-fails
  call: '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706'
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041026392ed8c8436f3a700b1f03983eb3476f08b0ce5ccb7c42ad14487af88de8d37bd087b5ce9d116fe597983b11293df093ca2010ca10b0c2c9f54c324d4d90b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef010049adda88074e9a56078879d051d59c770b617495'
  reverts_with: '0x8baa579f'
  says: the same call signed by another key is refused
  for: [what, notes]
- id: own-key-passes-2
  call: '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706'
  data: '0xe68a9800000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041105a211f659fdd24e05c12c83126f0748e04eb549173f78bad86e26763bd54535200db91b39a873dc0800b598994781c13581af31b3720f7c776700a056b22371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef010049adda88074e9a56078879d051d59c770b617495'
  is: '0x'
  says: on a stand-in account with this delegation, the second signed entry point runs on the stand-in's own signature
  for: [what, notes]
- id: other-key-fails-2
  call: '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706'
  data: '0xe68a9800000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041026392ed8c8436f3a700b1f03983eb3476f08b0ce5ccb7c42ad14487af88de8d37bd087b5ce9d116fe597983b11293df093ca2010ca10b0c2c9f54c324d4d90b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef010049adda88074e9a56078879d051d59c770b617495'
  reverts_with: '0x8baa579f'
  says: the same call signed by another key is refused
  for: [what, notes]
sources:
- who: "skylenet:T-01a28ea5-ff0c-74e0-843d-6f6cf644e3f1, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only two selectors, both signed: each runs on a recovery equal to ADDRESS and refuses another key (0x8baa579f); no caller path or stored key: PQ-20."
  claims: "029de3593a36121e980c11b65c0f6784d31214143f6fe79264719ee04f13311e"
related: []
---

## What happens

This account delegates through EIP-7702 to batch-call logic that runs a batch only when the signature recovers the account itself. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0x49adda88074e9a56078879d051d59c770b617495#code) recovers the signer through the 0x01 precompile and goes on only when it equals the account's own address.
- This [account](https://etherscan.io/address/0xa6d6c580e028dadb251d330bcc80dc36c9c4ac40) delegates to that code, has nonce 17 and holds 0.00001 ETH.

## Reviewer notes

### Mechanism

The delegate (3,445 bytes, no verified source) has two value-moving entry points: execute((address,uint256,bytes)[],bytes) and a second selector (0xe68a9800). Both hash the batch, recover the signer through the 0x01 precompile and go on only when it equals ADDRESS; the only CALL is after that check. A helper call with value zero sits beside them. No stored key and no ERC-1271 call stand beside the recovery. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the batch cannot run for this account.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (10) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
- 2026-12-26: confirmed by a reader who is not the finder: every check re-run at the block, and both signed entry points run on a stand-in account.

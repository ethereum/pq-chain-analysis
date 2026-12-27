---
id: contract-fc0b62e6-7702-own-key-only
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
  address: "0xfc0b62e64c404d3725054a9cddc63da63082c7f3"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfc0b62e64c404d3725054a9cddc63da63082c7f3#code
  proxy_of: 
  copies: 13
  family: '0x9631d8add6328564b7886606ad0ba04af3db3d593b8f51f1913864c121fbcd0b'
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
  code: "0xfc0b62e64c404d3725054a9cddc63da63082c7f3"
  is: "delegation"
  target: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  is: "contract"
  bytes: 4267
  says: "the delegate is a 4267-byte contract"
  for:
  - what
- id: "own"
  bytecode: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  has: "565b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461024857"
  says: "the signed batch goes on only when the recovered address equals the account's own address"
  for:
  - what
  - evidence-1
- id: "self"
  bytecode: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  has: "5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461011257"
  says: "the unsigned batch goes on only when the caller is the account itself"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  has: "6001888888886040515f81526020016040526040516106c39493929190611032565b6020604051602081039080840390855afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-batch"
  selector: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  fn: "execute((address,uint256,bytes)[])"
  says: "the delegate has an unsigned batch entry point"
  for:
  - what
  - notes
- id: "sel-signed"
  selector: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  fn: "execute((address,uint256,bytes)[],bytes)"
  says: "the delegate has a signed batch entry point"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xfc0b62e64c404d3725054a9cddc63da63082c7f3"
  is: "9428657314007"
  says: "the account holds 0.000009429 ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xfc0b62e64c404d3725054a9cddc63da63082c7f3"
  is: 44
  says: "the account's nonce is 44: its own key has signed for it"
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
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d8468f67f401882cd17489fd81c995ed40678a12c7c347a6ab99f53ffb054b430d00212de98c6f7f4b072aa6d73357d1333f2eee5cda2160230bedd58b5264571b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef0100be15f159dc73592b329801ebaa6ff7df38edf1c4'
  is: '0x'
  says: on a stand-in account with this delegation, the signed batch runs on the stand-in's own signature
  for: [what, notes]
- id: other-key-fails
  call: '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706'
  data: '0x6171d1c900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004193e819848dab4b87f6a41821b44847d8b1d8bd1373598db44f6c5d179ef0ce201c14e8e9776a028020a382ee2313003e58ee9fe75e00402d7704cc1d76b683ef1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef0100be15f159dc73592b329801ebaa6ff7df38edf1c4'
  reverts_with: 'Invalid signature'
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
  note: "tools/verify_card.py, another model, from --prepare: Signed batch needs recovery == ADDRESS, unsigned needs CALLER == ADDRESS; own-key run passes, another key fails; nonce() is a view; no other selector: PQ-20."
  claims: "89c3abbac44d21b552f47817d560decbe3cd874b4cabe6158120f694ffe74553"
related: []
---

## What happens

This account delegates through EIP-7702 to batch-call logic that runs a batch only when the account calls itself or when the signature recovers the account. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0xbe15f159dc73592b329801ebaa6ff7df38edf1c4#code) runs a signed batch only when the signer is the account itself, and an unsigned one only when the account calls itself.
- This [account](https://etherscan.io/address/0xfc0b62e64c404d3725054a9cddc63da63082c7f3) delegates to that code, has nonce 44 and holds 0.000009429 ETH.

## Reviewer notes

### Mechanism

The delegate (4,267 bytes, no verified source) has two batch entry points. execute((address,uint256,bytes)[]) compares the caller with ADDRESS and reverts otherwise. execute((address,uint256,bytes)[],bytes) recovers the batch's signer through the 0x01 precompile and goes on only when it equals ADDRESS. nonce() is a view. No stored key and no ERC-1271 call stand beside these comparisons. Read from a disassembly: the only CALL is inside the batch after the guards, the only STATICCALL is the recovery, and there is no DELEGATECALL, CREATE or SELFDESTRUCT. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither entry point can run for this account.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (13) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
- 2026-12-26: confirmed by a reader who is not the finder: every check re-run at the block, and the signed batch run on a stand-in account.

---
id: contract-3ba17675-rotate-signer-before-migrating
format: 2
title: Message validators must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a validator moves to real code; the owner can replace that validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ba17675f0d319c89d70722f6eb07790df0b254b'
  code: bytecode
  code_url: https://etherscan.io/address/0x3ba17675f0d319c89d70722f6eb07790df0b254b#code
  proxy_of: '0xf1ad3c0e65ac66ac2a73db35b4f9e8e99df6e46a'
  copies: 2
  family: 405f8e8982d8adfe14b59ae62e4c1e7b
  upgradeable: 'no'
  admin: '0xef8181201ce6c83120035ffbcc11945e67ba00ae'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Replace any validator with setValidatorsAndThreshold before that validator's account moves to real code.
evidence_level: executed
checks:
- id: recover
  bytecode: '0xf1ad3c0e65ac66ac2a73db35b4f9e8e99df6e46a'
  has: 4051602081039080840390855afa15801561
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: threshold-str
  bytecode: '0xf1ad3c0e65ac66ac2a73db35b4f9e8e99df6e46a'
  has: 217468726573686f6c64
  says: the code carries the '!threshold' revert of the validator match
  for:
  - what
- id: no1271
  bytecode: '0xf1ad3c0e65ac66ac2a73db35b4f9e8e99df6e46a'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 selector
  for:
  - notes
- id: threshold
  call: '0x3ba17675f0d319c89d70722f6eb07790df0b254b'
  fn: threshold()(uint8)
  is: '4'
  says: four validator signatures are needed at the block
  for:
  - what
- id: val5
  call: '0x3ba17675f0d319c89d70722f6eb07790df0b254b'
  fn: validators(uint256)(address)
  args:
  - '5'
  is: '0xA10F3648366fE14b2e6253A0aeBB9103512Fa808'
  says: a sixth validator is stored
  for:
  - what
- id: val6
  call: '0x3ba17675f0d319c89d70722f6eb07790df0b254b'
  fn: validators(uint256)(address)
  args:
  - '6'
  reverts: true
  says: 'there is no seventh validator: the set has six'
  for:
  - what
- id: recipient-ism
  call: '0x950f1880d15724349c6d783e7bcdbf6164840558'
  fn: interchainSecurityModule()(address)
  is: '0x3ba17675f0D319C89D70722f6eb07790DF0B254B'
  says: the token route that receives these messages names this address as its verifier
  for:
  - what
- id: tx
  tx: '0x6c6294e4244bf23608eaba41fc8be3525efa1e645073705c5874400972f134a0'
  to: '0xc005dc82818d67AF737725bD4bf75435d065D239'
  ok: true
  says: a real delivery to the Mailbox for that route succeeded
  for:
  - evidence-1
  - what
- id: r-today
  replay: '0x6c6294e4244bf23608eaba41fc8be3525efa1e645073705c5874400972f134a0'
  run: today
  ok: true
  says: the replay under today's rules succeeds
  for:
  - evidence-1
- id: r-8151
  replay: '0x6c6294e4244bf23608eaba41fc8be3525efa1e645073705c5874400972f134a0'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the delivery still succeeds
  for:
  - evidence-1
- id: r-code
  replay: '0x6c6294e4244bf23608eaba41fc8be3525efa1e645073705c5874400972f134a0'
  run: eip8151_signer_code
  ok: false
  says: with real code at validator 0x1afd3d07 the delivery reverts
  for:
  - evidence-1
  - justification
  - what
- id: r-deleg
  replay: '0x6c6294e4244bf23608eaba41fc8be3525efa1e645073705c5874400972f134a0'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that validator the delivery succeeds
  for:
  - evidence-1
  - justification
  - what
- id: setter-sel
  selector: '0xf1ad3c0e65ac66ac2a73db35b4f9e8e99df6e46a'
  fn: setValidatorsAndThreshold(address[],uint8)
  says: the code has the function that replaces the validator set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-pass
  call: '0x3ba17675f0d319c89d70722f6eb07790df0b254b'
  data: '0xd1b7d63e0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xef8181201ce6c83120035ffbcc11945e67ba00ae'
  is: 0x
  says: the owner can install a new validator set at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-owner
  call: '0x3ba17675f0d319c89d70722f6eb07790df0b254b'
  data: '0xd1b7d63e0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - action
  - evidence-2
- id: owner
  call: '0x3ba17675f0d319c89d70722f6eb07790df0b254b'
  fn: owner()(address)
  is: '0xEF8181201Ce6C83120035Ffbcc11945E67Ba00ae'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0xef8181201ce6c83120035ffbcc11945e67ba00ae'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-live
  nonce: '0xef8181201ce6c83120035ffbcc11945e67ba00ae'
  min: 132
  says: the owner has sent 132 transactions
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-3ba17675, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; message verifier clone needs 4 of 6 stored ECDSA validators, and
    the live owner can replace them (setValidatorsAndThreshold). Replay: fails with real code at a validator, passes
    with a 7702 delegation. Bytecode-judged. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode 4-of-6 ECDSA validators, no 1271; owner-only setValidatorsAndThreshold, owner code-less and live; real delivery reverts with code at a validator (dossier)"
  claims: "7e1eb38786e4fc9dede77c2fa0886c8a7231c9b829f83f50ba5494cf920bd5a8"
related: []
---

## What happens

This contract approves cross-chain messages for a token route when 4 of its 6 stored validators sign them with ECDSA. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace validators.

## Evidence

- [A real delivery](https://etherscan.io/tx/0x6c6294e4244bf23608eaba41fc8be3525efa1e645073705c5874400972f134a0) passes under EIP-8151 and reverts when one of its validators is given real code.
- [The code](https://etherscan.io/address/0xf1ad3c0e65ac66ac2a73db35b4f9e8e99df6e46a#code) has an owner-only setValidatorsAndThreshold; the owner is an account without code.

## Reviewer notes

### Mechanism

This address is a 45-byte clone that delegates every call to 0xf1ad3c0e…, unverified code whose selectors and strings match a multisig message verifier (verify(bytes,bytes), validatorsAndThreshold(bytes), setValidatorsAndThreshold(address[],uint8), moduleType 5). verify recovers each signature with one STATICCALL to the precompile that forwards all gas, and reverts with '!threshold' unless the recovered addresses match the stored validators in order. At the block it stores 6 validators and a threshold of 4. The recipient 0x950f1880… names this address as its security module, so the Mailbox 0xc005dc82… calls verify on every process() for that recipient (22 transactions in 90 days). setValidatorsAndThreshold is Ownable: a call from the owner 0xef818120… (an account without code, 132 transactions) succeeds at the block and one from another address reverts. A pending owner 0x4d78a218… (a Safe 1.5.0 proxy) has not accepted yet. Replay of delivery 0x6c6294e4… : passes today and under EIP-8151, reverts with code at validator 0x1afd3d07…, passes with that validator delegated. With 6 validators and a threshold of 4, one validator migrating leaves the set able to sign; three would stop deliveries until the owner replaces them.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for validators with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a gas amount fixed in the code: the only STATICCALL is preceded by GAS, so the recovery receives all remaining gas, and the delivery passes under EIP-8151 with its own gas limit.
- Ruled out: a signature checked later (PQ-15): the validators' signatures are checked in the same process() call that delivers the message; no earlier on-chain step relies on them here.
- Ruled out: an unused implementation: this address is the clone in use; the recipient 0x950f1880… points at it and the delivery 0x6c6294e4… was processed through it. The family's second address is not named in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

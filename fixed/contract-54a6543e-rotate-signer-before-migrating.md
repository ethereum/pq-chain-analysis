---
id: contract-54a6543e-rotate-signer-before-migrating
format: 2
title: A Safe's CoW order signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the Safe can first set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54a6543e748221aac10b43a5eb2964ad018ccc23'
  code: bytecode
  code_url: https://etherscan.io/address/0x54a6543e748221aac10b43a5eb2964ad018ccc23#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 572
impact: liveness
action: Have the Safe call configure on its rules contract with a new signer before the current signer's account
  takes real code.
evidence_level: executed
checks:
- id: handler
  storage: '0x7bb6f683d6defd7d82c6f4198fed7073160ca848'
  slot: '0x6c9a6c4a39284e37ed1cf53d337577d14212a4870fb976a4366c693b939918d5'
  is: '0x00000000000000000000000054a6543e748221aac10b43a5eb2964ad018ccc23'
  says: the Safe's fallback handler slot names this address
  for:
  - what
- id: sel1271
  selector: '0x54a6543e748221aac10b43a5eb2964ad018ccc23'
  fn: isValidSignature(bytes32,bytes)
  says: this contract answers the ERC-1271 signature check itself
  for:
  - what
- id: admin
  call: '0x54a6543e748221aac10b43a5eb2964ad018ccc23'
  fn: whitelistAdmin()(address)
  is: '0xbebFb562d028b8A6892eB6d7d20770B61b674674'
  says: the rules contract this code reads is 0xbebfb562
  for:
  - what
- id: signer-read
  bytecode: '0x54a6543e748221aac10b43a5eb2964ad018ccc23'
  has: 7f000000000000000000000000bebfb562d028b8a6892eb6d7d20770b61b67467490505f816001600160a01b031663238ac933
  says: the order check calls signer() on the fixed rules contract
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x54a6543e748221aac10b43a5eb2964ad018ccc23'
  has: 60019060a0016020604051602081039080840390855afa158015610e12573d5f803e3d5ffd
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: unknown
  bytecode: '0x54a6543e748221aac10b43a5eb2964ad018ccc23'
  has: 5b9050836001600160a01b0316816001600160a01b0316146106f057604051635e4b9f7560e01b815260040160405180910390fd
  says: the recovered address is compared with the signer, and a mismatch reverts with UnknownSigner()
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xbebfb562d028b8a6892eb6d7d20770b61b674674'
  fn: signer()(address)
  is: '0x0568F61135f86E554D160FDbC466bf7cc5fE2c70'
  says: the stored signer is 0x0568f611
  for:
  - what
- id: halted
  call: '0xbebfb562d028b8a6892eb6d7d20770b61b674674'
  fn: tradingHalted()(bool)
  is: false
  says: trading is not halted at the block
  for:
  - what
- id: delegated
  code: '0x0568f61135f86e554d160fdbc466bf7cc5fe2c70'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: replay
  replay: '0xeef0be2f9c1c647558ff8263b68e917db3a4d85f3e8c433c7ef8967e444f99b2'
  run: eip8151_signer_code
  ok: false
  says: the settlement reverts under EIP-8151 when the signer has real code
  for:
  - evidence-2
  - what
- id: replay-ok
  replay: '0xeef0be2f9c1c647558ff8263b68e917db3a4d85f3e8c433c7ef8967e444f99b2'
  run: eip8151
  ok: true
  says: the same settlement succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-2
- id: replay-delegated
  replay: '0xeef0be2f9c1c647558ff8263b68e917db3a4d85f3e8c433c7ef8967e444f99b2'
  run: eip8151_signer_delegated
  ok: true
  says: the settlement succeeds when the signer holds an EIP-7702 delegation
  for:
  - what
- id: trade
  tx: '0xeef0be2f9c1c647558ff8263b68e917db3a4d85f3e8c433c7ef8967e444f99b2'
  to: '0xbee162fa5ae892be74f3f3e01c23da89adbccccc'
  ok: true
  says: the real settlement succeeded
  for:
  - notes
- id: w-sel
  selector: '0xbebfb562d028b8a6892eb6d7d20770b61b674674'
  fn: configure(address,uint32)
  says: the rules contract has configure(address,uint32)
  for:
  - action
  - evidence-3
- id: w-guard
  bytecode: '0xbebfb562d028b8a6892eb6d7d20770b61b674674'
  has: 5b336001600160a01b037f0000000000000000000000007bb6f683d6defd7d82c6f4198fed7073160ca8481614610858576040516384844fad60e01b815260040160405180910390fd
  says: configure reverts unless the caller is the Safe 0x7bb6f683
  for:
  - action
  - evidence-3
  - justification
- id: w-store
  bytecode: '0xbebfb562d028b8a6892eb6d7d20770b61b674674'
  has: 5b5f80546001600160a01b0384166001600160c01b03199091168117600160a01b63ffffffff851690810291909117909255
  says: configure writes the new signer and deadline limit into slot 0
  for:
  - action
  - evidence-3
  - justification
- id: w-slot
  storage: '0xbebfb562d028b8a6892eb6d7d20770b61b674674'
  slot: '0x0'
  is: '0x000000000000000000000e100568f61135f86e554d160fdbc466bf7cc5fe2c70'
  says: slot 0 holds the signer 0x0568f611 and a 3,600-second deadline limit
  for:
  - what
- id: w-safe
  call: '0xbebfb562d028b8a6892eb6d7d20770b61b674674'
  fn: safe()(address)
  is: '0x7bb6F683d6dEFD7d82C6f4198FED7073160ca848'
  says: the rules contract belongs to the Safe 0x7bb6f683
  for:
  - action
  - evidence-3
- id: owners
  call: '0x7bb6f683d6defd7d82c6f4198fed7073160ca848'
  fn: getOwners()(address[])
  is:
  - '0xB36f4Cc31Bdc75DD6dDfc13f9BeD3521a471AB1f'
  says: the Safe has one owner
  for:
  - action
  - whose
- id: threshold
  call: '0x7bb6f683d6defd7d82c6f4198fed7073160ca848'
  fn: getThreshold()(uint256)
  is: 1
  says: that owner alone controls the Safe
  for:
  - whose
- id: owner-live
  nonce: '0xb36f4cc31bdc75dd6ddfc13f9bed3521a471ab1f'
  min: 38
  says: the Safe's owner is a key that has sent transactions
  for:
  - action
- id: presign
  selector: '0x9008d19f58aabd9ed0d60971565aa8510560ab41'
  fn: setPreSignature(bytes,bool)
  says: CoW's settlement lets an owner pre-sign orders by a direct call
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-54a6543e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the checker does not accept orders only from the stored signer; a signature that does
    not decode as an order payload falls back to the Safe''s CompatibilityFallbackHandler, where the Safe owner''s
    signatures or approved messages validate any hash. Say it accepts orders signed by the stored signer, beside
    the Safe''s own signatures.; what-2: only orders signed by the stored signer stop validating; the Safe can still
    validate orders with its owner''s signature, an approved message or a pre-sig (the card was edited after this
    answer)'
- who: reader-61, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Fallback handler of a one-owner Safe: CoW orders signed by the signer stored in its rules contract
    are checked with ECDSA; the Safe can replace that signer with configure: INFORMATIONAL under PQ-17. Bytecode
    evidence with a replay. Corrections after the refuter: What happens no longer says orders validate only through
    that signer (the Safe''s compatibility handler accepts owner-signed or approved hashes), and says only orders
    that signer signs stop validating; resubmitted and accepted.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode zeroes the ecrecover output and reverts UnknownSigner unless it equals the rules contract's signer(); only the Safe can call configure to set a new signer"
  claims: "2377965f827516b6d1b5b48e90e222ea0e49ba8b41650292c201846836c3b93d"
related: []
---

## What happens

This contract checks a Safe's CoW orders and accepts those signed by the signer stored in a rules contract the Safe controls, recovered with ECDSA. If that signer's account takes real code, orders it signs stop validating; the Safe can still sign orders with its owner or pre-sign them.

## Evidence

- [The code](https://etherscan.io/address/0x54a6543e748221aac10b43a5eb2964ad018ccc23#code) calls the ecrecover precompile and reverts unless the result equals the rules contract's signer().
- [A real settlement](https://etherscan.io/tx/0xeef0be2f9c1c647558ff8263b68e917db3a4d85f3e8c433c7ef8967e444f99b2) of this Safe's order reverts in a replay once the signer has real code.
- [The rules contract](https://etherscan.io/address/0xbebfb562d028b8a6892eb6d7d20770b61b674674#code) lets only the Safe call configure, which writes a new signer.

## Reviewer notes

### Mechanism

The Safe 0x7bb6f683 (version 1.4.1, one owner, threshold 1) has this address as its fallback handler. CoW's settlement asks the Safe isValidSignature(bytes32,bytes), which the Safe forwards here. The code decodes the order, reads signer() and a deadline limit from its fixed rules contract 0xbebfb562, reverts if either is unset or trading is halted, checks the digest, requires a 65-byte signature, recovers it with the ecrecover precompile (all gas forwarded) and reverts with UnknownSigner unless the result equals signer(). Further checks on tokens and receiver follow. The contract has no storage of its own. In the rules contract, configure(address,uint32) is callable only by the Safe (caller compared with the immutable Safe address, error 0x84844fad), requires a non-zero signer and a deadline of at least 60 seconds, and writes both into slot 0, which signer() reads. The Safe's owner can also change its fallback handler, or trade by pre-signing orders on the settlement directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the order check only compares the precompile's result with signer(); nothing asks the signer account.
- Ruled out: a break under EIP-8151 alone: the replay of the real settlement succeeds under the change with no migration, and with the signer delegated.
- Ruled out: funds locked: the Safe's single owner is a live key and the Safe can still pre-sign orders on the settlement (setPreSignature) or move its funds itself.
- Ruled out: a paused or unset path: signer() is set and tradingHalted() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

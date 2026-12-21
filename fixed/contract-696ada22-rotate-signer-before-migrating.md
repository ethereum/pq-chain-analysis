---
id: contract-696ada22-rotate-signer-before-migrating
format: 2
title: Relayed wallet batches a co-signer signs stop if that co-signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a listed co-signer's account takes real code; the owner Safe can add a new co-signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  code: decompiled
  code_url: code/0xbcf5b56d2d705b4e48805df33e39bc5a9f41d379b4c784c6adfdb40d9be5d148.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 355715
impact: liveness
action: Before 0xd5d3…0c6a takes real code, co-sign with listed 0xdbea…4b14, or have the owner Safe add a co-signer
  with addSigners.
evidence_level: executed
checks:
- id: recover
  bytecode: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  has: 82805260015afa15610f0757
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: signer-check
  bytecode: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  has: 5b6113fd906113f7610fad936114069536916103cc565b906115c9565b90929192611621565b1561140d57565b632057875960e21b5f5260045ffd
  says: the first signature is recovered and must be a listed co-signer, else InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: slot5
  bytecode: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  has: 5b6001600160a01b03165f9081526005602052604090205415159056
  says: the co-signer test reads the flag of the address in mapping slot 5
  for:
  - evidence-1
  - justification
  - what
- id: caller-arg
  bytecode: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  has: 3361141c
  says: the second signature is checked against CALLER
  for:
  - what
- id: caller-check
  bytecode: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  has: 5b6001600160a01b0390811691160361144d57565b638baa579f60e01b5f5260045ffd
  says: the second recovered address must equal the caller, else InvalidSignature
  for:
  - what
- id: hash
  bytecode: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  has: '4681523360208201'
  says: the signed hash includes the chain id and the calling account
  for:
  - what
- id: no1271
  bytecode: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
- id: no1271l
  bytecode: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - evidence-1
- id: signers
  call: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  data: '0x30f3d236'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dbea7a7950539f59acf8ffe1980a4e3f65334b14000000000000000000000000d5d317584e830309af5f7b7ec5a43bd0e88a0c6a'
  says: the co-signer list holds 0xdbea...4b14 and 0xd5d3...0c6a
  for:
  - evidence-3
  - what
- id: s1code
  code: '0xdbea7a7950539f59acf8ffe1980a4e3f65334b14'
  is: empty
  says: co-signer 0xdbea7a7950539f59acf8ffe1980a4e3f65334b14 has no code
  for:
  - evidence-3
- id: s2code
  code: '0xd5d317584e830309af5f7b7ec5a43bd0e88a0c6a'
  is: empty
  says: co-signer 0xd5d317584e830309af5f7b7ec5a43bd0e88a0c6a has no code
  for:
  - evidence-3
- id: owner
  call: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  fn: owner()(address)
  is: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  says: the validator's owner is 0x9287...6384
  for:
  - action
  - evidence-3
  - justification
- id: safe-owners
  call: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  fn: getOwners()(address[])
  is:
  - '0xba430e784fe11adbc20fa1a99193eed87acd68c7'
  - '0xc7f81b58ec3937d11bf4ba74c04ff69e944423f2'
  - '0xa52bb0bebfadeda9dfffa3ba5ebfe86d9f6db321'
  - '0xbd5bbf1ef0d6eec9010df20ba0d325df97d5957b'
  - '0x27f05308f4b80242d3dca1d5e9c3ae976098e9c8'
  says: the owner is a Safe with five owners
  for:
  - action
  - evidence-3
- id: safe-threshold
  call: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  fn: getThreshold()(uint256)
  is: 3
  says: three of the Safe's owners must confirm
  for:
  - action
  - evidence-3
  - justification
- id: add-owner
  call: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  data: '0xe8906a2d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  is: 0x
  says: the owner Safe can add a co-signer with addSigners at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: add-other
  call: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  data: '0xe8906a2d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: any other address is refused by addSigners (OwnableUnauthorizedAccount)
  for:
  - action
  - evidence-3
  - justification
- id: rem-owner
  call: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  data: '0x8d361e4300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d5d317584e830309af5f7b7ec5a43bd0e88a0c6a'
  from: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  is: 0x
  says: the owner Safe can remove a co-signer with removeSigners at the block
  for:
  - evidence-3
- id: valaddr
  call: '0x437bd6c58b452738b608adb78ef2418f5c499d6f'
  data: '0x8ce2c83a'
  is: '0x000000000000000000000000696ada227454bd0bf38e8605ab7bacc02a293605'
  says: the delegated account names this address as its batch validator
  for:
  - evidence-2
  - what
- id: deleg
  code: '0x437bd6c58b452738b608adb78ef2418f5c499d6f'
  is: delegation
  target: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  says: the replayed account runs wallet logic 0x490a...ca1d by EIP-7702 delegation
  for:
  - what
- id: tx
  tx: '0x985141585f89683caa9d9bb9a1507974bafc4c127712884889f5516111fd281f'
  to: '0x437bd6c58b452738b608adb78ef2418f5c499d6f'
  ok: true
  says: a relayed batch to the delegated account succeeded at block 26,438,507
  for:
  - evidence-2
- id: rp-8151
  replay: '0x985141585f89683caa9d9bb9a1507974bafc4c127712884889f5516111fd281f'
  run: eip8151
  ok: true
  says: the batch still succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-2
- id: rp-code
  replay: '0x985141585f89683caa9d9bb9a1507974bafc4c127712884889f5516111fd281f'
  run: eip8151_signer_code
  ok: false
  says: with real code at co-signer 0xd5d3...0c6a the batch reverts
  for:
  - evidence-2
  - what
- id: rp-deleg
  replay: '0x985141585f89683caa9d9bb9a1507974bafc4c127712884889f5516111fd281f'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that co-signer the batch succeeds
  for:
  - evidence-2
  - what
- id: paused
  call: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  fn: paused()(bool)
  is: false
  says: the validator is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-696ada22, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: overclaims. Fix: ''Relayed wallet batches a co-signer signs stop if that co-signer takes
    real code''. Two co-signers are listed (0xdbea...4b14 and 0xd5d3...0c6a, both flagged in slot 5), so one migrating
    does not stop batches the other co-signs.; what-2: ''stops counting until the owner adds another'' is false.
    A migrated co-signer never counts again, and the other listed co-signer already counts with no owner action.
    Fix: ''A co-signer whose account takes real code stops counting; batches it  (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified co-signer validator for EIP-7702 wallets (logic 0x490a): relayed batches need a listed
    co-signer''s ECDSA signature (two listed, both plain) plus the account''s own; the owner Safe can add or remove
    co-signers. LOW -> INFORMATIONAL PQ-17, liveness. Refuter''s title, what-2 and action fixes (the other co-signer
    still counts) applied by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

Accounts delegated to one wallet logic run relayed batches here only if one signature recovers to a listed co-signer and one to the account itself. A co-signer with real code stops counting and batches it signs revert; the other listed co-signer, or one the owner adds, still works.

## Evidence

- The [validator](https://etherscan.io/address/0x696ada227454bd0bf38e8605ab7bacc02a293605#code) recovers the first signature and reverts InvalidSigner unless it is a stored co-signer.
- A [relayed batch](https://etherscan.io/tx/0x985141585f89683caa9d9bb9a1507974bafc4c127712884889f5516111fd281f) replays fine under EIP-8151 and reverts with real code at its co-signer; with a delegation it passes.
- The [owner](https://etherscan.io/address/0x9287b8e84d972dd02f618bbed45b9a6d7ed16384), a 3-of-5 Safe, can add and remove co-signers; both listed co-signers have no code.

## Reviewer notes

### Mechanism

Unverified, 6,369 bytes, no proxy, Ownable and pausable. Selector 0x0db39b93 (entry 0x222) requires not paused (0x13c4), flips a nonce bit in mapping slot 6, hashes the batch with CHAINID, CALLER and ADDRESS (0x1175), then at 0x13e1 decodes the first signature, recovers it (OpenZeppelin tryRecover, precompile call at 0x1879 with all remaining gas), and looks the result up in mapping slot 5 (0xfad, isValidSigner); not listed reverts InvalidSigner 0x815e1d64. At 0x11a8 it recovers the second signature and requires it to equal CALLER (0x1439, else InvalidSignature 0x8baa579f). The caller is the account: wallet logic 0x490aac77c960b0569c8e446ac7e12490bd44ca1d, run by EIP-7702 delegation, holds this validator as a constant (0x8ce2c83a) and calls it for relayed batches (0x9265bb9d). addSigners 0xe8906a2d and removeSigners 0x8d361e43 are owner-only (OwnableUnauthorizedAccount 0x118cdaa7); the owner is Safe 1.3.0 0x9287...6384, 3 of 5 owners, nonce 136. Listed co-signers: 0xdbea...4b14 and 0xd5d3...0c6a, both without code and nonce 0. Under EIP-8151 a co-signer with real code recovers to nothing, so the first check fails; another listed co-signer still passes. One operator, 0x5db8...f193, can pause and rescue; the validator is not paused and holds nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for a co-signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the only precompile call passes GAS (0x1878); the replay passes under EIP-8151 as sent (limit 228,611, used 129,342 today and 132,642 under EIP-8151).
- Ruled out: a direct path for the same act: the co-signer cannot run the account's batch itself; the co-signature gates the account's relayed act, so it is a stored-key notice, not a lost shortcut.
- Ruled out: the second signature, which must recover to the calling account: that is the account's own key, the delegated accounts' issue (filed as contract-b122017e-7702-own-key-only).
- Ruled out: the replay as evidence of another check: its inner calls are two USDT transfers; the account logic recovers only the account's own key, and the run gave code only to the co-signer 0xd5d317584e830309af5f7b7ec5a43bd0e88a0c6a.
- Ruled out: a closed path: not paused at the block, and the owner Safe can call addSigners (call check).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.

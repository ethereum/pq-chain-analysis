---
id: contract-513ef3f0-rotate-signer-before-migrating
format: 2
title: Multisig owners must be swapped out before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an owner moves to real code; the other owners can swap that key out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x513ef3f0d5259a0819370459a86930d047bf8e9d'
  code: decompiled
  code_url: code/0x38b3ebf97b0ddf69c792dc399a5b054cc3c90183b4b3a73c4ea556c04b635bdf.sol
  proxy_of: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  copies: 2
  family: c7c9871dcdb78251c0d9cc8ead544098
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Swap out an owner with swapOwner before its account takes real code, keeping enough owners able to sign.
evidence_level: bytecode
checks:
- id: proxy-src
  source: '0x513ef3f0d5259a0819370459a86930d047bf8e9d'
  file: source.sol
  line: 17
  has: contract GnosisSafeProxy {
  says: the address is a Safe-style proxy
  for:
  - what
- id: proxy-call
  source: '0x513ef3f0d5259a0819370459a86930d047bf8e9d'
  file: source.sol
  line: 40
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: every call runs the singleton's code with all gas
  for:
  - what
- id: impl
  storage: '0x513ef3f0d5259a0819370459a86930d047bf8e9d'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000b3e937a36513e94ef941a8c184fe823f515dcf92'
  says: slot 0 points to the singleton 0xb3e9...cf92 whose code is checked below
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature loop calls the ecrecover precompile (address 1) by STATICCALL with all gas
  for:
  - evidence-1
  - justification
  - what
- id: ethsign-branch
  bytecode: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  has: 601e841115610d0657
  says: a v above 30 takes the eth_sign recovery; every other v takes plain ecrecover
  for:
  - notes
- id: owner-check
  bytecode: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  has: 6001600160a01b03858116600090815260026020526040902054161515
  says: the recovered address is looked up in the owners mapping (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: gs026
  bytecode: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  has: 6423a998191b60d91b
  says: a recovered address that is not an owner reverts with GS026
  for:
  - evidence-1
- id: no-approvehash
  selector: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  fn: approveHash(bytes32)
  absent: true
  says: the wallet has no approveHash, so an owner cannot approve by a plain call
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) call (also covers 0x0b135d3f shifted one bit)
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) call
  for:
  - evidence-1
  - what
- id: authorized
  bytecode: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  has: 3330146116d95760405162461bcd60e51b81526020600482015260056024820152644753303331
  says: owner-management functions revert with GS031 unless the caller is the wallet itself
  for:
  - action
  - evidence-2
  - justification
- id: sel-swap
  selector: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  fn: swapOwner(address,address,address)
  says: the wallet has swapOwner
  for:
  - action
  - evidence-2
  - justification
- id: sel-add
  selector: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  fn: addOwnerWithThreshold(address,uint256)
  says: the wallet has addOwnerWithThreshold
  for:
  - evidence-2
- id: sel-remove
  selector: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  fn: removeOwner(address,address,uint256)
  says: the wallet has removeOwner
  for:
  - evidence-2
- id: threshold
  call: '0x513ef3f0d5259a0819370459a86930d047bf8e9d'
  fn: getThreshold()(uint256)
  is: 3
  says: the wallet is set up and needs 3 owner signatures
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owners
  call: '0x513ef3f0d5259a0819370459a86930d047bf8e9d'
  fn: getOwners()(address[])
  is:
  - '0x0b992db3779bcc418a960fc191c133b6fad9d369'
  - '0xaedee7d66bf1682b9f90251cf2ca8eb568f53d97'
  - '0x9876a3e08efd5e7356eb520a98d0796e6e2a38f4'
  - '0x2acb5d585d50476c947249d4bd2d2cea2d956b3a'
  - '0xc62fdcb7e6c135b49055f5643ec56125653e2674'
  says: the wallet has five stored owners
  for:
  - action
  - evidence-3
  - what
- id: modules
  storage: '0x513ef3f0d5259a0819370459a86930d047bf8e9d'
  slot: '0xcc69885fda6bcc1a4ace058b4a62bf5e179ea78fd58a1ccd71c22cc9b688792f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the module list''s sentinel points to itself: no module is enabled'
  for:
  - evidence-3
  - what
- id: owner1-code
  code: '0x0b992db3779bcc418a960fc191c133b6fad9d369'
  is: empty
  says: owner 1 has no real code and can sign today
  for:
  - evidence-3
  - what
- id: owner2-code
  code: '0xaedee7d66bf1682b9f90251cf2ca8eb568f53d97'
  is: empty
  says: owner 2 has no real code and can sign today
  for:
  - evidence-3
  - what
- id: owner3-code
  code: '0x9876a3e08efd5e7356eb520a98d0796e6e2a38f4'
  is: empty
  says: owner 3 has no real code and can sign today
  for:
  - evidence-3
  - what
- id: no-gs025
  bytecode: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  has: '4753303235'
  absent: true
  says: 'no GS025 error text: the singleton has no Safe-style v=1 branch where an owner counts by sending the transaction
    itself'
  for:
  - evidence-1
  - justification
  - what
- id: no-gs024
  bytecode: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  has: '4753303234'
  absent: true
  says: 'no GS024 error text: no contract-signature (v=0) branch'
  for:
  - evidence-1
  - justification
  - what
- id: no-gs022
  bytecode: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  has: '4753303232'
  absent: true
  says: 'no GS022 error text: no contract-signature (v=0) branch'
  for:
  - evidence-1
  - justification
  - what
- id: no-setguard
  selector: '0xb3e937a36513e94ef941a8c184fe823f515dcf92'
  fn: setGuard(address)
  absent: true
  says: the singleton has no setGuard, so no transaction guard can be set
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-513ef3f0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-17 (candidate): Multisig owners must be swapped out before
    moving to real code. The refuter agreed; after its answer (kept as refute-before-edit.json) the card added absence
    checks on the singleton (GS025, GS024, GS022, setGuard) and dropped unbacked notes; the third card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Singleton bytecode has ecrecover, owners-slot-2 lookup, GS026 and self-only GS031; approveHash, 1271, GS022/24/25 absent; 3 of 5 owners, three EOAs, no module: live"
  claims: "267d7446143274db401408c19ba10fe70ff848d666adc346a91030afd963e3c2"
related: []
---

## What happens

This multisig runs a transaction only when ECDSA signatures of enough stored owners meet its threshold; it has no way to ask an owner's account to approve. It is live at the block. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet code](https://etherscan.io/address/0xb3e937a36513e94ef941a8c184fe823f515dcf92#code) recovers each signature with ECDSA and needs a stored owner; it has no approveHash and no ERC-1271 call.
- Only a call from the wallet itself can run [swapOwner, addOwnerWithThreshold or removeOwner](https://etherscan.io/address/0xb3e937a36513e94ef941a8c184fe823f515dcf92#code); others revert.
- At the block the [wallet](https://etherscan.io/address/0x513ef3f0d5259a0819370459a86930d047bf8e9d) needs 3 of its 5 owners, three of them without real code, and has no module enabled.

## Reviewer notes

### Mechanism

The proxy delegatecalls every call to the singleton in slot 0 (unverified, read from bytecode). execTransaction checks the owners' signatures over the transaction hash. checkNSignatures splits 65-byte signatures; v above 30 is recovered as an eth_sign message with v-4, any other v with plain ecrecover; the recovered address must be above the previous one and in the owners mapping (slot 2), else GS026. There is no v=0 (ERC-1271) and no v=1 (approved hash or sender) branch, and no approveHash. swapOwner, addOwnerWithThreshold and removeOwner sit behind a msg.sender == address(this) check (GS031), so the owner set changes only through a signed execTransaction or an enabled module. At the block the threshold is 3 of 5 owners, three read owners have no code, and no module is enabled, so the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the singleton's code, and the signature loop has no v=0 branch.
- Ruled out: A direct twin (PQ-19): approveHash is absent and the GS025, GS024 and GS022 error texts are absent, so there is no v=1 (owner sends it) or v=0 branch; an owner cannot approve by a plain call.
- Ruled out: A transaction guard or pause: setGuard is absent from the singleton's code; no pause or window was found in it.
- Ruled out: Unused implementation: the row address is the proxy; its slot 0 points to the singleton whose code is read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: swapOwner/addOwnerWithThreshold/removeOwner are GS031-gated to the Safe itself (self-call only); the mechanical pass's probed caller was a single owner, which this card already confirms is refused. Holds (the real path is a 3-of-5-signed execTransaction).

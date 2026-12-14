---
id: keeperrole-1eb16945-rotate-signer-before-migrating
format: 2
title: Lenders must rotate their signing keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a lender's key account takes real code, and the lender can register a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1eb1694542237867d3006e8b3a17049d18d936b5'
  name: KeeperRole
  code: verified
  code_url: https://etherscan.io/address/0x1eb1694542237867d3006e8b3a17049d18d936b5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e94a3a8b0ca7ba0c44459226963b23bfddb42ac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell lenders to register a new signer before moving a key to real code, and keep the old key code-free until
  its signed batches expire.
evidence_level: executed
checks:
- id: trigger-source
  source: '0x1eb1694542237867d3006e8b3a17049d18d936b5'
  file: src/KeeperRole.sol
  line: 223
  has: if (msg.sender != authorizedSigner) revert NotAuthorizedSigner();
  says: only the one keeper address may call trigger
  for:
  - what
- id: lender-key
  source: '0x1eb1694542237867d3006e8b3a17049d18d936b5'
  file: src/KeeperRole.sol
  line: 293
  has: address lenderSigner = lenderRegistry.signerAt(batch.lender, payout.validFrom);
  says: the key the signature must match is read from the registry for the lender at the leaf's start
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1eb1694542237867d3006e8b3a17049d18d936b5'
  file: src/KeeperRole.sol
  lines:
  - 297
  - 299
  has: if (recoverError != ECDSA.RecoverError.NoError || recovered != lenderSigner)
  says: the ECDSA recovery is compared with the registered key and a mismatch reverts
  for:
  - evidence-1
  - what
- id: ecdsa-only
  source: '0x1eb1694542237867d3006e8b3a17049d18d936b5'
  file: cryptography/ECDSA.sol
  line: 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: tryRecover reports InvalidSignature when ecrecover returns nobody
  for:
  - what
- id: no-1271
  selector: '0x1eb1694542237867d3006e8b3a17049d18d936b5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 entry point
  for:
  - notes
- id: rotate
  source: '0x1519bd49e7dc541e8386fa5dc470edcf40aa04b5'
  file: src/LenderRegistry.sol
  lines:
  - 110
  - 120
  has: signerOf[msg.sender] = newSigner;
  says: a lender replaces its own signing key with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-open
  call: '0x1519bd49e7dc541e8386fa5dc470edcf40aa04b5'
  from: '0xaf3d4de4c2e22a7a953ae6a4c3c73d0090da8f9c'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  is: 0x
  says: the registered lender's own account can call setSigner at the block
  for:
  - action
  - evidence-2
- id: history
  source: '0x1519bd49e7dc541e8386fa5dc470edcf40aa04b5'
  file: src/LenderRegistry.sol
  lines:
  - 155
  - 163
  has: if (entry.validUntil == 0 || timestamp < entry.validUntil) return entry.signer;
  says: the key is looked up at the leaf's start, so an earlier leaf keeps the old key
  for:
  - action
- id: registered
  call: '0x1519bd49e7dc541e8386fa5dc470edcf40aa04b5'
  fn: signerOf(address)(address)
  args:
  - '0xaf3d4de4c2e22a7a953ae6a4c3c73d0090da8f9c'
  is: '0xaf3d4de4c2e22a7a953ae6a4c3c73d0090da8f9c'
  says: the lender's registered signing key at the block
  for:
  - evidence-3
- id: signer-at
  call: '0x1519bd49e7dc541e8386fa5dc470edcf40aa04b5'
  fn: signerAt(address,uint64)(address)
  args:
  - '0xaf3d4de4c2e22a7a953ae6a4c3c73d0090da8f9c'
  - 1794441600
  is: '0xaf3d4de4c2e22a7a953ae6a4c3c73d0090da8f9c'
  says: the historical read returns the same account at the real instruction's start
  for:
  - evidence-3
- id: key-code
  code: '0xaf3d4de4c2e22a7a953ae6a4c3c73d0090da8f9c'
  is: empty
  says: the registered key is an account without code today
  for:
  - justification
- id: used
  tx: '0x037e755d14f8c7f6d0372a4d44e086be26c48f54080294a9b2e5c5b21df8d16c'
  to: '0x1eb1694542237867d3006e8b3a17049d18d936b5'
  ok: true
  says: a keeper trigger of this contract succeeded
  for:
  - evidence-3
- id: plain-run
  replay: '0x037e755d14f8c7f6d0372a4d44e086be26c48f54080294a9b2e5c5b21df8d16c'
  run: eip8151
  ok: true
  says: the same trigger still succeeds under the change alone
  for:
  - justification
- id: signer-code-run
  replay: '0x037e755d14f8c7f6d0372a4d44e086be26c48f54080294a9b2e5c5b21df8d16c'
  run: eip8151_signer_code
  ok: false
  says: with real code at the lender's key the same trigger fails
  for:
  - justification
  - what
- id: signer-delegated-run
  replay: '0x037e755d14f8c7f6d0372a4d44e086be26c48f54080294a9b2e5c5b21df8d16c'
  run: eip8151_signer_delegated
  ok: true
  says: with a 7702 delegation at the lender's key the same trigger succeeds
  for:
  - what
- id: window
  call: '0x1eb1694542237867d3006e8b3a17049d18d936b5'
  fn: maxInstructionWindow()(uint64)
  is: 1382400
  says: an instruction's validity window is capped at 1,382,400 seconds, 16 days
  for:
  - action
- id: payee-pin
  source: '0x1eb1694542237867d3006e8b3a17049d18d936b5'
  file: src/KeeperRole.sol
  lines:
  - 321
  - 323
  has: if (pinnedCollectionAddress == address(0)) revert LenderCollectionAddressNotPinned();
  says: a lender that clears its pinned payee makes every trigger for it revert
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1eb16945, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KeeperRole refuses a lender''s batch signature once the registered signing key''s account takes real
    code. The key is the lender''s own EOA (0xaf3d4de4..., signerOf and signerAt agree, no code) and the lender
    replaces it itself with setSigner in LenderRegistry. INFORMATIONAL, PQ-17: nothing fails unless that key takes
    real code, and the lender can rotate first. The registry''s signerAt lookup is historical, so a batch whose
    leaf starts before a rotation keeps the old key: the action says to keep the old key code-free until its signed
    batches expire, within the 16-day window. The borrower''s delegation signature is checked by the DelegationManager,
    not here. Refuter agreed, re-running the historical lookup and the three replay runs.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: KeeperRole reads the lender's key from LenderRegistry through the historical signerAt and reverts unless the signature recovers to it; the registry lets a lender replace its own key with setSigner. The registered key for the lender is that account itself, an EOA. PQ-17 and INFORMATIONAL fit; the action's in-flight clause covers batches signed before a rotation."
  claims: "e8b1faa705a5d55e675f5351cdafc4bbf9afddefbec76940c603fa4465dc8638"
related: []
---

## What happens

KeeperRole collects a payment from a borrower's delegation only if the lender's signature recovers to the key that lender registered in LenderRegistry. If that key's account takes real code, the contract refuses it until the lender registers another key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x1eb1694542237867d3006e8b3a17049d18d936b5#code) reads the lender's key from LenderRegistry and reverts unless the signature recovers to it.
- The [registry](https://etherscan.io/address/0x1519bd49e7dc541e8386fa5dc470edcf40aa04b5#code) lets a lender replace its own key: setSigner writes the caller's entry.
- The key registered for lender 0xaf3d4de4c2e22a7a953ae6a4c3c73d0090da8f9c is that account itself, and a [trigger](https://etherscan.io/tx/0x037e755d14f8c7f6d0372a4d44e086be26c48f54080294a9b2e5c5b21df8d16c) of this contract succeeded at block 26,427,948.

## Reviewer notes

### Mechanism

trigger (KeeperRole.sol 217-237) runs only from authorizedSigner (223), then _verifyInstruction reads lenderRegistry.signerAt(batch.lender, payout.validFrom) (293) and recovers the EIP-712 digest with ECDSA.tryRecover, reverting InvalidLenderSignature unless the recovered address equals that key (297-300). OpenZeppelin's tryRecover reports InvalidSignature when ecrecover returns address(0) (ECDSA.sol 190-192), and EIP-8151 makes ecrecover return empty output for an account with real code, so a lender key whose account adopts code is refused. The key is stored: LenderRegistry.setSigner writes signerOf[msg.sender] (110-120), so only the lender's own account replaces it, and signerAt walks the history backwards (155-163), so a leaf whose validFrom predates a rotation still resolves to the old key. A lender must register a new key before its old account adopts code, and leave the old account without code until the batches it signed have expired (maxInstructionWindow is 1,382,400 seconds). The replay with real code at the key reverts at the signature check (66,710 gas); with a 7702 delegation there, and under EIP-8151 alone, the same trigger succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a second path for a signer with real code: none; the only check is ECDSA.tryRecover (KeeperRole 296-300), and the ERC-1271 selector is absent from the runtime code.
- Ruled out: The keeper key authorizedSigner is compared with msg.sender (223), not recovered, so EIP-8151 does not refuse it; the admin replaces it with setSigner (196-201).
- Ruled out: PQ-15: not this. The signature is checked in the call that uses it, and the lender can void a pending batch without migrating by clearing its pinned payee, which makes every trigger revert (KeeperRole 321-323).
- Ruled out: Breaks by itself: no; the eip8151 run of the real trigger succeeds, 309,602 gas of a 1,500,000 gas limit.
- Ruled out: In use and not a proxy: 4 calls in 90 days, the last the successful trigger at block 26,427,948; one address runs this code.
- Ruled out: The borrower's delegation signature is checked by the DelegationManager (0xdb9b1e94b5b69df7e401ddbede43491141047db3), not here; this card is about the lender key KeeperRole checks.
- Ruled out: The lender's key is 0xaf3d4de4c2e22a7a953ae6a4c3c73d0090da8f9c (signerOf and signerAt agree), an account with no code and nonce 4; the real trigger at block 26,427,948 carried a batch from it and paid its pinned address.
- Ruled out: An account whose private key is known can adopt real code (EIP-8151, Motivation; EIP-8298 SETCODEFROM), which is the migration this notice is about; a 7702 delegation alone still recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

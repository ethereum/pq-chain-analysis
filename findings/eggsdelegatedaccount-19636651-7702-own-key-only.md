---
id: eggsdelegatedaccount-19636651-7702-own-key-only
format: 2
title: Accounts using EggsDelegatedAccount lose signed calls if they take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed calls run only when the signature recovers to the account itself; a migration notice for accounts
  using it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19636651c9e457f2bedaca3bf5ba54ae5fc5ac31'
  name: EggsDelegatedAccount
  code: verified
  code_url: https://etherscan.io/address/0x19636651c9e457f2bedaca3bf5ba54ae5fc5ac31#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the account's EIP-7702 delegation to this logic, or move to account logic with another key, before
  taking real code.
evidence_level: source
checks:
- id: intent
  source: '0x19636651c9e457f2bedaca3bf5ba54ae5fc5ac31'
  file: contracts/EggsDelegatedAccount.sol
  line: 6
  has: /// EIP-7702 implementation.
  says: the contract declares itself an EIP-7702 implementation
  for:
  - evidence-3
  - justification
  - what
- id: guard
  source: '0x19636651c9e457f2bedaca3bf5ba54ae5fc5ac31'
  file: contracts/EggsDelegatedAccount.sol
  line: 34
  has: if(address(this)==IMPLEMENTATION || s.entered || calls.length==0 || calls.length>32 ||
  says: execute reverts when the code runs at its own implementation address
  for:
  - evidence-3
  - what
- id: compare
  source: '0x19636651c9e457f2bedaca3bf5ba54ae5fc5ac31'
  file: contracts/EggsDelegatedAccount.sol
  line: 38
  has: if(ECDSA.recover(digest,signature)!=address(this)) revert InvalidExecution();
  says: the recovered signer must equal the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x19636651c9e457f2bedaca3bf5ba54ae5fc5ac31'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 193
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {
  says: the signature is recovered with ecrecover, and an empty recovery is an invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: throw
  source: '0x19636651c9e457f2bedaca3bf5ba54ae5fc5ac31'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an empty recovery
  for:
  - what
- id: no1271
  selector: '0x19636651c9e457f2bedaca3bf5ba54ae5fc5ac31'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature check
  for:
  - evidence-2
  - what
- id: own
  call: '0x448c3abae3f573a90c75d7fb9a0797a7ca08a7c8'
  data: '0xc153e66000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afd10b3000000000000000000000000448c3abae3f573a90c75d7fb9a0797a7ca08a7c80000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041793bf760b577c478a004aabd0f57fa4eb2191f2e78d712c50b40a9aa2499535430d0f4fd14497fae6bf1f7dd353722833cde96d997da4d2f3d92f915ba71c9531b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x448c3abae3f573a90c75d7fb9a0797a7ca08a7c8'
  override:
    '0x448c3abae3f573a90c75d7fb9a0797a7ca08a7c8':
      code: '0xef010019636651c9e457f2bedaca3bf5ba54ae5fc5ac31'
  is: 0x
  says: an account given this delegation runs execute on its own key's signature
  for:
  - action
  - evidence-2
  - what
- id: other
  call: '0x448c3abae3f573a90c75d7fb9a0797a7ca08a7c8'
  data: '0xc153e66000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afd10b3000000000000000000000000448c3abae3f573a90c75d7fb9a0797a7ca08a7c80000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b6a186ddb016a25c3b626f56cb9228befc6fdccb259d78a1540a471af93b3b4b5dd9b3dc59fcba82143527182695d0e4b27b2b21a45d25b0dda0ac079bc7aca41c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x448c3abae3f573a90c75d7fb9a0797a7ca08a7c8'
  override:
    '0x448c3abae3f573a90c75d7fb9a0797a7ca08a7c8':
      code: '0xef010019636651c9e457f2bedaca3bf5ba54ae5fc5ac31'
  reverts_with: '0x29adbb29'
  says: the same call with another key's signature reverts InvalidExecution
  for:
  - evidence-2
  - what
- id: implguard
  call: '0x19636651c9e457f2bedaca3bf5ba54ae5fc5ac31'
  data: '0xc153e66000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afd10b3000000000000000000000000448c3abae3f573a90c75d7fb9a0797a7ca08a7c80000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041793bf760b577c478a004aabd0f57fa4eb2191f2e78d712c50b40a9aa2499535430d0f4fd14497fae6bf1f7dd353722833cde96d997da4d2f3d92f915ba71c9531b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x448c3abae3f573a90c75d7fb9a0797a7ca08a7c8'
  reverts_with: '0x29adbb29'
  says: execute at the implementation address itself reverts InvalidExecution
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-19636651, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-166, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EggsDelegatedAccount 0x19636651 is verified EIP-7702 delegate logic: execute recovers an ECDSA
    signer and reverts unless it equals the address the code runs at; it has no ERC-1271 check and refuses to execute
    at its own address. Re-rated LOW to INFORMATIONAL (PQ-20 migration notice), impact liveness: an account given
    this delegation keeps working, while an account that takes this logic as real code can no longer authorise calls
    through it (and EIP-3607 stops it sending); the address holds 0 ETH. Action: keep the EIP-7702 delegation or
    move to logic with another key before taking real code. Refuter agreed with no objections; reader read the sheet,
    no corrections.'
- who: "reader-166"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks re-run: execute recovers with ECDSA and requires address(this), reverts at the implementation address, has no ERC-1271 selector; own-key vs other-key calls differ."
  claims: "de486dc9c8f76eda45d1b182f5f3884a7667b5e5b6df5742411a16ce403134d6"
- who: "reader-166, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's facts, bytecode and node calls hold on the re-run checks after the unbacked header clauses were dropped."
  claims: "e1fda1736c7b735adb5a8692717a32f6f3d2775fad448fe43726514b24c5a6a7"
related: []
---

## What happens

EggsDelegatedAccount is EIP-7702 delegate logic; its execute runs a batch of calls only when an ECDSA signature recovers to the account running the code. An EIP-7702 delegation keeps working; an account that takes this logic as real code can no longer authorise calls through it.

## Evidence

- [The execute function](https://etherscan.io/address/0x19636651c9e457f2bedaca3bf5ba54ae5fc5ac31#code) recovers the signature with ECDSA and reverts unless it equals the address the code runs at.
- [The contract](https://etherscan.io/address/0x19636651c9e457f2bedaca3bf5ba54ae5fc5ac31#code) has no ERC-1271 signature check; on an account given this delegation, its own key's signature is accepted and another key's reverts.
- [The contract](https://etherscan.io/address/0x19636651c9e457f2bedaca3bf5ba54ae5fc5ac31#code) declares itself an EIP-7702 implementation and refuses to execute at its own address.

## Reviewer notes

### Mechanism

EggsDelegatedAccount (contracts/EggsDelegatedAccount.sol) is an EIP-7702 implementation. IMPLEMENTATION is immutable address(this) (line 16), and execute reverts when address(this)==IMPLEMENTATION (line 34), so it runs only at an account that delegates to it. execute hashes the calls and the Execution struct into an EIP-712 digest (lines 26-31, 37), recovers the signer with OpenZeppelin ECDSA.recover (line 38), and reverts InvalidExecution unless the recovered address equals address(this). ECDSA.tryRecover calls the ecrecover precompile and treats address(0) as InvalidSignature (ECDSA.sol lines 190-193, 277). There is no stored key, no owner or admin, no ERC-1271 path and no other function that moves funds; receive() only accepts ETH (line 54). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so an account whose real code is this logic can never recover its own signature to itself; as an EIP-7702 delegation the account is still recovered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the runtime code has no isValidSignature selector (no1271), and the source defines only execute, three views and receive (lines 21-54).
- Ruled out: a stored key or second signer: line 38 compares the recovered address only with address(this); no storage slot holds a key.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, a plain ecrecover call with all remaining gas (ECDSA.sol line 190); no gas limit is set.
- Ruled out: a direct path that survives: execute is the only function that calls out (line 32), and receive only accepts ETH (line 54).
- Ruled out: an unused implementation: no proxy, clone or other copy runs this code at the block (the study's runs table records none); the card is about the delegate logic address itself, and execute reverts at its own address (line 34; implguard).
- Ruled out: a break with nobody migrating: the code runs as a delegation today (own and other calls); EIP-8151 still recovers a delegated account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.

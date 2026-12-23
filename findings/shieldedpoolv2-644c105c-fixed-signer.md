---
id: shieldedpoolv2-644c105c-fixed-signer
format: 2
title: 'Shielded pool users can''t withdraw if its fee attestor takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'With the fee on, users need the fixed attestor to withdraw; they can''t make it vouch or replace it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x644c105c03206dbc0239d06e5d725e31a3dc9e85'
  name: ShieldedPoolV2
  code: verified
  code_url: https://etherscan.io/address/0x644c105c03206dbc0239d06e5d725e31a3dc9e85#code
  copies: 2
  family: 974fb52fa1fc188993d6b2288989f654
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
unfixed: third-party
action: Turn the fee off with setFeeEnabled, or move users to a new pool, before the fee attestor's account takes
  real code.
evidence_level: source
checks:
- id: transact
  source: '0x644c105c03206dbc0239d06e5d725e31a3dc9e85'
  file: contracts/ShieldedPoolV2.sol
  lines:
  - 156
  - 161
  has: _validateFeeAttestation(args, ext, enabled);
  says: every transact checks the fee attestation
  for:
  - what
- id: recover
  source: '0x644c105c03206dbc0239d06e5d725e31a3dc9e85'
  file: contracts/ShieldedPoolV2.sol
  lines:
  - 253
  - 255
  has: if (signer != feeController.feeAttestor()) revert InvalidFeeAttestation();
  says: the attestation is recovered with ECDSA and must come from the controller's feeAttestor
  for:
  - evidence-1
  - justification
  - what
- id: skip
  source: '0x644c105c03206dbc0239d06e5d725e31a3dc9e85'
  file: contracts/ShieldedPoolV2.sol
  lines:
  - 249
  - 251
  has: if (ext.feeAttestation.length != 0) revert UnexpectedFeeAttestation();
  says: with the fee off, no attestation is recovered
  for:
  - action
  - justification
  - what
- id: shield
  source: '0x644c105c03206dbc0239d06e5d725e31a3dc9e85'
  file: contracts/ShieldedPoolV2.sol
  line: 196
  has: token.safeTransferFrom(msg.sender, address(this), uint256(ext.extAmount));
  says: the pool holds tokens that users deposit
  for:
  - whose
- id: held
  call: '0xb0f3be7f15edb06e3262b011cc6351d013322fb4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x644c105c03206dbc0239d06e5d725e31a3dc9e85'
  is: '22690427476775288234'
  says: the pool holds about 22.69 of its token, deposited by users
  for:
  - whose
- id: attestor-call
  call: '0x28a792e2b31d8c64b6bf1e91647d11881d2660ff'
  fn: feeAttestor()(address)
  is: '0xe600F88bb75AeF75A6649a51193Bb578D3E0fe0b'
  says: the fee attestor at the block
  for:
  - evidence-2
  - justification
  - what
- id: attestor-fixed
  bytecode: '0x28a792e2b31d8c64b6bf1e91647d11881d2660ff'
  has: e600f88bb75aef75a6649a51193bb578d3e0fe0b
  says: the attestor address is embedded in the controller's code, an immutable
  for:
  - evidence-2
  - justification
  - what
- id: ctl-sel-set
  selector: '0x28a792e2b31d8c64b6bf1e91647d11881d2660ff'
  fn: setFeeEnabled(bool)
  says: the controller's only setter switches the fee
  for:
  - evidence-2
- id: enabled
  call: '0x28a792e2b31d8c64b6bf1e91647d11881d2660ff'
  fn: feeEnabled()(bool)
  is: 'true'
  says: the fee is on at the block
  for:
  - evidence-2
  - what
- id: switch
  source: '0x644c105c03206dbc0239d06e5d725e31a3dc9e85'
  file: contracts/ProtocolFeeController.sol
  lines:
  - 27
  - 30
  has: if (msg.sender != protocolClaimAddress) revert NotProtocolClaimAddress();
  says: the claim address alone can turn the fee off
  for:
  - action
  - justification
  - what
- id: claim-call
  call: '0x28a792e2b31d8c64b6bf1e91647d11881d2660ff'
  fn: protocolClaimAddress()(address)
  is: '0xEEF31AA3787fed268A8808E668E2Ff2359eFaD9c'
  says: the claim address at the block
  for:
  - action
- id: claim-code
  code: '0xeef31aa3787fed268a8808e668e2ff2359efad9c'
  is: empty
  says: the claim address has no code, so it can still call setFeeEnabled
  for:
  - action
- id: no1271
  bytecode: '0x644c105c03206dbc0239d06e5d725e31a3dc9e85'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the pool
  for:
  - notes
- id: no1271b
  bytecode: '0x644c105c03206dbc0239d06e5d725e31a3dc9e85'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the pool
  for:
  - notes
- id: who-sends
  source: '0x644c105c03206dbc0239d06e5d725e31a3dc9e85'
  file: 'contracts/ShieldedPoolV2.sol'
  lines: [156, 198]
  has: 'token.safeTransfer(ext.recipient, uint256(-ext.extAmount));'
  says: 'transact is open to anyone; a withdrawal pays the recipient the user names'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-644c105c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ShieldedPoolV2 (verified): while the protocol fee is on, every pool transaction needs an ECDSA attestation
    from the fee attestor, which is an immutable in the controller 0x28a7...60ff, and no function replaces it (the
    controller''s only setter is setFeeEnabled). So this is a fixed-signer notice (PQ-17, fixed-signer), INFORMATIONAL,
    moved from signed-shortcut-lost. The fee-off path depends on the claim address acting and drops the fee for
    everyone, so it is not the attestor''s own direct act. Attestor and claim address have no code; the fee is on.
    The pool holds about 22.69 of an unpriced token. One other address runs this code. The refuter agreed on every
    part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ShieldedPoolV2.sol:248-256 requires feeAttestor signature while fee on; controller feeAttestor is immutable; only setFeeEnabled by EOA claim address; pool feeController() = 0x28a792e2"
  claims: "9f38f6df46f5906906c8410d134973d62f2bb2c9d8ba5df063ce8193c33e293d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: with the fee on, transact needs the controller's immutable attestor; users can't withdraw until the claim address turns the fee off"
  claims: "e112e5f76daa41a4f02c525939a4fb692831ef3c8e0f5e0bbe0efcf810c2ac09"
related: []
---

## What happens

While its fee is on, this pool accepts deposits, transfers and withdrawals only with a signature from a fee attestor fixed in its controller. If that key's account takes real code, users can't withdraw and can't make it vouch, until the claim address turns the fee off.

## Evidence

- [_validateFeeAttestation](https://etherscan.io/address/0x644c105c03206dbc0239d06e5d725e31a3dc9e85#code) recovers the attestation and requires it to come from the controller's feeAttestor.
- The [fee controller](https://etherscan.io/address/0x28a792e2b31d8c64b6bf1e91647d11881d2660ff#code) holds the attestor in its code and has no function to change it; its fee is on.

## Reviewer notes

### Mechanism

transact (ShieldedPoolV2.sol 156-201) calls _validateFeeAttestation (248-256) before the proof check. When feeController.feeEnabled() is true it requires a 65-byte attestation, recovers it with OpenZeppelin ECDSA.recover over an EIP-712 digest and reverts unless the result equals feeController.feeAttestor(). feeController is an immutable of the pool (line 33). The controller at 0x28a792e2... holds feeAttestor 0xe600f88b... as an immutable: the address is embedded in its runtime code, its storage slot 0 is only feeEnabled (true), and its code dispatches six selectors, the only state-changing one being setFeeEnabled(bool), callable only by protocolClaimAddress 0xeef31aa3... (an account with no code at the block). With the fee off, _validateFeeAttestation returns without recovering (249-251). Under EIP-8151 a recovery for an attestor with real code returns zero, OpenZeppelin's recover reverts, and every transact reverts while the fee is on. The pool itself has no owner or upgrade path. Users or relayers send transact and nothing calls the attestor, so its code cannot run first and vouch: third-party. Turning the fee off is a switch, not a new key; it reopens withdrawals, so impact stays liveness.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for the attestor: the pool code has neither 1626ba7e nor 0b135d3f, and _validateFeeAttestation compares the recovered address only.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover through OpenZeppelin ECDSA, which forwards all gas; the dossier lists no replay.
- Ruled out: a user's own signed shortcut (the row's old root issue): users never sign here; the only signature is the fee attestor's, compared with a key fixed in the controller.
- Ruled out: a second address runs this code (the family has two); this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: pool users lose and cannot make the key vouch, and no direct call replaces it.

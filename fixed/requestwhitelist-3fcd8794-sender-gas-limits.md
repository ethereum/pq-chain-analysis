---
id: requestwhitelist-3fcd8794-sender-gas-limits
format: 2
title: Signed whitelist batches fail at their sender's gas limit under EIP-8151
status: candidate
severity: LOW
justification: A real signed batch fails at its sender's gas limit under EIP-8151; the recovery gets all gas, so
  the limit falls short.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fcd87948cbf46605d6ded0ed56d3daccd9daf9e'
  name: RequestWhitelist
  code: verified
  code_url: https://etherscan.io/address/0x77a39def0e8f782755c624651590fd45ae2aed27#code
  proxy_of: '0x77a39def0e8f782755c624651590fd45ae2aed27'
  copies: 2
  family: 71e2b3997620f1e1c0a034d1c2933d8c
value:
  usd: 0
  basis: held
activity:
  txs_90d: 91
impact: liveness
action: Re-estimate the gas limit of whitelistBySig submissions under EIP-8151 instead of reusing today's estimates.
evidence_level: executed
checks:
- id: fn
  source: '0x77a39def0e8f782755c624651590fd45ae2aed27'
  file: src/RequestWhitelist.sol
  lines:
  - 355
  - 359
  has: function whitelistBySig(address[] calldata targets, uint256 deadline, QuorumSigLib.Sig[] calldata sigs) external
    whenNotPaused { _verifyBatchQuorum(_WHITELIST_TYPEHASH, targets, deadline, sigs);
  says: whitelistBySig is open to any caller, gated on the pause, and verifies the batch's signatures
  for:
  - what
- id: quorum
  call: '0x3fcd87948cbf46605d6ded0ed56d3daccd9daf9e'
  fn: quorum()(uint16)
  is: 1
  says: one validator signature is enough at the block
  for:
  - what
- id: paused
  call: '0x3fcd87948cbf46605d6ded0ed56d3daccd9daf9e'
  fn: isPaused()(bool)
  is: false
  says: the registry is not paused at the block, so the signed path is open
  for:
  - notes
- id: validator
  call: '0x3fcd87948cbf46605d6ded0ed56d3daccd9daf9e'
  fn: isValidator(address)(bool)
  args:
  - '0x296b6a2946f47a1bb8913a6f4338ef963a95acc4'
  is: true
  says: the address the failing call's signature names is in the validator set at the block
  for:
  - notes
- id: signercode
  code: '0x296b6a2946f47a1bb8913a6f4338ef963a95acc4'
  is: empty
  says: the validator has no code at the block, so its signature is checked with ECDSA
  for:
  - notes
- id: branch
  source: '0x77a39def0e8f782755c624651590fd45ae2aed27'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  line: 90
  has: if iszero(extcodesize(signer)) {
  says: a signer with no code takes the ECDSA branch; a signer with code is asked through ERC-1271
  for:
  - notes
- id: sigcall
  source: '0x77a39def0e8f782755c624651590fd45ae2aed27'
  file: src/lib/QuorumSigLib.sol
  line: 181
  has: if (!SignatureCheckerLib.isValidSignatureNowCalldata(s.validator, digest, s.signature)) {
  says: each batch signature is checked by solady's signature checker against the validator address
  for:
  - evidence-2
- id: ecrecover
  source: '0x77a39def0e8f782755c624651590fd45ae2aed27'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  line: 104
  has: let recovered := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: the ECDSA recovery is called with all remaining gas and its output is the recovered address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allgas
  bytecode: '0x77a39def0e8f782755c624651590fd45ae2aed27'
  has: 6020600160805f60015afa
  says: the call to the recovery precompile is a STATICCALL given all remaining gas (GAS), not a constant
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selector
  selector: '0x77a39def0e8f782755c624651590fd45ae2aed27'
  fn: whitelistBySig(address[],uint256,(address,uint256,bytes)[])
  says: the code behind this address has whitelistBySig, the function the failing transaction calls
  for:
  - what
- id: tx-ok
  tx: '0x857fce7af6063c612991a0df33355c5c3cac9c38a488f1975256f6db8f41a0cf'
  to: '0x3fcd87948cbf46605d6ded0ed56d3daccd9daf9e'
  ok: true
  says: the transaction was sent to this contract and succeeded
  for:
  - evidence-1
  - what
- id: today
  replay: '0x857fce7af6063c612991a0df33355c5c3cac9c38a488f1975256f6db8f41a0cf'
  run: today
  ok: true
  says: replayed under today's rules it succeeds as in its receipt
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip8151
  replay: '0x857fce7af6063c612991a0df33355c5c3cac9c38a488f1975256f6db8f41a0cf'
  run: eip8151
  ok: false
  says: replayed under EIP-8151 with the sender's gas limit it fails
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3fcd8794, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept LOW, PQ-18 (breaks at activation): RequestWhitelist is a whitelist registry behind a 121-byte
    ERC-1967 proxy; anyone can submit a validator-signed batch through whitelistBySig, which checks each signature
    with solady''s SignatureCheckerLib, a GAS STATICCALL to ecrecover for a signer with no code. The cited transaction
    (0x857fce7a..., block 26,435,073) is one such call, succeeds today with 77,275 of a 78,165 limit (890 spare),
    and the study''s replay fails under EIP-8151, where the cold recovery adds 3,100; the code fixes no gas amount,
    so the sender''s limit decides. The fix is to re-estimate the limit of whitelistBySig submissions under EIP-8151;
    the card stays a candidate because no eip8151_more_gas run is recorded (its one open question). Refuter agreed,
    no objections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the call is one whitelistBySig to this proxy, its signer is a validator with no code, and 77,275 used of a 78,165 limit leaves 890 against the 3,100 the cold recovery adds; the study's replay fails under EIP-8151 and no more-gas run exists (open question)"
  claims: "a3cb920b54d987b9581e1b4761c1552cd2ecf66eff5c7bc1aeeafe86d2b695f0"
related: []
---

## What happens

RequestWhitelist records addresses as whitelisted from validator-signed batches; anyone can submit one. A real whitelistBySig call succeeded today and fails when replayed under EIP-8151 at the gas limit its sender gave. The signature check gets all remaining gas, so the sender's limit falls short.

## Evidence

- [This batch](https://etherscan.io/tx/0x857fce7af6063c612991a0df33355c5c3cac9c38a488f1975256f6db8f41a0cf) succeeded today and fails when replayed under EIP-8151 with the gas its sender gave.
- The [contract's code](https://etherscan.io/address/0x77a39def0e8f782755c624651590fd45ae2aed27#code) gives the recovery all remaining gas, not a fixed amount.

## Reviewer notes

### Mechanism

An ERC-1967 proxy here delegates to RequestWhitelist (0x77a39def0e8f782755c624651590fd45ae2aed27). whitelistBySig (selector 0x3bf0530b) is open to any caller and gated on the pause: _verifyBatchQuorum hashes the targets, the deadline and each (validator, nonce) pair, and QuorumSigLib.assertSigValid checks the validator is in the set and the nonce is fresh before calling SignatureCheckerLib.isValidSignatureNowCalldata. For a signer with no code that does staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20) and compares the output with the validator address. Transaction 0x857fce7a... at block 26,435,073 calls whitelistBySig on this proxy with one 65-byte signature naming validator 0x296b6a2946f47a1bb8913a6f4338ef963a95acc4, which is in the set; quorum() is 1 and isPaused() is false. Its gas limit is 78,165 and its receipt used 77,275, leaving 890. Replayed under today's rules it succeeds as in the receipt; under EIP-8151 with the same limit it fails (the engine records a revert at 77,428 gas used, below the limit, so the record does not show which step runs short). The only change on this path is the recovery's price, up to 3,100 more, against 890 of headroom.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount in the code: the only call to the recovery precompile is GAS STATICCALL (6020600160805f60015afa), so the code fixes none and the sender's limit decides.
- Ruled out: code at the signer: 0x296b6a... holds no code at the block, so the ECDSA branch runs; the eip8151_signer_code replay fails earlier because the recovery returns nothing, and is not cited as the gas effect.
- Ruled out: another signed step in the failing transaction: it makes one call, whitelistBySig with one signature, so no other step checks a signature.
- Ruled out: a pause or a short quorum at the block: isPaused() is false and quorum() is 1.
- Ruled out: a migration notice folded in: a signer whose account takes code, including an EIP-7702 delegation, is asked through ERC-1271 instead (the signer_delegated run fails at 49,192 gas). That is a different root issue and is not this card.
- Ruled out: a single lucky transaction: 0x1975761e06d775eccfc5922b455616178f5731551c14498d8623f2109baa806c at block 26,434,910, the same shape, also succeeds today (77,263 gas) and fails under EIP-8151 at its limit; only the first is cited.

### Questions

- No replay of 0x857fce7af6063c612991a0df33355c5c3cac9c38a488f1975256f6db8f41a0cf with more gas (eip8151_more_gas) is recorded in the dossier or the study's results, so that a higher limit makes it succeed rests on the code forwarding all gas to the recovery. Such a run would settle it and give the extra gas this call needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

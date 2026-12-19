---
id: contract-7c087816-rotate-signer-before-migrating
format: 2
title: Fee authority key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signatures stop counting once the fee authority takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c087816dae870f6da06ddde2842c74da9c52944'
  code: bytecode
  code_url: https://etherscan.io/address/0x7c087816dae870f6da06ddde2842c74da9c52944#code
  copies: 1
  admin: '0x2c20e85f03b5166a2e4a1e48165872252f86c2de'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the fee authority with setFeeAuthority before that key's account takes real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x7c087816dae870f6da06ddde2842c74da9c52944'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x7c087816dae870f6da06ddde2842c74da9c52944'
  has: 6003546001600160a01b031603
  says: the recovered address is compared with the address in storage slot 3
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0x7c087816dae870f6da06ddde2842c74da9c52944'
  has: 638a957929146124a157
  says: selector 0x8a957929 dispatches to the setter body
  for:
  - notes
- id: sel
  selector: '0x7c087816dae870f6da06ddde2842c74da9c52944'
  fn: setFeeAuthority(address)
  says: the setFeeAuthority selector is in the code
  for:
  - action
  - evidence-2
  - what
- id: setbody
  bytecode: '0x7c087816dae870f6da06ddde2842c74da9c52944'
  has: 5b5f546001600160a01b03163303611c2e576001600160a01b031680158015612532575b61252357600354816001600160a01b0382167fb0b575c72452060c3cffb1e1a29bed793911ecf5e0d2dbc6349f353ec72a45665f80a36001600160a01b03191617600355
  says: the setter requires the caller to be the address in slot 0 and writes slot 3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7c087816dae870f6da06ddde2842c74da9c52944'
  fn: owner()(address)
  is: '0x2c20e85f03b5166a2e4a1e48165872252f86c2de'
  says: the owner is the Safe at 0x2c20
  for:
  - action
  - justification
  - what
- id: safe
  call: '0x2c20e85f03b5166a2e4a1e48165872252f86c2de'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two owners to sign
  for:
  - what
- id: faslot
  storage: '0x7c087816dae870f6da06ddde2842c74da9c52944'
  slot: '0x3'
  is: '0x0000000000000000000000009f43600e2a2d06a832a00b621d3a11f504b7eb65'
  says: slot 3 holds the fee authority
  for:
  - what
- id: fa
  code: '0x9f43600e2a2d06a832a00b621d3a11f504b7eb65'
  is: empty
  says: the fee authority account has no code at the block
  for:
  - what
- id: erc1
  selector: '0x7c087816dae870f6da06ddde2842c74da9c52944'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 check
  for:
  - what
- id: erc2
  selector: '0x7c087816dae870f6da06ddde2842c74da9c52944'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the contract has no legacy ERC-1271 check
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Fee authority key must be replaced before its account moves to real code. It recovers an ECDSA signature
    and accepts it only from the stored fee authority, an account with no code. The owner, a Safe multisig, replaces
    that key with setFeeAuthority. If that account takes real code, its signatures stop counting; an EIP-7702 delegation
    keeps working. Replace the fee authority with setFeeAuthority before that key''s account takes real code. INFORMATIONAL
    PQ-17 (candidate), kept from the old entry. Refuter unsure, objections kept as the reader''s notes, none a failing
    part: direct-path: the signature gates only about 9 of the contract''s 63 functions; whether the other value-moving
    functions give an unsigned path to the same act is unchecked (code unverified); dormancy: the only transaction
    in 90 days is a Safe configuration call (an event on this contract), not a signed use; the card does not say
    the contract looks dormant and gives no whose.'
related: []
---

## What happens

It recovers an ECDSA signature and accepts it only from the stored fee authority, an account with no code. The owner, a Safe multisig, replaces that key with setFeeAuthority. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [The contract code](https://etherscan.io/address/0x7c087816dae870f6da06ddde2842c74da9c52944#code) compares the recovered signer with the stored fee authority.
- [The same code](https://etherscan.io/address/0x7c087816dae870f6da06ddde2842c74da9c52944#code) lets the owner replace that key with setFeeAuthority.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode. Two places call the ecrecover precompile with all remaining gas (PUSH1 01 GAS STATICCALL). Each rejects a zero result, then compares the recovered address with storage slot 3 and reverts on a mismatch. Slot 3 holds feeAuthority(), 0x9F43..eB65, an account with no code and nonce 0. setFeeAuthority(address) (selector 0x8a957929) requires CALLER == slot 0 (owner(), a Safe 1.4.1, threshold 2) and writes slot 3. No ERC-1271 selector is in the code, so a signer with real code is never asked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: Fixed gas: both recoveries forward all gas, so there is no PQ-14 issue.
- Ruled out: Key state: the fee authority has no code and nonce 0 at the block, so it is an account that has never sent a transaction, presumed live.
- Ruled out: Setter: the owner is a live Safe 1.4.1 with threshold 2; it sent a transaction in block 26124249.
- Ruled out: Other signers: no other recovery site and no other write to slot 3 by the PUSH1 03 SSTORE pattern.

### Questions

- Which functions require the fee signature, and what does it authorize? The code is unverified and its entry-point selectors are not in public databases.
- Is the contract in use? The dossier shows one call in 90 days and no recoveries by this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.

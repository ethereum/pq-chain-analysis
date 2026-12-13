---
id: syrupbar-07b8edf6-signed-shortcut-lost
format: 2
title: SyrupBar delegation by signature stops for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses signed delegation; a direct delegate call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07b8edf68941e39e78325b7830f9b53d9c8e018a'
  name: SyrupBar
  code: verified
  code_url: https://etherscan.io/address/0x07b8edf68941e39e78325b7830f9b53d9c8e018a#code
  copies: 2
  family: 7964fa426590b7afdf47585ee3c762a5
  upgradeable: 'no'
  admin: '0x882a0f0bce7b703dfe06d142a69f4920eb954465'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 684
impact: liveness
action: Tell SYRUP holders whose accounts take real code to delegate by calling delegate from the account, not by
  signature.
evidence_level: source
checks:
- id: sig
  source: '0x07b8edf68941e39e78325b7830f9b53d9c8e018a'
  file: contracts/farm/SyrupBar.sol
  line: 140
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-delegate
  source: '0x07b8edf68941e39e78325b7830f9b53d9c8e018a'
  file: contracts/farm/SyrupBar.sol
  lines:
  - 141
  - 150
  has: return _delegate(signatory, delegatee);
  says: a non-zero recovered signer with the right nonce and unexpired signature delegates its own votes
  for:
  - evidence-1
  - what
- id: direct
  source: '0x07b8edf68941e39e78325b7830f9b53d9c8e018a'
  file: contracts/farm/SyrupBar.sol
  lines:
  - 99
  - 101
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its votes directly, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x07b8edf68941e39e78325b7830f9b53d9c8e018a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no SYRUP is in circulation at the block
  for:
  - what
- id: no-1271
  selector: '0x07b8edf68941e39e78325b7830f9b53d9c8e018a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: owner
  call: '0x882a0f0bce7b703dfe06d142a69f4920eb954465'
  fn: syrup()(address)
  is: '0x07b8edf68941e39e78325b7830f9b53d9c8e018a'
  says: the owner contract names this address as its syrup token
  for:
  - notes
- id: toon
  call: '0x12605027af4a482be2799dd8f38f095aa093ccc4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x07b8edf68941e39e78325b7830f9b53d9c8e018a'
  is: '25694547159377015344784'
  says: the address holds about 25,695 TOON
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-07b8edf6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: SyrupBar delegateBySig checks ECDSA only (line 140), no ERC-1271 path; delegate()
    stays open as a direct call. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover (sig, sig-delegate) and delegate() does the same for the caller (direct)"
  claims: "d81c42478776eb7340cfe6f0eb6d7f0eec51b87a8c115802e2c0a1d41a8e0488"
related: []
---

## What happens

SyrupBar lets a holder delegate its votes either with an ECDSA signature (delegateBySig) or by calling delegate directly. A holder whose account takes real code loses only the signed path; an EIP-7702 delegation keeps working. No SYRUP is in circulation at the block.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x07b8edf68941e39e78325b7830f9b53d9c8e018a#code) recovers the signer with ecrecover and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (SyrupBar.sol, lines 112-151) builds an EIP-712 digest, recovers the signatory with ecrecover (line 140), rejects the zero address, checks and bumps the signatory's nonce and the expiry, then calls _delegate(signatory, delegatee). delegate (lines 99-101) calls _delegate(msg.sender, delegatee), the same act without a signature. Under EIP-8151 ecrecover returns nothing for a signer with real code, so delegateBySig reverts on the zero-address check for that holder while delegate stays open. There is no ERC-1271 path. The contract is not a proxy and has no upgrade path; its owner is a contract (the farm's MasterChef, whose syrup() returns this address), which can mint and burn SYRUP. totalSupply is 0 at the block, so no votes are at stake today; the address holds about 25,695 TOON, which the owner pays out through safeCakeTransfer and which no signature reaches.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the runtime code has no isValidSignature selector, and the source has none.
- Ruled out: a permit: the source and runtime code have no permit function, so delegation is the only signed path.
- Ruled out: a gas limit fixed on the recovery: ecrecover is called from Solidity with all remaining gas (line 140).
- Ruled out: money moved by the signature: delegateBySig only changes the delegate record and vote checkpoints (lines 150, 212-220); the TOON held moves only by the owner's safeCakeTransfer (lines 30-37).
- Ruled out: the path closed for good: delegateBySig has no pause, flag or owner guard; it is open at the block, though with SYRUP supply at 0 a delegation moves no votes until the owner mints.
- Ruled out: copies: the dossier counts 2 addresses with this code but names no other address; the TOON token (0x12605027af4a482be2799dd8f38f095aa093ccc4) has its own delegateBySig and is a separate contract, not this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

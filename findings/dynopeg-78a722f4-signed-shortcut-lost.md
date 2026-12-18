---
id: dynopeg-78a722f4-signed-shortcut-lost
format: 2
title: DynoPEG token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  name: DynoPEG
  code: verified
  code_url: https://etherscan.io/address/0x78a722f431636ddc6042802bec4d6ac1fea9f804#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8c9324d7aaa9f6858948bfe45e7e5c11b2bb0792'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell DynoPEG holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: inherits
  source: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  file: contracts/token/DynoPEGToken.sol
  line: 15
  has: contract DynoPEG is DynoPEGTraits, ERC20, Ownable, IStartableToken {
  says: the token inherits Solady's ERC20 with its permit
  for:
  - what
- id: recover
  source: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  file: ../npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile on the EIP-712 permit digest
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  file: ../npm/solady@0.1.26/src/tokens/ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts with InvalidPermit unless the recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  file: ../npm/solady@0.1.26/src/tokens/ERC20.sol
  lines:
  - 462
  - 463
  has: sstore(keccak256(0x2c, 0x34), value)
  says: after the check permit stores the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  file: ../npm/solady@0.1.26/src/tokens/ERC20.sol
  lines:
  - 202
  - 203
  has: mstore(0x00, caller())
  says: approve stores the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply-src
  source: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  file: contracts/token/DynoPEGToken.sol
  line: 30
  has: _mint(owner_, INITIAL_SUPPLY);
  says: the constructor mints the initial supply
  for:
  - evidence-3
- id: selector-approve
  selector: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  fn: approve(address,uint256)
  says: approve is in the runtime code
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: supply
  call: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: 10,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
- id: deadline
  source: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  file: ../npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 415
  has: if gt(timestamp(), deadline) {
  says: the first guard of permit is the deadline the signer chose
  for:
  - what
- id: permit-open
  source: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  file: ../npm/solady@0.1.26/src/tokens/ERC20.sol
  lines:
  - 389
  - 397
  has: ) public virtual {
  says: 'permit is public with no modifier: no pause, role or owner switch gates it'
  for:
  - what
- id: selector-permit
  selector: '0x78a722f431636ddc6042802bec4d6ac1fea9f804'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-78a722f4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): DynoPEG''s Solady permit checks ECDSA only
    against the named holder; approve does the same directly. Live (only the deadline, the holder''s nonce and the
    fixed Permit2 rule), with a supply of 10,000 tokens. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DynoPEG overrides neither permit nor approve; Solady ERC20.sol 389-463 checks ecrecover == owner with no 1271, guards are deadline/nonce/Permit2 only; approve 186-209 sets caller's allowance"
  claims: "79fb68155a8f1fc1dd5663ee42ad0966357afa2047fa753bbc3fd16275cced39"
related: []
---

## What happens

This token lets a holder set an allowance with a signed permit, recovered with ECDSA and checked against the holder named in the call; nothing pauses permit. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve sets the same allowance directly.

## Evidence

- [permit](https://etherscan.io/address/0x78a722f431636ddc6042802bec4d6ac1fea9f804#code) calls the ecrecover precompile and reverts unless the result is the holder named in the call.
- [approve](https://etherscan.io/address/0x78a722f431636ddc6042802bec4d6ac1fea9f804#code) sets the caller's own allowance with no signature.
- [The token](https://etherscan.io/address/0x78a722f431636ddc6042802bec4d6ac1fea9f804#code) has 10,000 tokens in supply at the block, the amount its constructor mints.

## Reviewer notes

### Mechanism

DynoPEG (DynoPEGToken.sol line 15) inherits Solady's ERC20. permit (ERC20.sol lines 389-469) reverts past the deadline (415), builds the EIP-712 digest with the holder's nonce, calls the ecrecover precompile with all gas (448) and reverts with InvalidPermit unless the result equals the owner argument (454); it then bumps the nonce and stores the allowance (459-463). The only guards are the caller-chosen deadline, the per-holder nonce and a fixed rule for the Permit2 spender (398-406); no flag, pause or owner setting sits on the path, and permit does not run the transfer hook that depends on the pool. approve (186-209) stores the same allowance for caller() with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit compares the recovered address only (line 454), and neither isValidSignature selector is in the runtime code.
- Ruled out: a dormant or closed path: permit is public with no modifier, its guards are the signer's deadline (line 415), the holder's nonce and a fixed Permit2 rule; it does not run the pool-dependent transfer hook.
- Ruled out: an owner switch over permit: the owner's DynoPEG functions are setHook, setImageParamsProvider and setRandomSeedProvider (lines 64-82), none on the permit path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

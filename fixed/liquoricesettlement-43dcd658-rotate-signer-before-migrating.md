---
id: liquoricesettlement-43dcd658-rotate-signer-before-migrating
format: 2
title: Liquorice settlement's own signature check refuses makers with real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a maker moves its account to real code; the allowlist has a function to add another
  maker key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43dcd6586e6209ee7235a21bdc4aa301e5bc44e8'
  name: LiquoriceSettlement
  project: liquorice
  code: verified
  code_url: https://etherscan.io/address/0x43dcd6586e6209ee7235a21bdc4aa301e5bc44e8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2216
impact: liveness
action: Add a new ECDSA maker key with addMaker before a maker's account moves to real code.
evidence_level: source
checks:
- id: valid
  source: '0x43dcd6586e6209ee7235a21bdc4aa301e5bc44e8'
  file: src/contracts/settlement/LiquoriceSettlement.sol
  lines:
  - 222
  - 232
  has: if (AUTHENTICATOR.isMaker(recoveredSigner)) {
  says: isValidSignature returns the magic value only when the recovered address is a maker
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x43dcd6586e6209ee7235a21bdc4aa301e5bc44e8'
  file: src/contracts/settlement/Signing.sol
  line: 215
  has: address signer = ECDSA.recover(_hash, _signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x43dcd6586e6209ee7235a21bdc4aa301e5bc44e8'
  file: src/contracts/settlement/Signing.sol
  lines:
  - 194
  - 197
  has: IERC1271(_validationAddress).isValidSignature(_hash, _signature.signatureBytes) != _EIP1271_MAGICVALUE
  says: validateSignature can ask the named address by ERC-1271
  for:
  - evidence-2
  - what
- id: maker
  source: '0x43dcd6586e6209ee7235a21bdc4aa301e5bc44e8'
  file: src/contracts/settlement/Signing.sol
  line: 235
  has: validateSignature(_signer, orderHash, _makerSignature);
  says: the maker's order signature goes through validateSignature
  for:
  - evidence-2
  - what
- id: auth
  call: '0x43dcd6586e6209ee7235a21bdc4aa301e5bc44e8'
  fn: AUTHENTICATOR()(address)
  is: '0x017A3294c8Ea3710D0BD2ef5e8de8288c26585Dd'
  says: the authenticator that keeps the maker allowlist
  for:
  - what
- id: addmaker
  selector: '0x017a3294c8ea3710d0bd2ef5e8de8288c26585dd'
  fn: addMaker(address)
  says: the authenticator has addMaker(address)
  for:
  - action
  - justification
- id: acl
  call: '0x017a3294c8ea3710d0bd2ef5e8de8288c26585dd'
  data: '0x6f35d2d2'
  is: '0x0000000000000000000000009d0d9a3a7cbb489af8d4ae97e6b481229ed2c42b'
  says: the authenticator's role checks go to the ACL manager 0x9d0d9a3a...
  for:
  - action
- id: ismaker
  call: '0x017a3294c8ea3710d0bd2ef5e8de8288c26585dd'
  fn: isMaker(address)(bool)
  args:
  - '0x3ededaa6eea9c17e1a01b2a824e9bcaa102b7ad1'
  is: true
  says: the maker seen in real trades is on the allowlist
  for:
  - notes
- id: makercode
  code: '0x3ededaa6eea9c17e1a01b2a824e9bcaa102b7ad1'
  is: empty
  says: that maker has no code at the block
  for:
  - notes
- id: team
  source: '0x43dcd6586e6209ee7235a21bdc4aa301e5bc44e8'
  file: src/contracts/settlement/Signing.sol
  line: 13
  has: Liquorice settlement
  says: the verified source names Liquorice
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-43dcd658, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LiquoriceSettlement (verified): its own isValidSignature accepts only an ECDSA signature from
    an allowlisted maker, with no ERC-1271 fallback; its trade functions let the maker choose ERC-1271, and the
    replayed trade passes under EIP-8151 and with a 7702 delegation, failing only with real code at the maker. Re-rated
    LOW to INFORMATIONAL, PQ-17 (migration notice): a maker moving to real code stops counting in isValidSignature
    only. addMaker needs the manager role, held by a live 2-of-3 Safe (0xadb0c800...) that added the trading maker
    0x3ededaa6 (no code). Which contracts call the settlement''s isValidSignature is open. No ETH, not a proxy.
    Refuter agrees; no corrections (the manager-role holder it read answers the author''s open question).'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok; claims match the source or bytecode and node reads; replays, where cited, from the study record"
  claims: "42dad9fda76ea00defe4b6be2ac4babda5f22f73d7d11af0e3743fefa4d2870a"
related: []
---

## What happens

Liquorice's settlement answers ERC-1271 for itself: it accepts a signature only if ECDSA recovers a maker on its allowlist. A maker that moves its account to real code stops counting there; an EIP-7702 delegation keeps working. Its trade functions also ask a maker by ERC-1271.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x43dcd6586e6209ee7235a21bdc4aa301e5bc44e8#code) recovers the signer with ECDSA and returns the magic value only if the authenticator lists it as a maker.
- [validateSignature](https://etherscan.io/address/0x43dcd6586e6209ee7235a21bdc4aa301e5bc44e8#code) takes EIP-712, eth_sign or an ERC-1271 call to the maker, so trades go on for a maker whose code answers ERC-1271.

## Reviewer notes

### Mechanism

isValidSignature (LiquoriceSettlement.sol, lines 222-232) calls recoverSignature (Signing.sol 211-218, OpenZeppelin ECDSA.recover, all gas forwarded) and returns the ERC-1271 magic value only when AUTHENTICATOR.isMaker(recovered) is true; there is no ERC-1271 or code-size branch for a maker with code. The authenticator (immutable 0x017a3294..., read at the block) keeps the maker allowlist; its bytecode has addMaker (0xd4ec1fc2) and removeMaker, each gated by a call to the ACL manager 0x9d0d9a3a... (isManagerRole, 0x85e51c14) with the caller. The maker seen in real trades, 0x3ededaa6..., is listed as a maker and has no code at the block. The trade paths settle/settleWithPermitsSignatures/settleSingle* check the maker named in the call through validateSignature (Signing.sol 180-201), which offers an ERC-1271 call to that address, so they are not lost for a maker whose new code answers ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the trade paths: validateSignature accepts signature type EIP1271 for the same maker address (Signing.sol 194-197); the signer-code replay of 0x5e23e68b... reverts only because its calldata carries an EIP-712 signature, so it is not cited.
- Ruled out: a break with nobody migrating: the replay of 0x5e23e68b... under EIP-8151 alone succeeds, and the recovery goes through Solidity's ecrecover with all gas forwarded (no fixed gas).
- Ruled out: the taker side: a taker signs by ECDSA or ERC-1271, or in settleSingle calls directly as effectiveTrader (Signing.sol 237-241, 258-262).

### Questions

- Who holds the manager role in the ACL manager 0x9d0d9a3a7cbb489af8d4ae97e6b481229ed2c42b at block 26,438,999 (RoleGranted/RoleRevoked logs), so that addMaker can still be called? None of the trade sender 0xb88842d3..., the solver 0xec4fb7e7... or the maker 0x3ededaa6... holds it.
- Which contracts ask this settlement's own isValidSignature, and for what? Its own source never calls it, and the traced window shows only recoveries made in the trade path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

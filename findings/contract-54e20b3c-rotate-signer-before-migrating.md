---
id: contract-54e20b3c-rotate-signer-before-migrating
format: 2
title: HalfHiding whitelist signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Whitelist mints stop if the signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  code: bytecode
  code_url: https://etherscan.io/address/0x54e20b3c0b7c48de0dd0a483380572e45741f9b4#code
  proxy_of: '0x3633c0c4cc78f0ab25f763e62120d2cb5bd29069'
  copies: 1
  upgradeable: 'yes'
  admin: '0x91de1ca7a4b2bd66cbd67c72e4a80e4763e7533d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the whitelist signer through the owner's signer setter before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: root-slot
  storage: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  slot: '0x9d'
  is: '0x6b4e703052964d4399c1762285dc3fa355ce759b'
  says: the stored whitelist signer is 0x6b4e...759b
  for:
  - evidence-1
- id: root-call
  call: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  fn: root()(address)
  is: '0x6b4e703052964d4399c1762285dc3fa355ce759b'
  says: root() returns the stored signer
  for:
  - notes
- id: root-eoa
  code: '0x6b4e703052964d4399c1762285dc3fa355ce759b'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: status-now
  call: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  fn: status()(uint8)
  is: 0
  says: the sale phase is 0 at the block
  for:
  - evidence-2
  - what
- id: wl-closed
  call: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xe469c3440000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041fe7bab1dfc1e9fccb1221ca1a41d847df6e8dc12c39baa77cbd5ea894a2914bf35c9fb87b629663220119c4928368e3a9ecc345081df0cfe92c46364b773047d1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: It's not on sale yet.
  says: at the block a whitelist mint reverts because the sale is not open
  for:
  - evidence-2
  - what
- id: wl-badsig
  call: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xe469c3440000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041fe7bab1dfc1e9fccb1221ca1a41d847df6e8dc12c39baa77cbd5ea894a2914bf35c9fb87b629663220119c4928368e3a9ecc345081df0cfe92c46364b773047d1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000097': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Whitelist Mint validation failed
  says: with the whitelist phase open, a signature by a key other than the stored signer is rejected
  for:
  - evidence-1
  - justification
  - what
- id: wl-goodsig
  call: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xe469c3440000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041fe7bab1dfc1e9fccb1221ca1a41d847df6e8dc12c39baa77cbd5ea894a2914bf35c9fb87b629663220119c4928368e3a9ecc345081df0cfe92c46364b773047d1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000097': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x000000000000000000000000000000000000000000000000000000000000009d': '0x000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c'
  reverts_with: Value is not enough.
  says: with the stored signer set to the signing test key, the same mint passes the signature check and stops only
    at payment
  for:
  - evidence-1
  - justification
  - what
- id: recover-site
  bytecode: '0x3633c0c4cc78f0ab25f763e62120d2cb5bd29069'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code recovers signatures with a STATICCALL to the ecrecover precompile forwarding all gas
  for:
  - what
- id: fail-string
  bytecode: '0x3633c0c4cc78f0ab25f763e62120d2cb5bd29069'
  has: 57686974656c697374204d696e742076616c69646174696f6e206661696c6564
  says: the code holds the revert reason Whitelist Mint validation failed
  for:
  - evidence-1
- id: setroot-write
  bytecode: '0x3633c0c4cc78f0ab25f763e62120d2cb5bd29069'
  has: 6065546001600160a01b0316331461076f5760405162461bcd60e51b815260040161076690613181565b60405180910390fd5b609d80546001600160a01b0319166001600160a01b0392909216919091179055
  says: function 0x003ba1ed requires the caller to be the owner (slot 0x65) and writes the new address into the
    signer slot 0x9d
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  fn: owner()(address)
  is: '0xe2ba8bad86c3c4330368b9cd17f3ae831bfb6654'
  says: the owner is 0xe2ba...6654
  for:
  - notes
- id: setroot-owner
  call: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  from: '0xe2ba8bad86c3c4330368b9cd17f3ae831bfb6654'
  data: '0x003ba1ed0000000000000000000000002222222222222222222222222222222222222222'
  is: 0x
  says: the owner can call the signer setter at the block
  for:
  - action
  - evidence-2
  - justification
- id: setroot-other
  call: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x003ba1ed0000000000000000000000002222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused by the signer setter
  for:
  - action
  - evidence-2
- id: status-owner
  call: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  from: '0xe2ba8bad86c3c4330368b9cd17f3ae831bfb6654'
  data: '0x2e49d78b0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner can set the sale phase to the whitelist phase at the block
  for:
  - what
- id: owner-eoa
  code: '0xe2ba8bad86c3c4330368b9cd17f3ae831bfb6654'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: supply
  call: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  fn: totalSupply()(uint256)
  is: 6006
  says: 6,006 tokens are minted
  for:
  - notes
- id: max
  call: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  fn: MAX_SUPPLY()(uint256)
  is: 7777
  says: the cap is 7,777
  for:
  - notes
- id: name-call
  call: '0x54e20b3c0b7c48de0dd0a483380572e45741f9b4'
  fn: name()(string)
  is: HalfHiding
  says: the token's on-chain name is HalfHiding
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-54e20b3c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HalfHiding NFT proxy (unverified implementation 0x3633c0c4, judged from bytecode): its whitelist
    mint (phase 1, reopenable by the owner) requires a 65-byte ECDSA signature over the buyer''s address recovered
    with all-gas ecrecover and compared with the stored signer root() in slot 0x9d; no ERC-1271 path. A signer whose
    account takes real code breaks that mint while the phase is open: a migration notice, PQ-17, INFORMATIONAL (the
    study''s LOW re-rated), liveness. Fix: the owner (codeless EOA, live at the block) replaces the signer with
    the owner-only setter 0x003ba1ed before that account moves to code. Refuter agreed on every part; no corrections.
    The implementation row was removed earlier as not in use.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: wl-goodsig proves the mint compares the recovered address with slot 0x9d, the owner-only setter writes it and works at the block, the sale reopens, and no ERC-1271 path exists; INFORMATIONAL matches the migration-notice rule."
  claims: "b0d19fd871d2b041f62fd6f91036061778c88ba9190cc5f3664e232f1f3afd47"
related: []
---

## What happens

The HalfHiding NFT's whitelist mint needs the buyer's address signed by a stored signer key. The whitelist sale is closed at this block; the owner can reopen it. If the signer's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0x3633c0c4cc78f0ab25f763e62120d2cb5bd29069#code) rejects a whitelist mint with "Whitelist Mint validation failed" unless the signature recovers the stored signer.
- An owner-only function of the [token](https://etherscan.io/address/0x54e20b3c0b7c48de0dd0a483380572e45741f9b4#code) replaces the stored signer; the whitelist sale is closed at this block.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x3633c0c4. Function 0xe469c344(address,bytes,uint256) reverts with "It's not on sale yet." unless the sale phase (low byte of slot 0x97, read by status()) is 1, then recovers a 65-byte signature over keccak256 of the buyer's address with the ecrecover precompile (STATICCALL forwarding all gas) and reverts with "Whitelist Mint validation failed" unless it equals root() (slot 0x9d, 0x6b4e...759b). Simulated with slot 0x9d set to a test key and phase 1, a mint signed by that key passes the signature check and stops at "Value is not enough."; with the real root it fails validation. Function 0x003ba1ed(address) checks msg.sender against owner (slot 0x65) and writes slot 0x9d; 0x2e49d78b(uint256) sets the phase, owner only. Both succeed from the owner 0xe2ba...6654 and revert for others. Phase 2 is a public mint without signature, and the owner also mints without one (devMint).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the only STATICCALL in the code is the ecrecover call; the recovered address is compared with root() directly.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS STATICCALL), so EIP-8151's new price breaks nothing by itself.
- Ruled out: the sale being closed for good: status() is 0 at the block, but the owner (an EOA with no code, presumed live) can set it again; 6,006 of 7,777 tokens are minted.
- Ruled out: the implementation 0x3633c0c4 alone: its row was removed as not in use; this proxy holds the state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

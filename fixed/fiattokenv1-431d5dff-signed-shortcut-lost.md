---
id: fiattokenv1-431d5dff-signed-shortcut-lost
format: 2
title: JPYC holders lose signed transfers and permit once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses signed transfers; direct transfer and approve
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x431d5dff03120afa4bdf332c61a6e1766ef37bdb'
  name: FiatTokenV1
  code: verified
  code_url: https://etherscan.io/address/0xf2fab05f26dc8da5a3f24d015fb043db7a8751cf#code
  proxy_of: '0xf2fab05f26dc8da5a3f24d015fb043db7a8751cf'
  copies: 6
  family: cbd31b67ae680004ff99be078b5cac9e
  upgradeable: 'yes'
  admin: '0x31735b5db5850f66082cc0f1a61ca1a8e07a60a5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 863
impact: liveness
action: Before moving your account to real code, switch to direct transfer and approve calls; your signatures stop
  counting after the move.
evidence_level: source
checks:
- id: twa-recover
  source: '0xf2fab05f26dc8da5a3f24d015fb043db7a8751cf'
  file: contracts/v1/EIP3009.sol
  lines:
  - 122
  - 125
  has: EIP712.recover(_domainSeparatorV4(), v, r, s, data) == from,
  says: transferWithAuthorization reverts unless the recovered signer is the payer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twa-transfer
  source: '0xf2fab05f26dc8da5a3f24d015fb043db7a8751cf'
  file: contracts/v1/EIP3009.sol
  line: 128
  has: _transfer(from, to, value);
  says: a valid authorization moves the payer's own tokens
  for:
  - what
  - whose
- id: permit-recover
  source: '0xf2fab05f26dc8da5a3f24d015fb043db7a8751cf'
  file: contracts/v1/EIP2612.sol
  lines:
  - 90
  - 95
  has: EIP712.recover(_domainSeparatorV4(), v, r, s, data) == owner,
  says: permit reverts unless the recovered signer is the owner, then sets the owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0xf2fab05f26dc8da5a3f24d015fb043db7a8751cf'
  file: contracts/util/ECRecover.sol
  line: 75
  has: address signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: transfer
  source: '0xf2fab05f26dc8da5a3f24d015fb043db7a8751cf'
  file: contracts/v1/FiatTokenV1.sol
  line: 323
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xf2fab05f26dc8da5a3f24d015fb043db7a8751cf'
  file: contracts/v1/FiatTokenV1.sol
  line: 259
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0x431d5dff03120afa4bdf332c61a6e1766ef37bdb'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-431d5dff, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. JPYC''s FiatTokenV1 implementation recovers permit
    and ERC-3009 authorisation signers with ECDSA and has no ERC-1271 branch; the replay passes under EIP-8151 alone
    and fails only with code at the signer, while direct transfer and approve need no signature. It breaks only
    if a holder moves its own account to code, so the old LOW becomes an INFORMATIONAL migration notice; the refuter
    agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: signed transferWithAuthorization/permit require EIP712.recover==from/owner with no ERC-1271 branch, while transfer/approve act for msg.sender; paused() false at block"
  claims: "fedded26b0fc608dd005bbd113d53fd5c29525c94ea1535b1976c59492cb6b14"
related: []
---

## What happens

JPY Coin lets a holder move tokens or approve a spender with a signature checked with ECDSA against that holder. A holder whose account takes real code loses these signed paths; an EIP-7702 delegation keeps working, and direct transfer and approve stay open.

## Evidence

- [transferWithAuthorization and permit](https://etherscan.io/address/0xf2fab05f26dc8da5a3f24d015fb043db7a8751cf#code) recover the signer with ECDSA and revert unless it is the holder.
- [transfer and approve](https://etherscan.io/address/0xf2fab05f26dc8da5a3f24d015fb043db7a8751cf#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to FiatTokenV1 at 0xf2fa...51cf (slot read at the block). transferWithAuthorization and receiveWithAuthorization (EIP3009.sol lines 100-175) rebuild the EIP-712 hash, recover the signer through EIP712.recover and ECRecover.recover (ecrecover, ECRecover.sol line 75), require it to equal `from` (lines 122-125, 168-171), then move from's tokens. cancelAuthorization (lines 185-206) checks the same way. permit (EIP2612.sol lines 71-96) requires the recovered signer to equal owner and sets owner's allowance. There is no ERC-1271 branch. transfer (FiatTokenV1.sol lines 315-325) and approve (lines 251-261) act for msg.sender with no signature. At the block paused() is false and the owner, who can upgrade through UUPS, is 0x3173...60a5.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: none in the implementation's source (no isValidSignature).
- Ruled out: a closed path: paused() is false at the block, so the signed functions are open.
- Ruled out: the family replay 0x6fbfa4f5... (reverts with real code at the signer): not cited; it goes through a router (0xa243...cc96) and I could not read whether other steps check the same signer, and nothing breaks with nobody migrating (its eip8151 run succeeds).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

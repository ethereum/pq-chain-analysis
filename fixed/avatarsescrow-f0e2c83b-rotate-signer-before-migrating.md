---
id: avatarsescrow-f0e2c83b-rotate-signer-before-migrating
format: 2
title: Avatars escrow signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer key moves to real code; the owner can then replace it with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0e2c83bd68ae79900ab9892ac77c9311b278117'
  name: AvatarsEscrow
  code: verified
  code_url: https://etherscan.io/address/0xf0e2c83bd68ae79900ab9892ac77c9311b278117#code
  copies: 1
  admin: '0x156fb9db6cb952daaebbf080974022271988868f'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Replace the signer with setSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: initial
  source: '0xf0e2c83bd68ae79900ab9892ac77c9311b278117'
  file: contracts/AvatarsEscrow.sol
  lines:
  - 110
  - 115
  has: _verifySignerSignature(
  says: a first stake requires a valid signer signature
  for:
  - what
- id: verify
  source: '0xf0e2c83bd68ae79900ab9892ac77c9311b278117'
  file: contracts/AvatarsEscrow.sol
  lines:
  - 322
  - 323
  has: recover(_signature) == AvatarsEscrowStorage.layout().signer
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xf0e2c83bd68ae79900ab9892ac77c9311b278117'
  file: contracts/AvatarsEscrow.sol
  line: 65
  has: function setSigner(address _signer) external onlyOwner
  says: the owner can replace the signer
  for:
  - action
  - justification
  - what
- id: unstake
  source: '0xf0e2c83bd68ae79900ab9892ac77c9311b278117'
  file: contracts/AvatarsEscrow.sol
  line: 213
  has: function unstake(
  says: unstake checks the staker, not a signature (lines 213-234)
  for:
  - what
- id: claim
  source: '0xf0e2c83bd68ae79900ab9892ac77c9311b278117'
  file: contracts/AvatarsEscrow.sol
  line: 257
  has: function claim(
  says: claim checks no signature (lines 257-263)
  for:
  - what
- id: owner
  call: '0xf0e2c83bd68ae79900ab9892ac77c9311b278117'
  fn: owner()(address)
  is: '0x156fb9dB6Cb952DaAebBF080974022271988868F'
  says: the owner is this address
  for:
  - action
  - justification
  - what
- id: ownereoa
  code: '0x156fb9db6cb952daaebbf080974022271988868f'
  is: empty
  says: the owner has no code, so it can call setSigner
  for:
  - action
  - justification
  - what
- id: signerslot
  storage: '0xf0e2c83bd68ae79900ab9892ac77c9311b278117'
  slot: '0xbae811979e977556ab990fceef6abee72bd3547b44420fd648f4e3b87a159cd8'
  is: '0x0000000000000000000000001ec833adde9e39cd6778c5244a1f7bfcebbf38bd'
  says: the stored signer is 0x1ec8...38bd
  for:
  - evidence-1
  - what
  - whose
- id: nft
  call: '0x05745e72fb8b4a9b51118a168d956760e4a36444'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf0e2c83bd68ae79900ab9892ac77c9311b278117'
  is: '4677'
  says: the escrow holds 4,677 Avatars NFTs
  for:
  - what
  - whose
- id: topia
  call: '0xccccb68e1a848cbdb5b60a974e07aae143ed40c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf0e2c83bd68ae79900ab9892ac77c9311b278117'
  is: '1898115179394266507328799'
  says: the escrow holds reward tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f0e2c83b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Avatars escrow signer must be replaced before its account takes real code. PQ-17 INFORMATIONAL
    (a migration notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: initialStake requires _verifySignerSignature (AvatarsEscrow.sol:110-115, 322-323) against the stored signer; setSigner (line 65, onlyOwner EOA) replaces it; unstake/claim need no signature."
  claims: "1b750778dba56ad6954c3965d0ccf2bc4727254886152f6dd71f71a1a7317500"
related: []
---

## What happens

AvatarsEscrow holds staked Avatars NFTs; a first stake needs an ECDSA signature from a stored signer key. If that key's account takes real code, first stakes fail until the owner sets a new signer; an EIP-7702 delegation keeps working. Unstaking and claiming need no signature.

## Evidence

- [_verifySignerSignature](https://etherscan.io/address/0xf0e2c83bd68ae79900ab9892ac77c9311b278117#code) recovers the signature with ECDSA and compares it with the stored signer.

## Reviewer notes

### Mechanism

initialStake (lines 94-115) requires _verifySignerSignature over the token ids, weights, sender and expiry; that function (lines 322-324) recovers the signature and compares it with the signer in storage slot keccak(slot.avatars.escrow)+15007, which holds 0x1ec8...38bd, a key with no code at the block. setSigner (line 65) replaces it, onlyOwner. The owner is 0x156f...868f, an account with no code. stake, unstake and claim do not check the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: _verifySignerSignature has no path for a signer with code (lines 322-324).
- Ruled out: Direct path: initialStake has none, but setWeight (owner) plus stake (line 143, no signature) lets already-weighted tokens be staked; first stakes of unweighted tokens need the signature or the owner.
- Ruled out: Funds: unstake (line 213) and claim (line 257) use no signature, so staked NFTs and rewards stay withdrawable. The owner can also add upgrades by selector with setUpgrade (delegatecall).
- Ruled out: Sender gas limits: no fixed gas amount; no replay relevant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

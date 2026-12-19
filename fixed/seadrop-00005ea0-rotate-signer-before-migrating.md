---
id: seadrop-00005ea0-rotate-signer-before-migrating
format: 2
title: SeaDrop signed mints stop for a drop whose signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a drop's signer moves its own account to real code; the drop's contract can set another
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00005ea00ac477b1030ce78506496e8c2de24bf5'
  name: SeaDrop
  code: verified
  code_url: https://etherscan.io/address/0x00005ea00ac477b1030ce78506496e8c2de24bf5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 57
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have each drop's NFT contract set a new signer with updateSignedMintValidationParams before its signer's
  account takes real code.
evidence_level: source
checks:
- id: c1
  source: '0x00005ea00ac477b1030ce78506496e8c2de24bf5'
  file: src/SeaDrop.sol
  line: 402
  has: address recoveredAddress = digest.recover(signature);
  says: mintSigned recovers the signer address from the digest with ECDSA.
  for:
  - evidence-1
  - justification
  - what
- id: c3
  source: '0x00005ea00ac477b1030ce78506496e8c2de24bf5'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin ECDSA recovery uses ecrecover.
  for:
  - what
- id: v-signer
  source: '0x00005ea00ac477b1030ce78506496e8c2de24bf5'
  file: src/SeaDrop.sol
  has: if (signedMintValidationParams.maxMaxTotalMintableByWallet == 0) {
  line: 434
  says: A signer without stored validation params is rejected.
  for:
  - evidence-1
  - justification
  - what
- id: upd
  source: '0x00005ea00ac477b1030ce78506496e8c2de24bf5'
  file: src/SeaDrop.sol
  line: 1206
  has: function updateSignedMintValidationParams(
  says: parameters per signer are updated here
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-token
  source: '0x00005ea00ac477b1030ce78506496e8c2de24bf5'
  file: src/SeaDrop.sol
  line: 160
  has: modifier onlyINonFungibleSeaDropToken() virtual {
  says: only NFT drop contracts may call the updater
  for:
  - action
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00005ea00ac477b1030ce78506496e8c2de24bf5'
  is: '43000000'
  says: SeaDrop holds 43 USDT
  for:
  - what
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00005ea00ac477b1030ce78506496e8c2de24bf5'
  is: '8000000000000000'
  says: SeaDrop holds 0.008 WETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OpenSea SeaDrop: drops can require a signed mint from a drop''s stored signer (ECDSA); the drop''s
    owner can replace signers before a signer''s account takes real code. INFORMATIONAL PQ-17, candidate. The 43
    USDT and 0.008 WETH held are stray user transfers (whose users; SeaDrop has no token withdraw). The refuter
    was unsure only because no specific drop signer is named (that needs SignedMintValidationParamsUpdated logs),
    which the card leaves as an open question.'
related: []
---

## What happens

SeaDrop's mintSigned goes ahead only when ECDSA recovers a signer the NFT contract stored parameters for. If that signer's account takes real code, mints stop for that drop; an EIP-7702 delegation keeps working. SeaDrop holds 43 USDT and 0.008 WETH in stray transfers.

## Evidence

- [mintSigned](https://etherscan.io/address/0x00005ea00ac477b1030ce78506496e8c2de24bf5#code) recovers the signer with ECDSA and rejects one with no stored parameters; NFT contracts update signers.

## Reviewer notes

### Mechanism

mintSigned builds the EIP-712 digest of the mint and recovers the signer (SeaDrop.sol line 402, OpenZeppelin ECDSA over ecrecover). It loads the NFT contract's SignedMintValidationParams for that signer and reverts if none are stored (line 434). updateSignedMintValidationParams (line 1206) stores or clears parameters per signer and is callable only by an INonFungibleSeaDropToken contract (modifier line 160), i.e. through each drop's own owner functions. Under EIP-8151 a signer with real code no longer recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mintSigned compares the ECDSA recovery only.
- Ruled out: a gas row on this address: its failing replay was sent to another contract (separate row).
- Ruled out: quantum forgery of the signer key: the first-study card on this address.

### Questions

- Which signer each live drop's NFT contract has stored, and whether it has code: reading SignedMintValidationParamsUpdated logs per drop is needed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

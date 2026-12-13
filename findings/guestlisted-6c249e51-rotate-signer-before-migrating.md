---
id: guestlisted-6c249e51-rotate-signer-before-migrating
format: 2
title: Guestlisted allowlist mint stops if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the allowlist signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c249e51a0021f0d05932bf94ad225cb1f21445c'
  name: Guestlisted
  code: verified
  code_url: https://etherscan.io/address/0x6c249e51a0021f0d05932bf94ad225cb1f21445c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf88d946ef18b54ed35558ba5d03f737e40fcd39'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the allowlist signer with updateWhitelistSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6c249e51a0021f0d05932bf94ad225cb1f21445c'
  file: Guestlisted.sol
  line: 1872
  has: address recoveredSigner = keccak256(abi.encodePacked(_msgSender())).toEthSignedMessageHash().recover(signature);
  says: mint recovers the signer of the caller's address with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x6c249e51a0021f0d05932bf94ad225cb1f21445c'
  file: Guestlisted.sol
  line: 1873
  has: require(recoveredSigner == mintConfig.whitelistSigner, "Your wallet is not whitelisted.");
  says: the recovered address must equal the stored whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: remaining
  source: '0x6c249e51a0021f0d05932bf94ad225cb1f21445c'
  file: Guestlisted.sol
  line: 1863
  has: require(mintConfig.remaining >= _nbTokens
  says: a mint needs remaining tokens
  for:
  - what
- id: setsigner
  source: '0x6c249e51a0021f0d05932bf94ad225cb1f21445c'
  file: Guestlisted.sol
  lines:
  - 2032
  - 2033
  has: mintConfig.whitelistSigner = _whitelistSigner;
  says: the owner replaces the allowlist signer
  for:
  - action
  - evidence-2
  - justification
- id: reopen
  source: '0x6c249e51a0021f0d05932bf94ad225cb1f21445c'
  file: Guestlisted.sol
  lines:
  - 2068
  - 2069
  has: mintConfig = _mintConfig;
  says: the owner rewrites the whole mint config, remaining and signer included
  for:
  - evidence-2
  - what
- id: config
  storage: '0x6c249e51a0021f0d05932bf94ad225cb1f21445c'
  slot: 24
  is: '0x0000000000000000c2eaf51df56aff4ce35e3b856093028700319ebf01000101'
  says: mint active, random, allowlist on, signer 0xc2eaf51d...9ebf
  for:
  - what
- id: remainingzero
  storage: '0x6c249e51a0021f0d05932bf94ad225cb1f21445c'
  slot: 19
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'mintConfig.remaining is 0: sold out'
  for:
  - what
- id: owner
  call: '0x6c249e51a0021f0d05932bf94ad225cb1f21445c'
  fn: owner()(address)
  is: '0xaf88d946ef18b54ed35558ba5d03f737e40fcd39'
  says: the owner who can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  nonce: '0xaf88d946ef18b54ed35558ba5d03f737e40fcd39'
  min: 74
  says: the owner is an account that has sent 74 transactions
  for:
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0xc2eaf51df56aff4ce35e3b856093028700319ebf'
  is: empty
  says: the allowlist signer has no code today
  for:
  - notes
- id: minttx
  tx: '0x7332ee5627a8c5e239b7cc7ee6e8d699f0125c1c52b2c134651ac6a4fd715f4d'
  to: '0x6c249e51a0021f0d05932bf94ad225cb1f21445c'
  ok: true
  says: a successful mint(uint256,bytes) call in block 14,476,197
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c249e51, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Guestlisted: allowlist mints need an ECDSA signature from one stored signer, no ERC-1271 path;
    sold out at the block (remaining 0) but the owner, a live account, can reopen with updateMintConfig and replace
    the signer with updateWhitelistSigner. A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL
    (PQ-17). Refuter agreed. Reader''s correction before the refuter: confirmed with whose empty, so it stays a
    candidate with whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c19070f99c8d3cabedc4a69d2d42fe6e548ffbb753b45eeb6ca47ee4e7f13d7b"
related: []
---

## What happens

This NFT's mint accepts a minter only with an ECDSA signature of its address by one stored allowlist signer. If that signer's account takes real code, allowlist mints fail; an EIP-7702 delegation keeps working. Today the mint is sold out; the owner can reopen it.

## Evidence

- [mint](https://etherscan.io/address/0x6c249e51a0021f0d05932bf94ad225cb1f21445c#code) recovers the signer with ECDSA and requires it to equal the stored whitelistSigner.
- The [owner](https://etherscan.io/address/0xaf88d946ef18b54ed35558ba5d03f737e40fcd39) can replace the signer with updateWhitelistSigner or reset the mint with updateMintConfig.
- A [real mint](https://etherscan.io/tx/0x7332ee5627a8c5e239b7cc7ee6e8d699f0125c1c52b2c134651ac6a4fd715f4d) went through this signed path in 2022.

## Reviewer notes

### Mechanism

mint (lines 1859-1923) requires isActive, 0 < n <= maxTokensPerTransaction and remaining >= n; if isOnWhitelist, it recovers the signer of the Ethereum-signed hash of the caller's address with OpenZeppelin ECDSA (line 1872) and requires it to equal mintConfig.whitelistSigner (line 1873). updateWhitelistSigner and updateMintConfig (onlyOwner) replace the signer or the whole config. At the block: isActive true, isOnWhitelist true, signer 0xc2eaf51d...9ebf (no code, nonce 0), remaining 0 of indexes 1-256, so no mint passes until the owner (an EOA with 74 transactions) writes a new config.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the source has no isValidSignature; mint only compares the ECDSA-recovered address (lines 1872-1873).
- Ruled out: a closed path: remaining is 0, but the owner is a live EOA and updateMintConfig can set remaining, indexes and the signer again.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls the precompile with all gas, no fixed amount; the dossier lists no replays.

### Questions

- Whose money rides on this signed mint? No check here backs whose: the address holds no ETH and the mint is dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

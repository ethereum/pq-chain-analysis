---
id: jirasan-7fb2d396-rotate-signer-before-migrating
format: 2
title: 'Jirasan: replace the claim signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Claims are closed at the block. If reopened, a signer with real code fails them; the owner can replace
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7fb2d396a3cc840f2c4213f044566ed400159b40'
  name: Jirasan
  code: verified
  code_url: https://etherscan.io/address/0x2db0a76244ba51f0f9440da67ffc68e772ce3143#code
  proxy_of: '0x2db0a76244ba51f0f9440da67ffc68e772ce3143'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb1a1bdc9d9f0cf4f434d1b47e26f451c4c45e708'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setTrustedSigner before its account moves to real code, if claims are to reopen.
evidence_level: source
checks:
- id: claim-sig
  source: '0x2db0a76244ba51f0f9440da67ffc68e772ce3143'
  file: contracts/Jirasan.sol
  line: 151
  has: if (!_isValidSignature(_recipient, _amount, _presale, _wallets, _signature)) revert INVALID_SIGNATURE();
  says: claim reverts unless the signature check passes
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2db0a76244ba51f0f9440da67ffc68e772ce3143'
  file: contracts/Jirasan.sol
  line: 129
  has: address recoveredSigner = ECDSA.recover(prefixedHash, _signature);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2db0a76244ba51f0f9440da67ffc68e772ce3143'
  file: contracts/Jirasan.sol
  line: 130
  has: return recoveredSigner == trustedSigner;
  says: the recovered address is compared with the stored trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2db0a76244ba51f0f9440da67ffc68e772ce3143'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin 5.0 ECDSA.recover ends in the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x2db0a76244ba51f0f9440da67ffc68e772ce3143'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x2db0a76244ba51f0f9440da67ffc68e772ce3143'
  has: 0b135d3f
  absent: true
  says: the implementation's code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: window-guard
  source: '0x2db0a76244ba51f0f9440da67ffc68e772ce3143'
  file: contracts/Jirasan.sol
  line: 149
  has: if(!isLive()) revert CLAIM_NOT_LIVE();
  says: claim reverts outside the claim window, before the signature is read
  for:
  - evidence-2
  - justification
  - what
- id: window-def
  source: '0x2db0a76244ba51f0f9440da67ffc68e772ce3143'
  file: contracts/Jirasan.sol
  line: 317
  has: return block.timestamp >= liveAt && block.timestamp <= expiresAt;
  says: the window is open from liveAt to expiresAt
  for:
  - evidence-2
  - what
- id: not-live
  call: '0x7fb2d396a3cc840f2c4213f044566ed400159b40'
  fn: isLive()(bool)
  is: false
  says: isLive is false at the block, so claim is shut
  for:
  - evidence-2
  - justification
  - what
- id: expires
  call: '0x7fb2d396a3cc840f2c4213f044566ed400159b40'
  fn: expiresAt()(uint256)
  is: '1729468800'
  says: the window ended at 1729468800, which is 21 October 2024
  for:
  - evidence-2
  - what
- id: live-at
  call: '0x7fb2d396a3cc840f2c4213f044566ed400159b40'
  fn: liveAt()(uint256)
  is: '1724162400'
  says: the window opened at 1724162400, which is 20 August 2024
  for:
  - notes
- id: window-setter
  source: '0x2db0a76244ba51f0f9440da67ffc68e772ce3143'
  file: contracts/Jirasan.sol
  lines:
  - 357
  - 363
  has: ) external onlyOwner { liveAt = _liveAt; expiresAt = _expiresAt;
  says: setMintWindow, owner only, sets a new claim window
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate
  source: '0x2db0a76244ba51f0f9440da67ffc68e772ce3143'
  file: contracts/Jirasan.sol
  lines:
  - 324
  - 326
  has: function setTrustedSigner(address _trustedSigner) external onlyOwner { trustedSigner = _trustedSigner;
  says: setTrustedSigner, owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x7fb2d396a3cc840f2c4213f044566ed400159b40'
  fn: trustedSigner()(address)
  is: '0xaa621c4def4a23f587d660fa08894cca51b8e2df'
  says: the stored signer at the block
  for:
  - action
  - evidence-3
- id: signer-code
  code: '0xaa621c4def4a23f587d660fa08894cca51b8e2df'
  is: empty
  says: the signer's account has no code, so an ECDSA key controls it
  for:
  - evidence-3
- id: owner
  call: '0x7fb2d396a3cc840f2c4213f044566ed400159b40'
  fn: owner()(address)
  is: '0x3b0c7fb36ccf7bb203e5126b2192371af91831bf'
  says: the owner at the block, who may call the owner-only setters
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x3b0c7fb36ccf7bb203e5126b2192371af91831bf'
  is: empty
  says: the owner's account has no code, so an ECDSA key controls it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x7fb2d396a3cc840f2c4213f044566ed400159b40'
  fn: totalSupply()(uint256)
  is: '10000'
  says: 10,000 tokens exist at the block, so this proxy is in use
  for:
  - notes
- id: airdrop
  source: '0x2db0a76244ba51f0f9440da67ffc68e772ce3143'
  file: contracts/Jirasan.sol
  lines:
  - 397
  - 401
  has: function airdrop(address[] calldata _to, uint256[] calldata _amounts) external onlyOwner {
  says: the owner can mint by airdrop without a signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7fb2d396, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Jirasan proxy: claim mints only on an ECDSA signature of the stored trusted signer (no ERC-1271
    path). Dormant at the block: the claim window ended on 21 October 2024, so claim reverts before the signature
    is read; the owner, an account without code, can reopen it with setMintWindow and replace the key with setTrustedSigner,
    so the path is not closed for good. PQ-17 INFORMATIONAL: replace the signer before its account takes real code,
    if claims are to reopen. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim accepts only the stored signer's ECDSA signature; stated dormant: the window ended 21 October 2024; the owner (no code) can reopen it with setMintWindow and replace the key"
  claims: "e9f7e4224d23da090cc8530f248ddf93cbac752de144f5ae09c8b4b62d2a2dc4"
related: []
---

## What happens

Jirasan's claim mints NFTs when its stored signer signs the claim with ECDSA. At the block the claim window is closed: it ended in October 2024. The owner can reopen it; a signer whose account has taken real code then stops counting. An EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0x2db0a76244ba51f0f9440da67ffc68e772ce3143#code) recovers the signature with ECDSA and accepts the stored signer alone; the code never asks that account.
- claim is closed at the block: its window ended on 21 October 2024. [setMintWindow and setTrustedSigner](https://etherscan.io/address/0x2db0a76244ba51f0f9440da67ffc68e772ce3143#code), owner only, reopen it and replace the signer.
- The signer at the block is [0xaa62…e2df](https://etherscan.io/address/0xaa621c4def4a23f587d660fa08894cca51b8e2df) and the owner [0x3b0c…31bf](https://etherscan.io/address/0x3b0c7fb36ccf7bb203e5126b2192371af91831bf); neither account has code.

## Reviewer notes

### Mechanism

The proxy runs Jirasan (0x2db0a76244ba51f0f9440da67ffc68e772ce3143). claim (contracts/Jirasan.sol, lines 142-171) requires isLive() (line 149; lines 316-318, block time between liveAt and expiresAt), then _isValidSignature (lines 116-131): OpenZeppelin 5.0 ECDSA.recover (ecrecover, ECDSA.sol line 142) and a comparison with trustedSigner (line 130). It then flags each listed wallet as claimed and mints. At the block liveAt is 1724162400 and expiresAt 1729468800 (21 October 2024): isLive() is false, claim reverts before the signature is read, and the signed path is dormant. setMintWindow (lines 357-363) and setTrustedSigner (lines 324-326) are onlyOwner; the owner and the signer are accounts without code. Under EIP-8151 a signer with real code recovers to nothing, so a reopened claim refuses that key's signatures until the owner sets another; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the source has no isValidSignature call (only the internal _isValidSignature), and neither 1626ba7e nor the shifted 0b135d3f is in the implementation's bytecode.
- Ruled out: the path closed for good: setMintWindow (owner only) reopens the window, and the owner is an account without code, presumed live. The proxy admin (the tool's fact) could also upgrade; who controls it was not read.
- Ruled out: another guard on claim: it reads no supply cap (maxSupply is only stored and set; totalSupply is 10,000), pause or phase; claimed[wallet] refuses only wallets a signed claim already listed.
- Ruled out: a direct path: the owner's airdrop (lines 397-401) mints without a signature; a claimer has no call that claims without the signer.
- Ruled out: a failure with nobody migrating: the recovery is Solidity's ecrecover, with no gas constant; the dossier lists no replay and no traced recovery here.
- Ruled out: an unused implementation: this row is the proxy, with owner, signer, window and supply in its own storage.
- Ruled out: a signature rechecked later: claim checks it in the same call that mints.
- Ruled out: holdings: the card does not say the contract holds nothing; NFTs of its own swap pool were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

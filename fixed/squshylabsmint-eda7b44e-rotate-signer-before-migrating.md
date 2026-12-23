---
id: squshylabsmint-eda7b44e-rotate-signer-before-migrating
format: 2
title: CatBoners allow-list mints stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeda7b44eda773c69aeff616767d3b2e439cdb2fc'
  name: SqushyLabsMint
  code: verified
  code_url: https://etherscan.io/address/0x5e74a1707e69c16d3110aa4d45aaeb433b2a5c7c#code
  proxy_of: '0x5e74a1707e69c16d3110aa4d45aaeb433b2a5c7c'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSigner before the signer key's account moves to real code.
evidence_level: source
checks:
- id: impl
  call: '0xeda7b44eda773c69aeff616767d3b2e439cdb2fc'
  fn: implementation()(address)
  is: '0x5e74a1707e69c16d3110aa4d45aaeb433b2a5c7c'
  says: the proxy runs the SqushyLabsMint implementation
  for:
  - what
- id: ecdsa
  source: '0x5e74a1707e69c16d3110aa4d45aaeb433b2a5c7c'
  file: contracts/SqushyLabsMint.sol
  line: 80
  has: return (ecrecover(hash, v, r, s) == signer);
  says: the signature is accepted only if ecrecover returns the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: verifycall
  source: '0x5e74a1707e69c16d3110aa4d45aaeb433b2a5c7c'
  file: contracts/SqushyLabsMint.sol
  line: 97
  has: 'require(_verify(_hash(mintAddress, amount, allowedAmount, msg.value), v, r, s), ''CONTRACT ERROR: Invalid
    signature'');'
  says: allowListMint requires the signer's signature over the mint
  for:
  - evidence-1
- id: flag
  source: '0x5e74a1707e69c16d3110aa4d45aaeb433b2a5c7c'
  file: contracts/SqushyLabsMint.sol
  line: 94
  has: require(approveListMintingEnabled,
  says: allowListMint needs the allow-list flag
  for:
  - evidence-1
  - what
- id: liston
  call: '0xeda7b44eda773c69aeff616767d3b2e439cdb2fc'
  fn: approveListMintingEnabled()(bool)
  is: true
  says: allow-list minting is on at the block
  for:
  - what
- id: supply
  call: '0xeda7b44eda773c69aeff616767d3b2e439cdb2fc'
  fn: totalSupply()(uint256)
  is: 6969
  says: 6,969 tokens are minted
  for:
  - what
- id: max
  call: '0xeda7b44eda773c69aeff616767d3b2e439cdb2fc'
  fn: maxSupply()(uint256)
  is: 7997
  says: the cap is 7,997 tokens
  for:
  - what
- id: rotate
  source: '0x5e74a1707e69c16d3110aa4d45aaeb433b2a5c7c'
  file: contracts/SqushyLabsMint.sol
  lines:
  - 71
  - 73
  has: function updateSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setcfg
  source: '0x5e74a1707e69c16d3110aa4d45aaeb433b2a5c7c'
  file: contracts/SqushyLabsMint.sol
  lines:
  - 53
  - 58
  has: publicMintEnabled = _publicMintEnabled;
  says: the owner sets the public mint flag, price and limit
  for:
  - evidence-2
- id: pubflag
  source: '0x5e74a1707e69c16d3110aa4d45aaeb433b2a5c7c'
  file: contracts/SqushyLabsMint.sol
  line: 85
  has: require(publicMintEnabled,
  says: the public mint, which needs no signature, needs its flag
  for:
  - evidence-2
- id: pubon
  call: '0xeda7b44eda773c69aeff616767d3b2e439cdb2fc'
  fn: publicMintEnabled()(bool)
  is: false
  says: the public mint is off at the block
  for:
  - evidence-2
- id: owner
  call: '0xeda7b44eda773c69aeff616767d3b2e439cdb2fc'
  fn: owner()(address)
  is: '0x1c980db5ee71d5c607715175793235c160eb29f6'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x1c980db5ee71d5c607715175793235c160eb29f6'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: signer
  storage: '0xeda7b44eda773c69aeff616767d3b2e439cdb2fc'
  slot: '0x6c'
  is: '0x0000000000000000000000001a54435c82dcaaa36bfa824ff4edddf30532fd46'
  says: the stored signer (slot 108, after maxSupply at 101)
  for:
  - evidence-3
- id: signercode
  code: '0x1a54435c82dcaaa36bfa824ff4edddf30532fd46'
  is: empty
  says: the signer is an account without code
  for:
  - evidence-3
- id: signernonce
  nonce: '0x1a54435c82dcaaa36bfa824ff4edddf30532fd46'
  is: 0
  says: the signer has sent no transaction
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-eda7b44e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CatBoners mint proxy (SqushyLabsMint, EIP-1967, initialized): allowListMint accepts only an ECDSA
    signature matching the private stored signer (slot 108, 0x1a54...fd46, no code), with no ERC-1271 path. INFORMATIONAL
    PQ-17 migration notice. Path live at the block: allow-list minting on, 6,969 of 7,997 minted; the unsigned public
    mint is off and only the owner can turn it on with setMintConfig. Fix: the owner 0x1c980db5 (a live EOA) can
    replace the signer with updateSigner first. Refuter agreed; it noted the scaffold''s upgradeable field is left
    not established though the admin slot is empty, which I left as read. No corrections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowListMint (SqushyLabsMint.sol:93-99) needs ecrecover == stored signer (line 80), no ERC-1271; updateSigner (71-73) lets the owner rotate; path live: flag on, 6969/7997"
  claims: "e7d06487397c22fe4594d73bb94b2edea1f49e61e6ed28eee42d3ac3270a8620"
related: []
---

## What happens

CatBoners mints allow-list NFTs only on an ECDSA signature from one stored signer. Allow-list minting is on; 6,969 of 7,997 tokens are minted. If the signer's account takes real code, allow-list mints fail until the owner sets a new signer. An EIP-7702 delegation keeps working.

## Evidence

- [allowListMint](https://etherscan.io/address/0x5e74a1707e69c16d3110aa4d45aaeb433b2a5c7c#code) needs ecrecover of the signed mint to equal the stored signer; it asks no ERC-1271.
- The [owner](https://etherscan.io/address/0x1c980db5ee71d5c607715175793235c160eb29f6), an account without code, can replace the signer or turn on the public mint, which is off.
- The [signer](https://etherscan.io/address/0x1a54435c82dcaaa36bfa824ff4edddf30532fd46) is an account without code that has sent no transaction.

## Reviewer notes

### Mechanism

CatBoners is an EIP-1967 proxy (implementation() returns 0x5e74a170) running SqushyLabsMint. allowListMint (lines 93-99) requires approveListMintingEnabled, the per-address allowedAmount and maxSupply, then _verify (line 80): ecrecover(hash, v, r, s) == signer, with no code check and no ERC-1271. signer is private; its slot is 108 (layout: Initializable 0, Context gap 1-50, Ownable _owner 51, gap 52-100, then maxSupply 101, which matches maxSupply() = 7997). updateSigner (lines 71-73, onlyOwner) replaces it; setMintConfig (line 53, onlyOwner) toggles both mint flags and the public price and limit. The public mint (lines 84-90) needs no signature but publicMintEnabled is false and publicMintLimit is 0 at the block; the owner can open it. The owner 0x1c980db5 is an account without code with nonce 125.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: _verify has none (line 80).
- Ruled out: the key being unset: slot 108 holds 0x1a54435c82dcaaa36bfa824ff4edddf30532fd46, an account without code.
- Ruled out: the path being closed: approveListMintingEnabled is true and 1,028 tokens remain below maxSupply at the block.
- Ruled out: the implementation 0x5e74a170 as the address in use: its own totalSupply is 0 and owner is zero; users call this proxy.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call that forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

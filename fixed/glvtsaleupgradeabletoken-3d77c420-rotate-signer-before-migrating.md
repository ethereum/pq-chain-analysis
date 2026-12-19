---
id: glvtsaleupgradeabletoken-3d77c420-rotate-signer-before-migrating
format: 2
title: GLVT sale mint authority must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale signatures stop counting if the authority's account takes real code; the owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d77c42073a3046a7d5404cc2d163da2da275610'
  name: GLVTSaleUpgradeableToken
  code: verified
  code_url: https://etherscan.io/address/0x3d77c42073a3046a7d5404cc2d163da2da275610#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1a3ce814a536d68734f9bb898727d84ca35ff124'
value:
  usd: 1157
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the mint authority with setMintAuthority before its account takes real code.
evidence_level: source
checks:
- id: authmint
  source: '0x3d77c42073a3046a7d5404cc2d163da2da275610'
  file: GLVTSaleUpgradeableToken.sol
  line: 157
  has: _validateSignature(signature, digest, mintAuthority);
  says: authorizedMint checks the signature against the stored mintAuthority
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0x3d77c42073a3046a7d5404cc2d163da2da275610'
  file: GLVTSaleUpgradeableToken.sol
  line: 390
  has: 'require(recovered == signatory, "GLVT: Unauthorized.");'
  says: the signature counts only if the recovered address equals the signer
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x3d77c42073a3046a7d5404cc2d163da2da275610'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - justification
  - what
- id: rotate
  source: '0x3d77c42073a3046a7d5404cc2d163da2da275610'
  file: GLVTSaleUpgradeableToken.sol
  lines:
  - 223
  - 226
  has: function setMintAuthority(address authority) external onlyOwner {
  says: the owner can replace the mint authority
  for:
  - action
  - evidence-2
  - justification
- id: selector-rotate
  selector: '0x3d77c42073a3046a7d5404cc2d163da2da275610'
  fn: setMintAuthority(address)
  says: the deployed code has the setMintAuthority function
  for:
  - action
  - evidence-2
- id: authority
  call: '0x3d77c42073a3046a7d5404cc2d163da2da275610'
  fn: mintAuthority()(address)
  is: '0xc0249D412819089157061E2F72263d80498d7Aab'
  says: the stored mint authority at the block
  for:
  - justification
  - what
- id: authority-plain
  code: '0xc0249d412819089157061e2f72263d80498d7aab'
  is: empty
  says: the mint authority is a plain account with no code
  for:
  - justification
  - what
- id: owner
  call: '0x3d77c42073a3046a7d5404cc2d163da2da275610'
  fn: owner()(address)
  is: '0x1a3ce814A536d68734F9Bb898727D84cA35FF124'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-plain
  code: '0x1a3ce814a536d68734f9bb898727d84ca35ff124'
  is: empty
  says: the owner is a plain account, so it can call setMintAuthority
  for:
  - action
  - justification
- id: withdraw
  source: '0x3d77c42073a3046a7d5404cc2d163da2da275610'
  file: GLVTSaleUpgradeableToken.sol
  lines:
  - 280
  - 285
  has: function withdraw() external virtual onlyOwner nonReentrant {
  says: only the owner can withdraw the ETH the contract holds
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3d77c42073a3046a7d5404cc2d163da2da275610'
  is: '641000000000000000'
  says: the contract holds 0.641 ETH at the block
  for:
  - whose
- id: minted-early
  call: '0x3d77c42073a3046a7d5404cc2d163da2da275610'
  fn: totalMinted()(uint256)
  is: '12'
  at: 15100000
  says: 12 tokens were minted by block 15,100,000
  for:
  - what
- id: minted-now
  call: '0x3d77c42073a3046a7d5404cc2d163da2da275610'
  fn: totalMinted()(uint256)
  is: '12'
  says: still 12 at the block; the counter only grows
  for:
  - what
- id: total-supply
  call: '0x3d77c42073a3046a7d5404cc2d163da2da275610'
  fn: totalSupply()(uint256)
  is: '8888'
  says: the sale supply is 8,888 tokens
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d77c420, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the figure 8,888 is read by no check; add the total-supply check or drop it (the card
    was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GLVT sale mint authority must be replaced before its account takes real code. The sale contract mints
    GLVT tokens for callers who hold a signature from its stored mint authority, a plain account. If that account
    takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. It has minted 12 of 8,888
    tokens, none since block 15,100,000. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness,
    whose operator. Refuter: disagree. Refuter''s objection applied.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorizedMint validates only against stored mintAuthority via ecrecover (lines 157, 390); owner setMintAuthority rotates it; plain-account checks ok."
  claims: "91e5eb5f2a2ae424ef72cc9785803991cb49c70af81c9bf7d5fba61bf062d630"
related: []
---

## What happens

The sale contract mints GLVT tokens for callers who hold a signature from its stored mint authority, a plain account. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. It has minted 12 of 8,888 tokens, none since block 15,100,000.

## Evidence

- [authorizedMint](https://etherscan.io/address/0x3d77c42073a3046a7d5404cc2d163da2da275610#code) checks the signature against the stored mintAuthority.
- [setMintAuthority](https://etherscan.io/address/0x3d77c42073a3046a7d5404cc2d163da2da275610#code) lets the owner replace that key.

## Reviewer notes

### Mechanism

authorizedMint (GLVTSaleUpgradeableToken.sol, lines 117-161) builds an EIP-712 digest and calls _validateSignature(signature, digest, mintAuthority) (line 157). _validateSignature (lines 386-391) recovers with the contract's own ECDSA library, which calls the ecrecover precompile (ECDSA.sol line 169), then requires recovered != address(0) and recovered == signatory. There is no ERC-1271 path, so under EIP-8151 a mintAuthority whose account took real code recovers to nothing and every authorizedMint reverts. setMintAuthority (line 223) lets the owner replace the key; the owner is a plain account at the block. The public mint(quantity) function (line 197) does not use a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _validateSignature (lines 386-391) only compares the recovered address; ECDSA.sol has no contract-signature call.
- Ruled out: a direct-call shortcut for the authority: only the owner-only setters exist, none mints without a signature, so this is not PQ-19.
- Ruled out: no call in the last 90 days and the last recoveries in the study's table are from block 15,045,665; the sale is dormant but not paused or ended (paused() and ended() are false at the block), and the owner can restart it.
- Ruled out: a fixed gas amount for the recovery: the library calls ecrecover with the opcode's default gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

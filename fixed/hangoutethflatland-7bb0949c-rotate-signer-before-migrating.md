---
id: hangoutethflatland-7bb0949c-rotate-signer-before-migrating
format: 2
title: HangOut Flatland mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mint signatures stop counting if the signer's account takes real code; the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  name: HangOutETHFlatland
  label: 'HangOut Ethereum Flatland: HOETHFLAND Token'
  code: verified
  code_url: https://etherscan.io/address/0x7bb0949ce7d3dee05b08ce182ee69c134b904433#code
  copies: 2
  family: 5f11075b7786824103751f9309a85d1d
  upgradeable: 'no'
  admin: '0x882f7d71d2610a5fc77fbd01ba481aaf26cf0525'
value:
  usd: 16313
  whose: operator
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Have the owner call setSigner with a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: mints
  source: '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  file: HangOutETHFlatland.sol
  lines:
  - 1728
  - 1818
  has: _verifyMintSignature(msg.sender
  says: the paid mint functions each check the mint signature
  for:
  - what
- id: verify
  source: '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  file: HangOutETHFlatland.sol
  line: 1903
  has: SignatureChecker.isValidSignatureNow(signer, digest, signature);
  says: the signature is checked against the stored signer
  for:
  - evidence-1
- id: checker
  source: '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  file: HangOutETHFlatland.sol
  lines:
  - 1510
  - 1518
  has: ECDSA.tryRecover(hash, signature);
  says: the signature is recovered with ECDSA, then the signer is asked through ERC-1271
  for:
  - justification
  - what
- id: setter
  source: '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  file: HangOutETHFlatland.sol
  line: 1694
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: withdraw
  source: '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  file: HangOutETHFlatland.sol
  line: 1706
  has: function withdraw(address payable to, uint256 amount) external onlyOwner {
  says: only the owner withdraws the ETH held
  for:
  - whose
- id: signer
  call: '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  fn: signer()(address)
  is: '0x2e6567d9a58559d667538f3efdff6161a85595d1'
  says: the stored signer
  for:
  - what
- id: signer-eoa
  code: '0x2e6567d9a58559d667538f3efdff6161a85595d1'
  is: empty
  says: the signer is an account without code
  for:
  - what
- id: open
  call: '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  fn: openMint()(bool)
  is: true
  says: minting is open at the block
  for:
  - what
- id: owner
  call: '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  fn: owner()(address)
  is: '0x882f7d71d2610a5fc77fbd01ba481aaf26cf0525'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x882f7d71d2610a5fc77fbd01ba481aaf26cf0525'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  is: '9040000000000000000'
  says: the contract holds 9.04 ETH of sale proceeds
  for:
  - whose
- id: buyer-tx
  tx: '0xcabd30ad26e57f3560a769ed1416a59ceda254d340ff07862ab4f116793967a6'
  to: '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  ok: true
  says: a mintSceneWhitelist call with a signature succeeded in 2022
  for:
  - evidence-2
- id: supply-2022
  call: '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  fn: totalSupply()(uint256)
  is: '768'
  at: 14742458
  says: supply was already 768 right after the last signed mint in 2022
  for:
  - what
- id: supply-now
  call: '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  fn: totalSupply()(uint256)
  is: '768'
  says: supply is still 768 at the pinned block, so no mint since 2022
  for:
  - what
- id: supply-max
  call: '0x7bb0949ce7d3dee05b08ce182ee69c134b904433'
  fn: totalMaxSupply()(uint256)
  is: '5904'
  says: most plots remain unminted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7bb0949c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 / card: the sale has been dormant since May 2022 (totalSupply 768 at block 14,742,458
    and at 26,438,999, no mint in about 4.5 years); the 25 transactions in 90 days are transfers; the card must
    state the dormancy (a live owner could reopen it, openMint is true). (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HangOut Flatland plot mints need a signature from one stored signer, checked by SignatureChecker;
    the signer and the owner are plain accounts; owner''s setSigner replaces it; the earlier ''not affected'' was
    wrong (ERC-1271 fallback asks the new code of an EOA). The refuter objected that the card did not state the
    dormancy: I added a What-happens sentence with the refuter''s supply checks (768 at block 14,742,458 and still
    768, of 5,904). INFORMATIONAL PQ-17.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify/setSigner/owner/open/supply checks all ok; SignatureChecker falls to ERC-1271 which an EOA migration lacks; setSigner onlyOwner"
  claims: "0eb6d147c273ca142bf4778344bec066ccbb30b2cc2764ac2bca80323c6d62b8"
related: []
---

## What happens

Paid mints of HangOut Flatland plots need a signature from one stored signer, and minting is open. If that signer's account takes real code, its signatures stop counting unless the new code answers ERC-1271; an EIP-7702 delegation keeps working. The supply is still 768 of 5,904, as in 2022.

## Evidence

- [_verifyMintSignature](https://etherscan.io/address/0x7bb0949ce7d3dee05b08ce182ee69c134b904433#code) checks each mint signature against the stored signer, which setSigner replaces.
- [A mint](https://etherscan.io/tx/0xcabd30ad26e57f3560a769ed1416a59ceda254d340ff07862ab4f116793967a6) with a signature went through in May 2022.

## Reviewer notes

### Mechanism

mintSceneWhitelist, mintPlotsWhitelist, mintScene and mintPlots (lines 1728-1818) each require openMint and _verifyMintSignature(msg.sender, ...). That passes the stored signer to OpenZeppelin 4.5.0 SignatureChecker.isValidSignatureNow (1505-1518): ECDSA.tryRecover must return the signer, else the signer is asked through ERC-1271. Under EIP-8151 a signer whose account holds real code recovers nothing, so only an ERC-1271 answer from its new code passes; an EOA's migration does not provide one. setSigner (1694) is onlyOwner; the owner is an account without code with 27 transactions. Activity: the supply was 768 at block 14,742,458 and is 768 at the pinned block, so no plot has been minted since 2022; the 25 transactions of the last 90 days are transfers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 fallback: it asks the signer's new code, which a migrating EOA does not have; the signer today has no code.
- Ruled out: Key unset: signer() is set and its account has no code and nonce 0 (never sent a transaction, presumed live).
- Ruled out: Path closed: openMint is true; minting is not sold out (768 of 5,904 plots minted); the owner can flip openMint (flipMintState).
- Ruled out: Signature-free mint: mintReserved is owner-only and unpaid; no paid mint skips the signature.
- Ruled out: Held ETH (9.04): only the owner can withdraw it (withdraw is onlyOwner); the signer's migration does not touch it.
- Ruled out: Who holds the signer key: no read shows it; the 25 calls of the last 90 days read in the dossier are token transfers, not mints.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

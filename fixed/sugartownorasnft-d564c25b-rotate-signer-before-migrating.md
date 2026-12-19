---
id: sugartownorasnft-d564c25b-rotate-signer-before-migrating
format: 2
title: Sugartown Oras sweepstakes mint stops if its admin account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin account moves to real code; the owner can replace the admin key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd564c25b760cb278a55bdd98831f4ff4b6c97b38'
  name: SugartownOrasNFT
  project: zynga
  code: verified
  code_url: https://etherscan.io/address/0x1b223bb42b611070f6805b0ec107d4400018c317#code
  proxy_of: '0x1b223bb42b611070f6805b0ec107d4400018c317'
  copies: 1
  upgradeable: 'yes'
  admin: '0x68ae2d90735f53d3a8d7b47504fed226e40ae8e9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the admin key with setAdmin before the admin account moves to real code, and before switching the
  sweepstakes mint back on.
evidence_level: source
checks:
- id: recover
  source: '0x1b223bb42b611070f6805b0ec107d4400018c317'
  file: contracts/v2.1/sugartown/SugartownOrasNFT.sol
  line: 581
  has: if (recoverSigner(messageHash, signature) != admin())
  says: the mint reverts unless the recovered signer is the stored admin
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x1b223bb42b611070f6805b0ec107d4400018c317'
  file: contracts/v2.1/sugartown/SugartownOrasNFT.sol
  line: 975
  has: return ECDSAUpgradeable.recover(messageDigest, signature);
  says: the signer is recovered with ECDSA only
  for:
  - what
- id: enabledcheck
  source: '0x1b223bb42b611070f6805b0ec107d4400018c317'
  file: contracts/v2.1/sugartown/SugartownOrasNFT.sol
  lines:
  - 574
  - 576
  has: if (!isSweepStakesMintEnabled)
  says: the sweepstakes mint reverts while its flag is off
  for:
  - evidence-1
  - what
- id: setadmin
  source: '0x1b223bb42b611070f6805b0ec107d4400018c317'
  file: contracts/v2.1/sugartown/SugartownOrasNFT.sol
  lines:
  - 752
  - 753
  has: function setAdmin(address adminAddress) public onlyOwner {
  says: the owner can replace the admin key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: enable
  source: '0x1b223bb42b611070f6805b0ec107d4400018c317'
  file: contracts/v2.1/sugartown/SugartownOrasNFT.sol
  lines:
  - 813
  - 814
  has: function setSweepStakesMintEnabled(bool isEnabled) public onlyOwner {
  says: the owner can switch the sweepstakes mint on or off
  for:
  - action
  - evidence-2
  - what
- id: team
  source: '0x1b223bb42b611070f6805b0ec107d4400018c317'
  file: contracts/v2.1/sugartown/SugartownOrasNFT.sol
  line: 2
  has: Zynga Web3 Contracts
  says: the source header names Zynga as the author of these contracts
  for:
  - project
- id: admin
  call: '0xd564c25b760cb278a55bdd98831f4ff4b6c97b38'
  fn: admin()(address)
  is: '0xc1e9703ae6eafc6e4fa444fe9738c6bdd441fa82'
  says: the admin key the mint checks
  for:
  - what
- id: adminnonce
  nonce: '0xc1e9703ae6eafc6e4fa444fe9738c6bdd441fa82'
  is: 200
  says: the admin account has sent 200 transactions
  for:
  - notes
- id: admincode
  code: '0xc1e9703ae6eafc6e4fa444fe9738c6bdd441fa82'
  is: empty
  says: the admin account has no code at the block, so it can sign today
  for:
  - notes
- id: owner
  call: '0xd564c25b760cb278a55bdd98831f4ff4b6c97b38'
  fn: owner()(address)
  is: '0x68ae2d90735f53d3a8d7b47504fed226e40ae8e9'
  says: the owner that can replace the admin and switch the mint on
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x68ae2d90735f53d3a8d7b47504fed226e40ae8e9'
  is: 193
  says: the owner account has sent 193 transactions, a live key
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x68ae2d90735f53d3a8d7b47504fed226e40ae8e9'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
- id: enabledoff
  call: '0xd564c25b760cb278a55bdd98831f4ff4b6c97b38'
  fn: isSweepStakesMintEnabled()(bool)
  is: false
  says: the sweepstakes mint is switched off at the block
  for:
  - what
- id: notpaused
  call: '0xd564c25b760cb278a55bdd98831f4ff4b6c97b38'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: pertx
  call: '0xd564c25b760cb278a55bdd98831f4ff4b6c97b38'
  fn: sweepStakesMintLimitPerTransaction()(uint64)
  is: 1
  says: one token per sweepstakes mint
  for:
  - notes
- id: perweek
  call: '0xd564c25b760cb278a55bdd98831f4ff4b6c97b38'
  fn: sweepStakesMintLimitPerWeek()(uint64)
  is: 10
  says: ten sweepstakes mints per week
  for:
  - notes
- id: weekcount
  call: '0xd564c25b760cb278a55bdd98831f4ff4b6c97b38'
  fn: nftsMintedPerWeek(uint256)(uint64)
  args:
  - 2967
  is: 0
  says: no sweepstakes mint in the block's week
  for:
  - notes
- id: supply
  call: '0xd564c25b760cb278a55bdd98831f4ff4b6c97b38'
  fn: totalSupply()(uint256)
  is: 7051
  says: 7,051 of the 9,999 tokens are minted
  for:
  - notes
- id: cap
  call: '0xd564c25b760cb278a55bdd98831f4ff4b6c97b38'
  fn: ORAS_TOTAL_SUPPLY()(uint64)
  is: 9999
  says: the supply cap the sweepstakes mint checks
  for:
  - notes
- id: weeksetter
  source: '0x1b223bb42b611070f6805b0ec107d4400018c317'
  file: contracts/v2.1/sugartown/SugartownOrasNFT.sol
  line: 824
  has: function setSweepStakesMintLimitPerWeek(uint64 newLimit) public onlyOwner {
  says: the owner sets the weekly limit
  for:
  - notes
- id: txsetter
  source: '0x1b223bb42b611070f6805b0ec107d4400018c317'
  file: contracts/v2.1/sugartown/SugartownOrasNFT.sol
  line: 837
  has: function setMintLimitPerTransaction(uint64 newLimit) public onlyOwner {
  says: the owner sets the per-transaction limit
  for:
  - notes
- id: upgrade
  source: '0x1b223bb42b611070f6805b0ec107d4400018c317'
  file: contracts/v2.1/sugartown/SugartownOrasNFT.sol
  line: 981
  has: function _authorizeUpgrade(address newImplementation) internal onlyOwner override
  says: the owner can upgrade the contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d564c25b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: the sweepstakes mint accepts only an ECDSA signature from admin(), no ERC-1271
    path; the live owner can replace it with setAdmin. Dormant at the block: mint switched off, owner can switch
    it on; not paused, 2,948 of 9,999 left. Project zynga from source line 2. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover against admin(), setadmin by the live owner; step 6: dormant, mint switched off, the owner can switch it on, as the card states"
  claims: "12e6f694984a78d4a5931a2b248a5e670dc482fe045f3a21bd8a9e3dd85caac9"
related: []
---

## What happens

This NFT collection's sweepstakes mint accepts a mint only with an ECDSA signature that recovers to its stored admin key. If the admin account moves to real code, mints are refused until the owner sets a new admin. The mint is switched off at this block; the owner can switch it back on.

## Evidence

- [sweepStakesMint](https://etherscan.io/address/0x1b223bb42b611070f6805b0ec107d4400018c317#code) reverts unless the signature recovers to the admin key, and while the mint flag is off.
- setAdmin and setSweepStakesMintEnabled are owner-only; the [owner](https://etherscan.io/address/0x68ae2d90735f53d3a8d7b47504fed226e40ae8e9) is an account that has sent 193 transactions.

## Reviewer notes

### Mechanism

sweepStakesMint (whenNotPaused) reverts when isSweepStakesMintEnabled is false (lines 575-576), then hashes sender, amount and identifierHash, recovers the signer with ECDSA over the eth_sign prefix (recoverSigner, lines 973-976, OpenZeppelin ECDSA.recover, which calls ecrecover) and reverts unless it equals admin() (line 581). Then: each signature once (584), amount at most sweepStakesMintLimitPerTransaction (587), supply at most ORAS_TOTAL_SUPPLY 9,999 (590), and the week's count at most sweepStakesMintLimitPerWeek (593). Guards at block 26,438,999 through the proxy: paused() false; isSweepStakesMintEnabled false (the path is dormant); admin 0xc1e9...fa82, an account without code that has sent 200 transactions; per-transaction limit 1; weekly limit 10, nftsMintedPerWeek(2967) = 0 for the block's week; totalSupply 7,051 of 9,999, so 2,948 remain. Reopening setters, all onlyOwner: setSweepStakesMintEnabled (813), setSweepStakesMintLimitPerWeek (824), setMintLimitPerTransaction (837), unpause (332), setAdmin (752), and upgrades (_authorizeUpgrade, 981). The owner 0x68ae...e8e9 has no code and has sent 193 transactions, so it can reopen the path and replace the admin key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an admin with code: recoverSigner uses ECDSA.recover only (lines 973-976).
- Ruled out: a closed path: the mint flag is off, but the live owner can set it with setSweepStakesMintEnabled, and 2,948 tokens of supply remain; it is dormant, not closed.
- Ruled out: an unused address: totalSupply is 7,051 at the block; the implementation 0x1b22...c317 disables initializers in its constructor and is used through this proxy; the dossier lists no other copies.
- Ruled out: a direct path for the admin: the owner (a different account) can mint with airDropMint (line 616), but the admin has no direct mint, so the signed path is the admin's only way to authorise a mint.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA with all gas forwarded, so nothing here breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

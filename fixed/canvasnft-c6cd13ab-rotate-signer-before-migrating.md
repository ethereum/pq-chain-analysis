---
id: canvasnft-c6cd13ab-rotate-signer-before-migrating
format: 2
title: CanvasNFT minting stops if its signer key moves to real code before rotation
status: confirmed
severity: INFORMATIONAL
justification: Voucher checks fail once the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6cd13abbc1c690ce0ab48d12eb01dd5b40557e6'
  name: CanvasNFT
  code: verified
  code_url: https://etherscan.io/address/0xc6cd13abbc1c690ce0ab48d12eb01dd5b40557e6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xce63708f3f00a9755cc9c56a979028befbf19c25'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer key with setSigner before moving the account that holds it to real code.
evidence_level: source
checks:
- id: ecdsa-mint
  source: '0xc6cd13abbc1c690ce0ab48d12eb01dd5b40557e6'
  file: src/CanvasNFT.sol
  line: 205
  has: if (ECDSA.recover(hashMintVoucher(v), sig) != signer) revert InvalidSignature();
  says: mint recovers the voucher signature with ECDSA and compares it with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-update
  source: '0xc6cd13abbc1c690ce0ab48d12eb01dd5b40557e6'
  file: src/CanvasNFT.sol
  line: 263
  has: if (ECDSA.recover(hashUpdateVoucher(v), sig) != signer) revert InvalidSignature();
  says: updateArt does the same for update vouchers
  for:
  - what
- id: signer-var
  source: '0xc6cd13abbc1c690ce0ab48d12eb01dd5b40557e6'
  file: src/CanvasNFT.sol
  line: 77
  has: address public signer;
  says: the trusted signer is one stored address
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xc6cd13abbc1c690ce0ab48d12eb01dd5b40557e6'
  file: src/CanvasNFT.sol
  lines:
  - 416
  - 420
  has: function setSigner(address s) external onlyOwner {
  says: setSigner lets the owner replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xc6cd13abbc1c690ce0ab48d12eb01dd5b40557e6'
  fn: owner()(address)
  is: '0xce63708f3f00a9755cc9c56a979028befbf19c25'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xce63708f3f00a9755cc9c56a979028befbf19c25'
  min: 1
  says: the owner account has sent transactions, so it is live
  for:
  - action
  - evidence-2
- id: treasury
  call: '0xc6cd13abbc1c690ce0ab48d12eb01dd5b40557e6'
  fn: treasury()(address)
  is: '0xce63708f3f00a9755cc9c56a979028befbf19c25'
  says: the treasury, which receives the contract's revenue, is the owner's address
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc6cd13abbc1c690ce0ab48d12eb01dd5b40557e6'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: signer-now
  call: '0xc6cd13abbc1c690ce0ab48d12eb01dd5b40557e6'
  fn: signer()(address)
  is: '0x6e19fa70bdada748075322c627ffbafd0626fa40'
  says: the stored signer at the block
  for:
  - what
- id: signer-nocode
  code: '0x6e19fa70bdada748075322c627ffbafd0626fa40'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c6cd13ab, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CanvasNFT minting stops if its signer key moves to real code before rotation. CanvasNFT checks a
    moderation voucher with ECDSA against one stored signer key before it mints a drawing or updates one. If that
    key''s account takes real code, minting and updates stop until the owner calls setSigner; an EIP-7702 delegation
    keeps working. The signer has no code today. Replace the signer key with setSigner before moving the account
    that holds it to real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader
    (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

CanvasNFT checks a moderation voucher with ECDSA against one stored signer key before it mints a drawing or updates one. If that key's account takes real code, minting and updates stop until the owner calls setSigner; an EIP-7702 delegation keeps working. The signer has no code today.

## Evidence

- [mint](https://etherscan.io/address/0xc6cd13abbc1c690ce0ab48d12eb01dd5b40557e6#code) recovers the voucher signature with ECDSA and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0xc6cd13abbc1c690ce0ab48d12eb01dd5b40557e6#code) lets the owner replace the key; the owner is an account that has sent transactions.

## Reviewer notes

### Mechanism

mint (CanvasNFT.sol line 205) and updateArt (line 263) recover the EIP-712 voucher signature with OpenZeppelin ECDSA.recover and revert InvalidSignature unless the result equals the stored `signer` (line 77). There is no ERC-1271 branch and no unsigned minting path: _mint is reached only from mint. setSigner (lines 416-420) is onlyOwner and replaces the key; the owner is the Ownable2Step owner, a plain account (nonce 5) that is also the treasury. The signer, 0x6e19fa70bdada748075322c627ffbafd0626fa40, is a plain account that has never sent a transaction (nonce 0) and signed the vouchers of real mints (e.g. tx 0x986d74f0050694a0a89caa67e5fe26c6a41e6779c4bd7828c5d6102ce8741b6d, a successful mint).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mint and updateArt only call ECDSA.recover (lines 205, 263).
- Ruled out: an unsigned way to mint or update: mint and updateArt both require the voucher; attachArt (line 238) only completes a signed pending mint, and pending mints are disabled at the block (pendingMintEnabled false).
- Ruled out: a rated issue (PQ-15, vouchers held by others): a voucher is checked in the same call that uses it and expires at its deadline, and the owner can already void every voucher with setSigner, so migrating adds nothing.
- Ruled out: a fixed gas amount or a sender gas limit: no staticcall to the precompile with set gas, recovery is through OpenZeppelin ECDSA with all gas forwarded; no replay in the dossier.
- Ruled out: setSigner unreachable: the owner is a live account (nonce 5), pendingOwner is zero, the owner is not a contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.

---
id: ensroyalevault-b7a5cdd4-rotate-signer-before-migrating
format: 2
title: ENS Royale vault's signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5'
  name: ENSRoyaleVault
  code: verified
  code_url: https://etherscan.io/address/0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8004f955c7ed19b465f1f30ad7d04c6d2edc4e81'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5'
  file: src/ENSRoyaleVault.sol
  line: 137
  has: address recoveredSigner = digest.recover(signature);
  says: withdraw recovers the voucher signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5'
  file: src/ENSRoyaleVault.sol
  line: 139
  has: if (recoveredSigner != signer) revert InvalidSignature();
  says: withdraw reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: a zero recovery is treated as an invalid signature
  for:
  - what
- id: rotate
  source: '0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5'
  file: src/ENSRoyaleVault.sol
  lines:
  - 174
  - 178
  has: function updateSigner(address newSigner) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5'
  file: src/ENSRoyaleVault.sol
  line: 111
  has: function deposit() external payable whenNotPaused {
  says: anyone can deposit ETH while the vault is not paused
  for:
  - evidence-3
- id: owner
  call: '0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5'
  fn: owner()(address)
  is: '0x8004f955c7ed19b465f1f30ad7d04c6d2edc4e81'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x8004f955c7ed19b465f1f30ad7d04c6d2edc4e81'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5'
  fn: signer()(address)
  is: '0x18cc22a6999ae2280445c7f2ad130c3967ea5e8d'
  says: the stored voucher signer
  for:
  - notes
- id: signer-code
  code: '0x18cc22a6999ae2280445c7f2ad130c3967ea5e8d'
  is: empty
  says: the signer's account has no code, so it signs today
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5'
  is: '0'
  says: the vault holds no ETH
  for:
  - what
- id: obligations
  call: '0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5'
  fn: totalObligations()(uint256)
  is: '0'
  says: the vault owes players nothing
  for:
  - what
- id: paused
  call: '0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b7a5cdd4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ENSRoyaleVault 0xb7a5cdd4: withdraw recovers an EIP-712 voucher (caller, amount, nonce, expiry)
    with OpenZeppelin ECDSA and reverts with InvalidSignature unless it equals the stored signer 0x18cc22a6 (no
    code at block 26438999); under EIP-8151 a zero recovery reverts, so vouchers fail once the signer''s account
    has code. The owner 0x8004f955 (no code) can replace the signer with updateSigner. At block 26438999 the vault
    is not paused and deposit is open, so it can take ETH; it holds no ETH and totalObligations is 0. INFORMATIONAL,
    PQ-17 rotate-signer-before-migrating (migration notice). Correction: evidence-3 now says ''so the vault can
    take ETH'', not ''can take ETH again'', because no check shows earlier deposits. A refuter objected; the author
    corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only vouchers and owner signer rotation; pinned reads confirm zero ETH and obligations, unpaused state and live keys; no duplicate exists."
  claims: "4111870892f4d096d0c0e5f67bc2398c5efc2788fc8062e418fd730545cdc9d4"
related: []
---

## What happens

Players withdraw ETH from this ENS Royale vault with a voucher that a stored signer signs with ECDSA; the owner can replace that signer. If the signer's account moves to real code, vouchers fail until it is replaced. The vault holds no ETH, owes nothing and is not paused.

## Evidence

- [withdraw](https://etherscan.io/address/0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5#code) recovers the voucher with ECDSA and reverts unless it matches the stored signer.
- [updateSigner](https://etherscan.io/address/0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5#code) lets the owner, an account without real code, replace the signer.
- [deposit](https://etherscan.io/address/0xb7a5cdd4e4735220b92bd5bfdf33fe3a0951f4e5#code) is open while the vault is not paused, so the vault can take ETH.

## Reviewer notes

### Mechanism

withdraw (ENSRoyaleVault.sol, lines 124-152) builds an EIP-712 digest of the caller, amount, nonce and expiry, recovers it with OpenZeppelin ECDSA (line 137) and reverts with InvalidSignature unless the result equals the stored signer (line 139). It then marks the nonce used, lowers totalObligations and sends the ETH to the caller. Under EIP-8151 ecrecover returns zero for a signer with real code; OpenZeppelin's tryRecover turns a zero into InvalidSignature and recover reverts (ECDSA.sol lines 190-192), so every voucher fails. updateSigner (lines 174-178) is onlyOwner and replaces the signer; the owner 0x8004f955c7ed19b465f1f30ad7d04c6d2edc4e81 has no code. At block 26,438,999 the signer 0x18cc22a6999ae2280445c7f2ad130c3967ea5e8d has no code, the vault holds no ETH, totalObligations is 0 and paused() is false, so deposit (line 111) and receive accept ETH and the path can carry value again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: withdraw has none (lines 124-152).
- Ruled out: a direct path for players: withdraw is the only function that pays a player, and withdrawRake (lines 159-168) lets the owner take only the balance above totalObligations.
- Ruled out: a voucher checked after others relied on it (rated): the owner can already void every outstanding voucher with updateSigner without migrating, and the vault holds no ETH and owes nothing at the block.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ecrecover call, which forwards all gas (ECDSA.sol line 190).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

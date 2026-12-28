---
id: withdrawalvault-3b7cb6e0-rotate-signer-before-migrating
format: 2
title: ETH withdrawal vault refuses vouchers once its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher signer moves to real code; the owner can replace the signer by a direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b7cb6e019b4d627f98936f0a989d538e6cf02df'
  name: WithdrawalVault
  code: verified
  code_url: https://etherscan.io/address/0x3b7cb6e019b4d627f98936f0a989d538e6cf02df#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe840f670c32a5092f595e25145b9571d0f9e9ac0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the voucher signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3b7cb6e019b4d627f98936f0a989d538e6cf02df'
  file: src/WithdrawalVault.sol
  lines:
  - 174
  - 175
  has: if (recoveredSigner != signer) revert InvalidSigner();
  says: withdraw recovers the voucher signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x3b7cb6e019b4d627f98936f0a989d538e6cf02df'
  file: src/WithdrawalVault.sol
  lines:
  - 255
  - 258
  has: function setSigner(address _newSigner) external onlyOwner {
  says: the owner can replace the signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x3b7cb6e019b4d627f98936f0a989d538e6cf02df'
  fn: owner()(address)
  is: '0xe840f670c32a5092f595e25145b9571d0f9e9ac0'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3b7cb6e019b4d627f98936f0a989d538e6cf02df'
  fn: signer()(address)
  is: '0xe840f670c32a5092f595e25145b9571d0f9e9ac0'
  says: the stored voucher signer is the owner's account
  for:
  - action
  - evidence-2
  - what
- id: eoa
  code: '0xe840f670c32a5092f595e25145b9571d0f9e9ac0'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3b7cb6e019b4d627f98936f0a989d538e6cf02df'
  is: '0'
  says: the vault holds no ETH
  for:
  - what
- id: count
  call: '0x3b7cb6e019b4d627f98936f0a989d538e6cf02df'
  fn: withdrawalCounter()(uint256)
  is: '0'
  says: no withdrawal has been paid
  for:
  - what
- id: paused
  call: '0x3b7cb6e019b4d627f98936f0a989d538e6cf02df'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3b7cb6e0, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: payouts need the stored signer''s voucher, and the owner can replace it by a
    direct call'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw needs the stored signer's voucher; the live owner, itself the signer, replaces it; the vault is empty at the block: PQ-17, INFORMATIONAL."
  claims: "80deb5883c76cc3c1800ac29cd047ec8992c4be600ae9c3bba42ddf602e44c3f"
related: []
---

## What happens

This vault pays ETH to a user who submits a voucher signed by one stored signer key, recovered with ECDSA. If that key's account takes real code, vouchers stop paying until the owner sets a new signer; an EIP-7702 delegation keeps working. It holds no ETH and has paid no withdrawal yet.

## Evidence

- [withdraw](https://etherscan.io/address/0x3b7cb6e019b4d627f98936f0a989d538e6cf02df#code) recovers the voucher's signer with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x3b7cb6e019b4d627f98936f0a989d538e6cf02df#code) lets the owner replace the signer; owner and signer are the same account.

## Reviewer notes

### Mechanism

withdraw (lines 140-194) requires voucher.user to be the caller, checks deadline, nonce and limits, hashes the voucher with EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (line 174) and reverts with InvalidSigner unless it equals the stored signer (line 175); then it pays the caller with a full-gas call. ECDSA.recover reverts on a zero result, so an empty recovery never matches. setSigner (lines 255-260) is onlyOwner, a plain caller check, and writes any non-zero address. At the block signer and owner are both 0xe840f670c32a5092f595e25145b9571d0f9e9ac0, an account without code that has sent 29 transactions. The vault is not paused, holds no ETH and its withdrawal counter is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signature-rechecked: users hold vouchers they acted on (HYPE burned), but the signer is also the owner and can already void unredeemed vouchers without migrating, by setSigner or pause (lines 255-260, 289-291), so migrating adds nothing.
- Ruled out: an ERC-1271 path for a signer with code: withdraw has none (lines 173-175).
- Ruled out: a fixed gas amount: the recovery runs through OpenZeppelin ECDSA with all gas, no constant gas on the precompile call.
- Ruled out: a proxy or upgrade path: no DELEGATECALL in the code and no upgrade function; the signer is replaceable only through setSigner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.

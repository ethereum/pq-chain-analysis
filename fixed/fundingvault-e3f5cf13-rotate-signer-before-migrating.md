---
id: fundingvault-e3f5cf13-rotate-signer-before-migrating
format: 2
title: Funding vault's admin signer must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signing admin moves to real code; another admin can add a new signing key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  name: FundingVault
  code: verified
  code_url: https://etherscan.io/address/0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x734ec6a0791a1b84a9208faae6187ed81d3597b8'
value:
  usd: 43940
  whose: users
  basis: held
activity:
  txs_90d: 403
impact: liveness
action: Add a new admin key with addAdmin and sign transfers with it before moving the signing admin's account to
  real code.
evidence_level: source
checks:
- id: transfer
  source: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  file: contracts/core/FundingVault.sol
  lines:
  - 81
  - 96
  has: IERC20(token).safeTransfer(tradingAddress, amount);
  says: a transfer to the trading address requires a valid transfer signature
  for:
  - what
- id: check
  source: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  file: contracts/core/FundingVault.sol
  lines:
  - 244
  - 255
  has: admin.isAdmin(
  says: the recovered signer must be an admin of the admin contract
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  file: contracts/core/FundingVault.sol
  line: 279
  has: return messageHash.recover(signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  file: contracts/core/FundingVault.sol
  line: 65
  has: balanceOf[token][msg.sender] += amount;
  says: deposits are credited to each user's balance
  for:
  - whose
- id: withdraw
  source: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  file: contracts/core/FundingVault.sol
  lines:
  - 150
  - 155
  has: IERC20(token).safeTransfer(msg.sender, amount);
  says: a user withdraws its balance by a direct call with no signature
  for:
  - what
- id: is-admin
  call: '0x734ec6a0791a1b84a9208faae6187ed81d3597b8'
  fn: isAdmin(address)(bool)
  args:
  - '0x262f0bfbc20ffbb1df9511015e887078419e4c7c'
  is: 'true'
  says: the key recovered in recent transfers is an admin at the block
  for:
  - action
- id: add-ok
  call: '0x734ec6a0791a1b84a9208faae6187ed81d3597b8'
  fn: addAdmin(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x262f0bfbc20ffbb1df9511015e887078419e4c7c'
  is: ''
  says: an admin can add a new admin key
  for:
  - action
  - justification
- id: add-no
  call: '0x734ec6a0791a1b84a9208faae6187ed81d3597b8'
  fn: addAdmin(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Only admin can call.
  says: a non-admin cannot add admins
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e3f5cf13, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FundingVault: transferToTradingVault moves a user''s deposit to a trading address only with a
    signature that OpenZeppelin ECDSA recovers to an admin of its (unverified) admin contract; addAdmin, callable
    by a current admin, adds a key (shown by simulated calls), and withdraw needs no signature. A signing admin
    that takes real code stops those transfers: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL.
    The replay failing under EIP-8151 alone is the separate, already-filed gas-limit card fundingvault-e3f5cf13-sender-gas-limits.
    The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FundingVault.sol 81-96, 114, 244-279: transfers need an ECDSA-recovered signer that admin.isAdmin approves; an admin can addAdmin (add-ok/add-no); withdraw (150-158) needs no signature"
  claims: "281f3a2ca9437ff9a5b0374687517a6333899d0d4a5ea68363260e1a1eb4ab00"
related: []
---

## What happens

This vault moves a user's deposited tokens to a trading address only with a signature from an admin of its admin contract. If that admin's account moves to real code, those transfers fail; an EIP-7702 delegation keeps working, and withdrawals need no signature.

## Evidence

- [checkTransferSignature](https://etherscan.io/address/0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1#code) recovers the signer with ECDSA and asks the admin contract whether it is an admin.

## Reviewer notes

### Mechanism

transferToTradingVault and depositAndTransferToTradingVault (FundingVault.sol 70-121) require checkTransferSignature, which recovers the signer of the packed transfer data with OpenZeppelin ECDSA.recover (line 279) and returns admin.isAdmin(signer) (lines 244-255). The admin contract 0x734ec6a0 (unverified) lists two admins at the block: 0x63730113 and 0x262f0bfb; 0x262f0bfb is the key recovered in recent transfers and has no code and nonce 0. addAdmin and removeAdmin succeed when called from an admin and revert 'Only admin can call.' from others, so an admin can install a new signing key. withdraw (150-158) pays a user from its own balance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code branch for the signer: getTransferSigner only uses ECDSA.recover (lines 258-280).
- Ruled out: dormancy: the dossier shows 403 calls in the 90 days to the block and recoveries of 0x262f0bfb up to block 26,436,034.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ecrecover call with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

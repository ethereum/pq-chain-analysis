---
id: unibridgevault-cfef0dda-rotate-signer-before-migrating
format: 2
title: Vault withdrawals stop if its approver account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the approver's account moves to real code; the owner can install a new approver first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  name: UniBridgeVault
  code: verified
  code_url: https://etherscan.io/address/0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x73c73e93a4b1708cdaa5ed286c45c2b75a88ef6b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the approver with setApprover before moving the approver's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  file: project/contracts/Unibridgevault.sol
  line: 89
  has: require(ECDSA.recover(digest, signature) == approver, "bad approval");
  says: withdraw requires the ECDSA-recovered signer to equal the stored approver
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  file: project/contracts/Unibridgevault.sol
  lines:
  - 91
  - 92
  has: usdc.safeTransfer(msg.sender, amount);
  says: a valid approval releases USDC to the caller
  for:
  - what
- id: zero
  source: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  file: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is an invalid signature, and recover then reverts
  for:
  - what
- id: setter
  source: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  file: project/contracts/Unibridgevault.sol
  lines:
  - 96
  - 99
  has: function setApprover(address approver_) external onlyOwner {
  says: the owner replaces the approver
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  fn: owner()(address)
  is: '0x73c73e93a4b1708cdaa5ed286c45c2b75a88ef6b'
  says: the owner that can replace the approver
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pending
  call: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: approver
  call: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  fn: approver()(address)
  is: '0x73c73e93a4b1708cdaa5ed286c45c2b75a88ef6b'
  says: the approver is the owner's account
  for:
  - action
  - evidence-2
- id: ownereoa
  code: '0x73c73e93a4b1708cdaa5ed286c45c2b75a88ef6b'
  is: empty
  says: the owner and approver account has no code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x73c73e93a4b1708cdaa5ed286c45c2b75a88ef6b'
  is: 27
  says: the owner and approver account has sent 27 transactions
  for:
  - notes
- id: usdc
  call: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  fn: usdc()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's token is USDC
  for:
  - what
- id: usdcbal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  is: '0'
  says: the vault holds no USDC
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  is: '0'
  says: the vault holds no ETH
  for:
  - what
- id: paused
  call: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - what
- id: maxamt
  call: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  fn: maxAmount()(uint256)
  is: '10000000000'
  says: at most 10,000 USDC per transaction
  for:
  - notes
- id: minamt
  call: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  fn: minAmount()(uint256)
  is: '1000000'
  says: at least 1 USDC per transaction
  for:
  - notes
- id: ownerfns
  source: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  file: project/contracts/Unibridgevault.sol
  lines:
  - 96
  - 110
  has: function unpause() external onlyOwner { _unpause(); }
  says: the owner's functions set the approver, the limits and the pause
  for:
  - notes
- id: deposit
  source: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  file: project/contracts/Unibridgevault.sol
  lines:
  - 52
  - 54
  has: function deposit(uint256 amount) external whenNotPaused nonReentrant {
  says: a user can deposit by a direct call after an approve
  for:
  - notes
- id: allgas
  source: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  file: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recover calls the ecrecover builtin with all remaining gas
  for:
  - notes
- id: before
  code: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  is: empty
  at: 26365138
  says: no code at the address at block 26,365,138
  for:
  - notes
- id: deployed
  code: '0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a'
  is: contract
  at: 26365139
  says: the vault's code is present at block 26,365,139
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
- who: r-cfef0dda, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UniBridgeVault 0xcfef0dda: withdraw recovers an EIP-712 approval with OZ ECDSA.recover and requires
    it to equal the stored approver; a zero recovery reverts, so withdrawals stop if the approver''s account moves
    to real code. The owner can replace the approver with setApprover (onlyOwner). At block 26,438,999 the owner
    and the approver are both 0x73c7...ef6b, an account without code (nonce 27), with no pending owner. The vault
    is live: not paused, holds no USDC and no ETH, and its code first appears at block 26,365,139. There is no ERC-1271
    path and no owner function that moves USDC out. Rated INFORMATIONAL, PQ-17 rotate-signer-before-migrating, impact
    liveness, whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified withdraw and setApprover code plus pinned checks establish the unpaused ECDSA-only withdrawal path, replaceable approver and stated balances; no duplicate exists."
  claims: "9bda41f5e43dae0dc1ee7d7e026aa3a3df5a6be4c37f8605550421529dac806e"
related: []
---

## What happens

This vault releases USDC only against an ECDSA signature from its stored approver, which the owner can replace. If the approver's account takes real code, withdrawals revert until a new approver is set; an EIP-7702 delegation keeps working. At the block it is not paused and holds no USDC and no ETH.

## Evidence

- [withdraw](https://etherscan.io/address/0xcfef0ddaa6c7fb18f2bfde0951c5401c2fdaf46a#code) recovers the signed approval with ECDSA and requires it to match the stored approver.
- The [owner](https://etherscan.io/address/0x73c73e93a4b1708cdaa5ed286c45c2b75a88ef6b), an account without code that is also the approver, can replace the approver with setApprover.

## Reviewer notes

### Mechanism

withdraw(amount, ref, deadline, signature) checks the deadline, the amount limits and that ref is unused, builds the EIP-712 digest of (caller, amount, ref, deadline) and requires OpenZeppelin ECDSA.recover(digest, signature) == approver, then marks ref used and transfers USDC to the caller. ECDSA.recover calls the ecrecover builtin with all remaining gas and reverts ECDSAInvalidSignature when it returns zero, which is what EIP-8151 returns for a signer with real code. approver is a storage slot written by the constructor and by setApprover (onlyOwner, non-zero). At block 26,438,999 the owner and the approver are both 0x73c7...ef6b, an account without code that has sent 27 transactions; no ownership transfer is pending; the vault is not paused, holds no USDC and no ETH, and runs with limits of 1 to 10,000 USDC per transaction. The vault's code first appears at block 26,365,139.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an approver with code: withdraw uses ECDSA.recover only (contract lines 86-89).
- Ruled out: the same act by a direct call: the owner's functions are setApprover, setLimits, pause and unpause (lines 96-110); none moves USDC out, so a release needs the approver's signature.
- Ruled out: depositWithPermit: it relies on USDC's own permit and ignores its failure; deposit after an approve does the same deposit by a direct call (lines 52-54).
- Ruled out: a gas budget fixed in code: recover calls the ecrecover builtin, which forwards all gas (ECDSA line 148).
- Ruled out: an unused implementation: the address is a standalone contract, not a proxy, with its own owner and approver set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

---
id: batcher-384ee3a6-rotate-signer-before-migrating
format: 2
title: Batcher deposit approvals stop if the authority key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authority account takes real code; governance can replace the authority first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x384ee3a6e28067fd59f955b29610607652218dba'
  name: Batcher
  code: verified
  code_url: https://etherscan.io/address/0x384ee3a6e28067fd59f955b29610607652218dba#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 100
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verification authority with setAuthority before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x384ee3a6e28067fd59f955b29610607652218dba'
  file: contracts/Batcher/EIP712.sol
  lines:
  - 38
  - 39
  has: 'require(signer == authority, "ECDSA: Invalid authority");'
  says: the recovered signer must equal the authority passed in
  for:
  - evidence-1
  - justification
  - what
- id: check
  source: '0x384ee3a6e28067fd59f955b29610607652218dba'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 308
  - 316
  has: verificationAuthority
  says: validDeposit checks the signature against the stored verificationAuthority when the flag is on
  for:
  - what
- id: ledger
  source: '0x384ee3a6e28067fd59f955b29610607652218dba'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 74
  - 91
  has: depositLedger[msg.sender] = depositLedger[msg.sender] + (amountIn);
  says: depositFunds checks the signature, then records the deposit for the depositor
  for:
  - whose
- id: setauth
  source: '0x384ee3a6e28067fd59f955b29610607652218dba'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 328
  - 334
  has: verificationAuthority = authority;
  says: governance can replace the authority with setAuthority
  for:
  - action
  - justification
  - what
- id: flag
  call: '0x384ee3a6e28067fd59f955b29610607652218dba'
  fn: checkValidDepositSignature()(bool)
  is: 'true'
  says: the deposit signature check is on at the block
  for:
  - what
- id: auth
  call: '0x384ee3a6e28067fd59f955b29610607652218dba'
  fn: verificationAuthority()(address)
  is: '0x687f4304df62449dbc6c95fe9a8cb1153d40d42e'
  says: the stored verification authority
  for:
  - what
- id: authcode
  code: '0x687f4304df62449dbc6c95fe9a8cb1153d40d42e'
  is: empty
  says: the authority has no code at the block
  for:
  - what
- id: gov
  call: '0x384ee3a6e28067fd59f955b29610607652218dba'
  fn: governance()(address)
  is: '0x6b29610d6c6a9e47812be40f1335918bd63321bf'
  says: governance, read from the vault, is set
  for:
  - action
  - justification
  - what
- id: pending
  call: '0x384ee3a6e28067fd59f955b29610607652218dba'
  fn: pendingDeposit()(uint256)
  is: '100000000'
  says: 100 USDC of deposits are pending for depositors
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x384ee3a6e28067fd59f955b29610607652218dba'
  is: '100000000'
  says: the batcher holds 100 USDC, equal to the pending deposits
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-384ee3a6-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: depositFunds (Batcher.sol line 74) calls validDeposit, which, while checkValidDepositSignature
    is true (true at the block), requires verifySignatureAgainstAuthority (EIP712.sol lines 14-43) to return true:
    it recovers an EIP-712 signature over the caller''s address with ECDSA.recover and requires it to equal verificationAuthority.
    setAuthority and setDepositSignatureCheck (lines 328-346) are governance-only; governance is read from the vault
    and is a contract at the block. Withdrawals (initiateWithdrawal, completeWithdrawal, claimTokens) need no signature.
    INFORMATIONAL PQ-17 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran true: deposits need an ECDSA signature from a stored authority with no code, and live governance can replace it with setAuthority. PQ-17 at INFORMATIONAL with liveness impact follows the rules, and withdrawals need no signature."
  claims: "fac920bb40276fc15efe474801b625daef8a0a6a8a1c238468925c1717de4d5f"
related: []
---

## What happens

This batcher takes USDC deposits only with an ECDSA signature from a stored verification authority, a key with no code at the block. If that key's account takes real code, deposits fail; an EIP-7702 delegation keeps working, and governance can set a new authority.

## Evidence

- [verifySignatureAgainstAuthority](https://etherscan.io/address/0x384ee3a6e28067fd59f955b29610607652218dba#code) recovers the signer with ECDSA and requires it to equal the stored authority.

## Reviewer notes

### Mechanism

depositFunds (Batcher.sol line 74) calls validDeposit, which, while checkValidDepositSignature is true (true at the block), requires verifySignatureAgainstAuthority (EIP712.sol lines 14-43) to return true: it recovers an EIP-712 signature over the caller's address with ECDSA.recover and requires it to equal verificationAuthority. setAuthority and setDepositSignatureCheck (lines 328-346) are governance-only; governance is read from the vault and is a contract at the block. Withdrawals (initiateWithdrawal, completeWithdrawal, claimTokens) need no signature. The batcher holds 100 USDC, equal to pendingDeposit, owed to depositors through depositLedger.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authority with code: verifySignatureAgainstAuthority has none (EIP712.sol lines 38-40).
- Ruled out: a fixed gas amount: ECDSA.recover uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: an unset key: verificationAuthority is a live account with nonce 59 at the block.
- Ruled out: withdrawals: they take no signature, so users' funds can still leave.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: batcher-aba4e170-rotate-signer-before-migrating
format: 2
title: Batcher deposit signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Deposits fail if the check is on and the signer has real code; governance can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaba4e1702179c068ada0a05a597fad3183381937'
  name: Batcher
  code: verified
  code_url: https://etherscan.io/address/0xaba4e1702179c068ada0a05a597fad3183381937#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verification authority with setAuthority before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xaba4e1702179c068ada0a05a597fad3183381937'
  file: contracts/Batcher/EIP712.sol
  lines:
  - 39
  - 40
  has: 'require(signer == authority, "ECDSA: Invalid authority");'
  says: the recovered signer must equal the authority passed in
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xaba4e1702179c068ada0a05a597fad3183381937'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 366
  - 373
  has: verificationAuthority
  says: when checkValidDepositSignature is on, deposits require a signature from the stored verificationAuthority
  for:
  - justification
  - what
- id: setauth
  source: '0xaba4e1702179c068ada0a05a597fad3183381937'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 386
  - 391
  has: verificationAuthority = authority;
  says: setAuthority, gated by governance, replaces the authority
  for:
  - action
  - evidence-2
  - justification
- id: setcheck
  source: '0xaba4e1702179c068ada0a05a597fad3183381937'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 406
  - 408
  has: checkValidDepositSignature = enabled;
  says: governance turns the deposit signature check on or off
  for:
  - evidence-2
  - what
- id: 'off'
  call: '0xaba4e1702179c068ada0a05a597fad3183381937'
  fn: checkValidDepositSignature()(bool)
  is: false
  says: the deposit signature check is off at the block
  for:
  - what
- id: auth
  call: '0xaba4e1702179c068ada0a05a597fad3183381937'
  fn: verificationAuthority()(address)
  is: '0x687f4304df62449dbc6c95fe9a8cb1153d40d42e'
  says: the stored authority key
  for:
  - action
- id: auth-code
  code: '0x687f4304df62449dbc6c95fe9a8cb1153d40d42e'
  is: empty
  says: the authority account has no code at the block
  for:
  - notes
- id: gov
  call: '0xaba4e1702179c068ada0a05a597fad3183381937'
  fn: governance()(address)
  is: '0xae75b29ade678372d77a8b41225654138a7e6ff1'
  says: the governance address that can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gov-code
  code: '0xae75b29ade678372d77a8b41225654138a7e6ff1'
  is: delegation
  says: governance is an account with an EIP-7702 delegation, not real code
  for:
  - action
  - justification
  - what
- id: gov-nonce
  nonce: '0xae75b29ade678372d77a8b41225654138a7e6ff1'
  min: 1906
  says: governance has sent 1,906 transactions, so it is live
  for:
  - notes
- id: vault
  call: '0xaba4e1702179c068ada0a05a597fad3183381937'
  fn: vaultInfo()(address,address,uint256)
  is:
  - '0xa1c7345503a008a9fdf660393a3a8f9448c61f2a'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 2005000000000
  says: the vault and its want token, USDC
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaba4e1702179c068ada0a05a597fad3183381937'
  is: 1000000
  says: the Batcher holds 1 USDC
  for:
  - whose
- id: pending
  call: '0xaba4e1702179c068ada0a05a597fad3183381937'
  fn: pendingDeposit()(uint256)
  is: 1000000
  says: that 1 USDC is a user's pending deposit
  for:
  - whose
- id: ledger
  call: '0xa1c7345503a008a9fdf660393a3a8f9448c61f2a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaba4e1702179c068ada0a05a597fad3183381937'
  is: 10000000
  says: the Batcher also holds 10,000,000 base units of the vault's shares
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aba4e170, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): the Batcher checks deposit signatures against one stored
    authority key with ECDSA only; live governance can replace it with setAuthority. The check is off at the block
    (setDepositSignatureCheck), which the card states. Holds 1 USDC of pending user deposits. Refuter agreed; no
    corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; one stored authority key replaceable by live governance, with the check off at the block as stated: a PQ-17 notice at INFORMATIONAL."
  claims: "51d8bc91bde6aa1526180b5334014df8dfddbc745550967df600bc8a5d13645e"
related: []
---

## What happens

This Batcher queues USDC deposits for a vault and, when its deposit check is on, requires a signature from a stored authority key. The check is off at this block, so deposits need no signature; governance can turn it back on. If it is on and the key's account has real code, deposits fail.

## Evidence

- [verifySignatureAgainstAuthority](https://etherscan.io/address/0xaba4e1702179c068ada0a05a597fad3183381937#code) recovers the signer with ECDSA and requires it to equal the stored authority.
- [setAuthority](https://etherscan.io/address/0xaba4e1702179c068ada0a05a597fad3183381937#code) lets the vault's governance replace the authority; setDepositSignatureCheck turns the check on or off.

## Reviewer notes

### Mechanism

depositFunds calls validDeposit (Batcher.sol 362-378), which, when checkValidDepositSignature is true, calls verifySignatureAgainstAuthority (EIP712.sol 14-43): it builds an EIP-712 hash of deposit(address owner) for the recipient, recovers with OpenZeppelin ECDSA.recover and requires the result to equal verificationAuthority. setAuthority (386-392) and setDepositSignatureCheck (406-409) are gated by onlyGovernance, which reads governance() from the vault. At the block checkValidDepositSignature is false, verificationAuthority is an account with no code, and governance is an account holding an EIP-7702 delegation with nonce 1906, so it can still act. Withdrawals, claims and cancellations (initiateWithdrawal, completeWithdrawal, cancelWithdrawal, claimTokens) need no signature, so no funds lock if the key stops counting.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authority with code: verifySignatureAgainstAuthority has none (EIP712.sol 39-42).
- Ruled out: path closed for good: the check is off at the block, but governance is a live account and setDepositSignatureCheck can turn it back on.
- Ruled out: a gas amount fixed in the code: ECDSA.recover calls the precompile with all gas; no replays are listed for this code.
- Ruled out: funds locked: the withdrawal and claim functions need no signature, and governance has a sweep (Batcher.sol 413-419).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

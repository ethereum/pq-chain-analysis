---
id: creditrefund-bf115497-rotate-signer-before-migrating
format: 2
title: Credit refund signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code unprepared; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf1154974fe705a7a64ecdaf424dc391781067d6'
  name: CreditRefund
  code: verified
  code_url: https://etherscan.io/address/0x4c073f183f4d97aff1b895104c14d8a2f496f6f6#code
  proxy_of: '0x4c073f183f4d97aff1b895104c14d8a2f496f6f6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x850ea2e1745edd7f567a9fca2a53f05a13d1aff5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with changeSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4c073f183f4d97aff1b895104c14d8a2f496f6f6'
  file: contracts/CreditRefund.sol
  line: 150
  has: ECDSA.recover(
  says: creditRefund recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x4c073f183f4d97aff1b895104c14d8a2f496f6f6'
  file: contracts/CreditRefund.sol
  lines:
  - 148
  - 168
  has: revert InvalidSignature();
  says: the refund reverts unless the recovered address equals signerWallet
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x4c073f183f4d97aff1b895104c14d8a2f496f6f6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: pull
  source: '0x4c073f183f4d97aff1b895104c14d8a2f496f6f6'
  file: contracts/CreditRefund.sol
  line: 171
  has: token.safeTransferFrom(msg.sender, treasuryWallet, amount);
  says: the refund moves the caller's tokens to the treasury
  for:
  - what
- id: guard-enabled
  source: '0x4c073f183f4d97aff1b895104c14d8a2f496f6f6'
  file: contracts/CreditRefund.sol
  lines:
  - 128
  - 130
  has: if (!refundEnabled) {
  says: refunds require the enable flag
  for:
  - what
- id: setter
  source: '0x4c073f183f4d97aff1b895104c14d8a2f496f6f6'
  file: contracts/CreditRefund.sol
  lines:
  - 184
  - 196
  has: signerWallet = newSigner;
  says: changeSigner, onlyOwner, replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: signer
  call: '0xbf1154974fe705a7a64ecdaf424dc391781067d6'
  fn: signerWallet()(address)
  args: []
  is: '0xa8338dced99c51922a32f1dee5a13615befd4e78'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0xa8338dced99c51922a32f1dee5a13615befd4e78'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: enabled
  call: '0xbf1154974fe705a7a64ecdaf424dc391781067d6'
  fn: refundEnabled()(bool)
  args: []
  is: 'true'
  says: refunds are enabled at the block
  for:
  - what
- id: owner
  call: '0xbf1154974fe705a7a64ecdaf424dc391781067d6'
  fn: owner()(address)
  args: []
  is: '0x850ea2e1745edd7f567a9fca2a53f05a13d1aff5'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x850ea2e1745edd7f567a9fca2a53f05a13d1aff5'
  is: 28
  says: the owner is an account that has sent transactions
  for:
  - action
- id: setter-owner
  call: '0xbf1154974fe705a7a64ecdaf424dc391781067d6'
  data: '0xaad2b7230000000000000000000000001111111111111111111111111111111111111111'
  from: '0x850ea2e1745edd7f567a9fca2a53f05a13d1aff5'
  is: 0x
  says: changeSigner succeeds from the owner
  for:
  - action
  - evidence-1
  - justification
- id: setter-other
  call: '0xbf1154974fe705a7a64ecdaf424dc391781067d6'
  data: '0xaad2b7230000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: changeSigner reverts from anyone else
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbf1154974fe705a7a64ecdaf424dc391781067d6'
  is: '0'
  says: the proxy holds no ETH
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
- who: r-bf115497, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 migration notice, INFORMATIONAL (was LOW); CreditRefund proxy, signerWallet set, refunds
    enabled, owner can changeSigner; holds nothing; refuter agrees'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: creditRefund (CreditRefund.sol:148-168) reverts unless ECDSA.recover equals stored signerWallet; changeSigner (184-196) is onlyOwner; no ERC-1271 or direct path; refunds enabled; no other card."
  claims: "910dab1aaf3610858d2dd2271d318551c27639e8ed2e748d62fdba4107707cb7"
related: []
---

## What happens

This contract records a user's credit refund only with an ECDSA signature from one stored signer, and moves the user's tokens to the treasury. Refunds are enabled. If the signer's account moves to real code, every refund fails; an EIP-7702 delegation keeps working.

## Evidence

- [creditRefund](https://etherscan.io/address/0x4c073f183f4d97aff1b895104c14d8a2f496f6f6#code) recovers the signature with ECDSA and requires it to match signerWallet; the owner can replace it with changeSigner.

## Reviewer notes

### Mechanism

The proxy delegates to CreditRefund. creditRefund (lines 119-180) requires refundEnabled, the caller not blacklisted, the deadline not passed, a nonzero amount and the caller's running total within totalAmount; it then recovers an EIP-191 signature over (caller, deadline, token, totalAmount, amount) with OpenZeppelin ECDSA.recover, which calls ecrecover, and reverts unless the result equals signerWallet (lines 148-168). It then adds the amount and pulls the tokens from the caller to treasuryWallet (lines 170-171). changeSigner (lines 184-196) is onlyOwner and sets a new nonzero signer. The owner can also upgrade (UUPS, _authorizeUpgrade onlyOwner) and toggle refunds with enableBuy. At the block: signerWallet 0xa833...4e78 (no code, nonce 0, presumed live), owner 0x850e...aff5 (no code, nonce 28), no pending owner, refunds enabled; changeSigner succeeds from the owner and reverts from anyone else in simulated calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for a signer with code: creditRefund compares only the recovered address with signerWallet (lines 148-168).
- Ruled out: A direct path without a signature: no other function records a refund; the owner functions set the signer, treasury, blacklist and the enable flag only.
- Ruled out: A fixed gas amount: OpenZeppelin ECDSA uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: A closed path: refundEnabled is true and the signer is set at the block; the deadline and totals are per signature and per user.
- Ruled out: Unused implementation: this address is the proxy users call; its implementation slot points at 0x4c07...f6f6 and its own state is initialized (owner, signer, treasury set).
- Ruled out: Value: the contract does not keep tokens; creditRefund moves them from the caller straight to the treasury (line 171), and it holds 0 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

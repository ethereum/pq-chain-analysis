---
id: bank-4c990630-fixed-signer
format: 2
title: SIDUS claims stop if their fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the token claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c99063015b02275aff16ed40965ee4eacd61d66'
  name: Bank
  code: verified
  code_url: https://etherscan.io/address/0x4c99063015b02275aff16ed40965ee4eacd61d66#code
  copies: 2
  family: '18722cae33dc5dc3ea4fe479ef4e70f4'
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new claim contract with a new signer before moving the trusted signer's account to real code.
evidence_level: source
checks:
- id: immutable
  source: '0x4c99063015b02275aff16ed40965ee4eacd61d66'
  file: src/BankClaimOnce.sol
  line: 12
  has: address immutable public trustedSigner;
  says: the signer is an immutable, set once in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x4c99063015b02275aff16ed40965ee4eacd61d66'
  file: src/BankClaimOnce.sol
  line: 44
  has: address signer = msgForSign.recover(signature);
  says: withdraw recovers the claim's signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x4c99063015b02275aff16ed40965ee4eacd61d66'
  file: src/BankClaimOnce.sol
  line: 47
  has: require(signer == trustedSignerAddress, "incorrect signer");
  says: the recovered signer must equal trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: once
  source: '0x4c99063015b02275aff16ed40965ee4eacd61d66'
  file: src/BankClaimOnce.sol
  line: 33
  has: require(!alreadyWithdraw[msg.sender], "Already withdraw");
  says: each caller claims once
  for:
  - what
- id: pull
  source: '0x4c99063015b02275aff16ed40965ee4eacd61d66'
  file: src/BankClaimOnce.sol
  line: 51
  has: IERC20(token).safeTransferFrom(wallet, msg.sender, amount);
  says: the claim pulls tokens from the operator's wallet
  for:
  - what
  - whose
- id: symbol
  call: '0x549020a9cb845220d66d3e9c6d9f9ef61c981102'
  fn: symbol()(string)
  is: SIDUS
  says: the claimed token is SIDUS
  for:
  - what
- id: paused
  call: '0x4c99063015b02275aff16ed40965ee4eacd61d66'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - what
- id: signer
  call: '0x4c99063015b02275aff16ed40965ee4eacd61d66'
  fn: trustedSigner()(address)
  is: '0x10613f1b1d3e221cfa136655d07838ba5fa2e1e8'
  says: the trusted signer at the block
  for:
  - action
- id: signer-code
  code: '0x10613f1b1d3e221cfa136655d07838ba5fa2e1e8'
  is: empty
  says: the signer has no code yet
  for:
  - notes
- id: "who-sends"
  source: "0x4c99063015b02275aff16ed40965ee4eacd61d66"
  file: "src/BankClaimOnce.sol"
  line: 33
  has: "require(!alreadyWithdraw[msg.sender], \"Already withdraw\");"
  says: "withdraw acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-4c990630, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bank (verified): claims pay SIDUS from an operator wallet''s allowance only on an ECDSA signature
    by trustedSigner, set once at deployment with no setter, no ERC-1271 path; not paused, and the wallet (plain)
    holds 217M SIDUS and allows 917M, so the path is live; only withdraw moves tokens otherwise. Re-rated from MEDIUM
    to INFORMATIONAL PQ-17. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (BankClaimOnce.sol:44-47) requires ECDSA recovery to equal immutable trustedSigner (line 12, set line 22); no setter or other payout path; node shows unpaused, signer codeless"
  claims: "38d0213947228d22e7cee1a606943bd2967c2a83fb9ab557dd6174ae7b632ace"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers ECDSA and requires immutable trustedSigner (lines 12, 44-47), no setter; not paused at block, wallet funded; signer has no code; claimants lose, unfixed third-party"
  claims: "4aeefd12cd6c4c0985506b9b9d6f7880ad5b26eb241e35395c91301d46982e9e"
related: []
---

## What happens

This contract pays each caller one SIDUS claim from the operator's wallet when the claim is signed by a signer fixed at deployment. It is not paused. If the signer's account takes real code, every claim fails. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x4c99063015b02275aff16ed40965ee4eacd61d66#code) recovers the claim's signature with ECDSA and requires the immutable trustedSigner.

## Reviewer notes

### Mechanism

withdraw (BankClaimOnce.sol, lines 28-53) hashes (this, amount, msg.sender, chainid, pid), recovers the signer with OpenZeppelin ECDSA (the ecrecover builtin, all gas forwarded) and requires it to equal trustedSigner, an immutable set in the constructor (lines 12, 22). It then marks the caller and pulls the amount of the token from wallet with safeTransferFrom. The admin can change token and wallet (lines 63-69) and pause, but no function changes trustedSigner. At the block: not paused, signer 0x10613f1b... has no code and nonce 0, wallet 0x887d79a1... (no code) holds 2.17e26 SIDUS and allows this contract 9.17e26. Amended text: claimants need the key's signature and lose the token claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or second path: withdraw has none; the signer cannot claim for a user by a direct call (lines 28-53).
- Ruled out: fixed gas: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards all gas.
- Ruled out: path closed: not paused, the allowance and wallet balance are non-zero at the block.
- Ruled out: key unset: trustedSigner is a non-zero address with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

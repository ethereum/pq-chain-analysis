---
id: stablecoinv2-ce24439f-signed-shortcut-lost
format: 2
title: United Stables holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a holder moves its account to real code; approve and transfer by direct call stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce24439f2d9c6a2289f741120fe202248b666666'
  name: StablecoinV2
  code: verified
  code_url: https://etherscan.io/address/0xbef21313c69c009fd7d9510a8d3a481a32473dfc#code
  proxy_of: '0xbef21313c69c009fd7d9510a8d3a481a32473dfc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x36124fa57e049846e9dc181c8caa31a3c5da4e9c'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Tell holders that permit stops for accounts with real code: approve directly, and answer ERC-1271 for signed
  transfers.'
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xbef21313c69c009fd7d9510a8d3a481a32473dfc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twa-sc
  source: '0xbef21313c69c009fd7d9510a8d3a481a32473dfc'
  file: src/StablecoinV2.sol
  line: 232
  has: SignatureCheckerUpgradeable.isValidSignatureNow(from, digest, signature)
  says: signed transfers check the payer's signature through SignatureChecker
  for:
  - evidence-2
  - what
- id: oz-version
  source: '0xbef21313c69c009fd7d9510a8d3a481a32473dfc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/SignatureCheckerUpgradeable.sol
  line: 2
  has: last updated v4.8.0
  says: the SignatureChecker is OpenZeppelin 4.8.0
  for:
  - evidence-2
- id: sc-ecdsa-first
  source: '0xbef21313c69c009fd7d9510a8d3a481a32473dfc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/SignatureCheckerUpgradeable.sol
  lines:
  - 30
  - 33
  has: ECDSAUpgradeable.tryRecover(hash, signature)
  says: SignatureChecker tries ECDSA first and accepts when it recovers the payer
  for:
  - evidence-2
  - what
- id: sc-1271
  source: '0xbef21313c69c009fd7d9510a8d3a481a32473dfc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/SignatureCheckerUpgradeable.sol
  lines:
  - 35
  - 40
  has: IERC1271Upgradeable.isValidSignature.selector
  says: when ECDSA does not match, it asks the payer through ERC-1271
  for:
  - action
  - evidence-2
  - what
- id: enabled
  call: '0xce24439f2d9c6a2289f741120fe202248b666666'
  fn: eip7598EnableFlag()(bool)
  is: true
  says: signed transfers are switched on at the block
  for:
  - what
- id: not-paused
  call: '0xce24439f2d9c6a2289f741120fe202248b666666'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: transfer-from
  source: '0xbef21313c69c009fd7d9510a8d3a481a32473dfc'
  file: src/StablecoinV2.sol
  line: 241
  has: _transfer(from, to, value);
  says: a signed transfer moves the payer's own tokens
  for:
  - whose
- id: approve
  source: '0xbef21313c69c009fd7d9510a8d3a481a32473dfc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets an allowance by direct call, without a signature
  for:
  - action
  - justification
- id: transfer
  source: '0xbef21313c69c009fd7d9510a8d3a481a32473dfc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 118
  - 120
  has: _transfer(owner, to, amount);
  says: transfer moves the caller's own tokens by direct call, without a signature
  for:
  - justification
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-ce24439f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: United Stables proxy running StablecoinV2 0xbef21313 (about 503.65M supply): permit is ECDSA
    only (OpenZeppelin ERC20Permit 4.8, lines 71-72); signed transfers (line 232) use SignatureChecker 4.8.0, ECDSA
    first and ERC-1271 only after (lines 30-40), so a migrated holder keeps them only if its code answers ERC-1271.
    Live: eip7598EnableFlag true, not paused; the owner can switch either. Direct approve and transfer stay. Re-rated
    LOW to INFORMATIONAL, PQ-19. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ECDSA only (ERC20Permit 4.8); signed transfers via SignatureChecker 4.8.0 ECDSA first then 1271; both on (flag true, not paused)"
  claims: "80c824f50e3883c170f2705edf245f54f7a053ed8ea8772a8b2e91c6a0ced057"
related: []
---

## What happens

United Stables takes approvals by permit and transfers by signed authorization, both checked with ECDSA; both are on. A holder whose account takes real code loses permit, and signed transfers unless its code answers ERC-1271. An EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xbef21313c69c009fd7d9510a8d3a481a32473dfc#code) accepts only an ECDSA signature that recovers the owner.
- [Signed transfers](https://etherscan.io/address/0xbef21313c69c009fd7d9510a8d3a481a32473dfc#code) try ECDSA first and then ask the payer through ERC-1271.

## Reviewer notes

### Mechanism

The proxy runs StablecoinV2. permit (OpenZeppelin ERC20PermitUpgradeable 4.8, lines 56-75) recovers the owner with ECDSAUpgradeable.recover and requires it to equal owner; there is no ERC-1271 path. transferWithAuthorization and receiveWithAuthorization (StablecoinV2 lines 82-174) call _transferOrReceiveWithAuthorization, which checks the window, the per-payer nonce, then SignatureCheckerUpgradeable.isValidSignatureNow(from, digest, signature) (line 232). That library is OpenZeppelin 4.8.0 (line 2): it tries ECDSA first (lines 30-33) and falls back to an ERC-1271 staticcall to the payer (lines 35-40). Under EIP-8151 the ECDSA recovery of an account with real code fails, so permit refuses it and signed transfers depend on its new code answering ERC-1271. Guards at the block: eip7598EnableFlag is true (owner can toggle it, lines 58-70), paused() is false (owner can pause), _transfer and _approve also check frozen accounts. The path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: permit has no ERC-1271 path (lines 56-75); signed transfers do, but only after ECDSA fails, so a holder whose new code does not answer ERC-1271 loses them.
- Ruled out: path-closed: eip7598EnableFlag is true and paused() is false at the block, so both paths are live.
- Ruled out: direct-path: approve and transfer by direct call (ERC20Upgradeable lines 118-145) need no signature, so nothing is locked: a notice, not a rated finding.
- Ruled out: breaks-by-itself: no fixed gas on the recovery; ECDSA library calls ecrecover with all gas, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

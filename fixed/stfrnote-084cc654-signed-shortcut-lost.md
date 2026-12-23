---
id: stfrnote-084cc654-signed-shortcut-lost
format: 2
title: STFR note holder loses permit approvals if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder or issuer moves its account to real code; approve and forcedTransfer still work directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x084cc6541f79bf5403eca3fad370e77c010111d4"
  name: "STFRNote"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x084cc6541f79bf5403eca3fad370e77c010111d4#code
  proxy_of: "0xf8148f937e1cf55a897fa5c6e7a4c1cdb97d1e30"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5a3831bee3bd5b15ef3766231e15c5159d02e0e3"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Approve spenders directly, not by permit, once a holder's or issuer's account has real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x084cc6541f79bf5403eca3fad370e77c010111d4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f8148f937e1cf55a897fa5c6e7a4c1cdb97d1e30'
  says: the token's EIP-1967 slot names the STFRNote logic 0xf8148f93
  for:
  - what
- id: permit-recover
  source: '0xf8148f937e1cf55a897fa5c6e7a4c1cdb97d1e30'
  file: contracts/extensions/permit/ERC20PermitExtraSignerUpgradeable.sol
  lines:
  - 98
  - 102
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and checks it with _isAuthorizedPermitSigner
  for:
  - what
  - evidence-1
- id: permit-who
  source: '0xf8148f937e1cf55a897fa5c6e7a4c1cdb97d1e30'
  file: contracts/base/token/TokenUpgradeable.sol
  lines:
  - 154
  - 158
  has: 'return issuerTransferOnly ? false : signer == tokenOwner;'
  says: the signer must be an issuer, or the holder when issuer-only mode is off
  for:
  - what
  - evidence-1
- id: mode
  call: '0x084cc6541f79bf5403eca3fad370e77c010111d4'
  fn: transferLimit()(bool,uint256)
  is: [false, 100]
  says: issuer-only mode is off, so holders may approve and sign permits themselves
  for:
  - justification
  - evidence-2
- id: approve-direct
  source: '0xf8148f937e1cf55a897fa5c6e7a4c1cdb97d1e30'
  file: contracts/base/token/TokenUpgradeable.sol
  lines:
  - 121
  - 125
  has: if (!isIssuer(_msgSender()) && issuerTransferOnly) revert ITokenTransferLimit.IssuerTransferOnly();
  says: approve is a direct call that needs no signature
  for:
  - justification
  - action
  - evidence-2
- id: forced-direct
  source: '0xf8148f937e1cf55a897fa5c6e7a4c1cdb97d1e30'
  file: contracts/base/token-core/TokenCoreUpgradeable.sol
  line: 135
  has: function forcedTransfer(address from, address to, uint256 amount) external onlyIssuer {
  says: an issuer moves holders' tokens by a direct call
  for:
  - justification
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; permit recovers with ECDSA only and approve stays a direct call with issuer-only mode off."
  claims: "933dbe6220b8c24fda5d48cf212425c00206c2f119d9ed76abc6336246f0e6e8"
related: []
---

## What happens

This note token takes EIP-2612 permits signed with ECDSA by the holder or by an issuer on the holder's behalf. If the
signer's account takes real code, its permits stop; holders can still call approve, and issuers forcedTransfer. An
EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf8148f937e1cf55a897fa5c6e7a4c1cdb97d1e30#code) accepts only an ECDSA signature of an issuer or the holder, with no ERC-1271 branch.
- [approve](https://etherscan.io/address/0xf8148f937e1cf55a897fa5c6e7a4c1cdb97d1e30#code) needs no signature, and issuer-only mode is off on this token.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for the STFRNote logic 0xf8148f93. permit (ERC20PermitExtraSignerUpgradeable,
lines 81-105) recovers the signer with OpenZeppelin's ECDSA.recover and asks _isAuthorizedPermitSigner (TokenUpgradeable,
lines 151-159): an issuer always passes; the holder passes when issuer-only mode is off. approve (lines 121-126) is a
direct call, and forcedTransfer (TokenCoreUpgradeable, line 135) lets an issuer move tokens directly. Under EIP-8151 a
signer whose account has real code is not recovered, so only the permit route is lost.

### Checks

- eth_getCode at block 26,590,000: 134 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xf8148f937e1cf55a897fa5c6e7a4c1cdb97d1e30
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x5a3831bee3bd5b15ef3766231e15c5159d02e0e3
- the verified source of 0xf8148f937e1cf55a897fa5c6e7a4c1cdb97d1e30 can upgrade: _authorizeUpgrade in TokenUpgradeable does not always revert
- Sourcify/Blockscout for 0x084cc6541f79bf5403eca3fad370e77c010111d4: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xf8148f937e1cf55a897fa5c6e7a4c1cdb97d1e30: verified, name STFRNote
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: symbol PRFT, total supply 1e8 base units; transferLimit (false, 100); owner 0x5a38...e0e3.
- If issuer-only mode is switched on, holders cannot approve at all, by permit or directly; issuers keep forcedTransfer. Nothing is locked by EIP-8151.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified logic (task #558, row 119).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): read in full against the verified source.

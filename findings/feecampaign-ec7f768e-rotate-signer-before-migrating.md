---
id: feecampaign-ec7f768e-rotate-signer-before-migrating
format: 2
title: Fee campaign deposits stop if the verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier key's account takes real code; the admin can set a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec7f768eff185fa04043d6f29dd098a05dd8a332'
  name: FeeCampaign
  code: verified
  code_url: https://etherscan.io/address/0xe8a9d2704dac0c11fcc96372d4f6a3f79e6917db#code
  proxy_of: '0xe8a9d2704dac0c11fcc96372d4f6a3f79e6917db'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new verifier with setAdminVerifier before moving the current verifier's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe8a9d2704dac0c11fcc96372d4f6a3f79e6917db'
  file: contracts/FeeCampaign.sol
  line: 111
  has: address recoverAdmin = verifyAdmin.toEthSignedMessageHash().recover(
  says: the approval signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xe8a9d2704dac0c11fcc96372d4f6a3f79e6917db'
  file: contracts/FeeCampaign.sol
  line: 114
  has: return recoverAdmin == adminVerifier;
  says: the recovered address must equal the stored adminVerifier
  for:
  - evidence-1
  - justification
  - what
- id: required
  source: '0xe8a9d2704dac0c11fcc96372d4f6a3f79e6917db'
  file: contracts/FeeCampaign.sol
  line: 83
  has: isAdmin.checkSignature();
  says: DepositFeeCampaign reverts when the signature does not match
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe8a9d2704dac0c11fcc96372d4f6a3f79e6917db'
  file: contracts/FeeCampaign.sol
  lines:
  - 50
  - 53
  has: function setAdminVerifier(address _adminVerifier) external onlyAdmin {
  says: an admin can replace the stored verifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0xe8a9d2704dac0c11fcc96372d4f6a3f79e6917db'
  file: contracts/common/AccessControllerUpgradeable.sol
  line: 13
  has: if (!hasRole(DEFAULT_ADMIN_ROLE, _msgSender())) {
  says: onlyAdmin means holding DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: adminrole
  call: '0xec7f768eff185fa04043d6f29dd098a05dd8a332'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5'
  is: true
  says: 0xef8f…83c5 holds DEFAULT_ADMIN_ROLE on the proxy at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: granted
  logs: '0xec7f768eff185fa04043d6f29dd098a05dd8a332'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24596193
  to: 24596193
  count: 1
  has: ef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5
  says: the deployment granted DEFAULT_ADMIN_ROLE to 0xef8f…83c5
  for:
  - notes
- id: verifier
  storage: '0xec7f768eff185fa04043d6f29dd098a05dd8a332'
  slot: '0x12d'
  is: '0x0000000000000000000000003c9c16022f210d28a72e9fdf4ee8e2a4281b148a'
  says: adminVerifier (slot 301) is 0x3c9c…148a
  for:
  - what
- id: verifiercode
  code: '0x3c9c16022f210d28a72e9fdf4ee8e2a4281b148a'
  is: empty
  says: the verifier account has no code at the block
  for:
  - notes
- id: impl
  storage: '0xec7f768eff185fa04043d6f29dd098a05dd8a332'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e8a9d2704dac0c11fcc96372d4f6a3f79e6917db'
  says: the proxy runs FeeCampaign 0xe8a9…17db
  for:
  - notes
- id: init
  storage: '0xec7f768eff185fa04043d6f29dd098a05dd8a332'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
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
- who: r-ec7f768e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FeeCampaign proxy (row added by this lane): every campaign deposit needs a signature ECDSA-recovered
    to the one stored adminVerifier, no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it
    breaks only if that key''s account takes real code, and the admin (live account, 53 transactions) can set a
    new verifier with setAdminVerifier. Holds 0 ETH. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FeeCampaign.sol:111-114 compares ECDSA.recover with adminVerifier (slot 0x12d = 0x3c9c\u2026148a), line 83 reverts on mismatch, setAdminVerifier (50-53) is onlyAdmin, held by 0xef8f\u202683c5"
  claims: "2c7173cf9cfd861094ab725c172acf5fc3c26d604d719c3e416617bb419c8320"
related: []
---

## What happens

Each campaign fee deposit needs an approval signed by one stored verifier key, checked with ECDSA. If that key's account takes real code, deposits revert until the admin sets a new verifier; an EIP-7702 delegation keeps working.

## Evidence

- [DepositFeeCampaign](https://etherscan.io/address/0xe8a9d2704dac0c11fcc96372d4f6a3f79e6917db#code) recovers the approval with ECDSA and reverts unless it matches the stored verifier.
- The [admin](https://etherscan.io/address/0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5) can replace the verifier with setAdminVerifier.

## Reviewer notes

### Mechanism

The proxy delegates to FeeCampaign (EIP-1967 implementation slot). DepositFeeCampaign (lines 60-97) checks a 10-minute timestamp window and that the campaign is not yet active, then _validateSigAdminForCreateCampaign (lines 99-115) hashes the order, the caller, the campaign, fee, token and timestamp with this address and chain id, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, no ERC-1271) and compares it with adminVerifier (storage slot 301). A mismatch reverts with InvalidSignature (line 83). On success the fee moves from the caller straight to walletAdmin (line 89). setAdminVerifier (lines 50-53) is onlyAdmin (DEFAULT_ADMIN_ROLE). At the block adminVerifier and walletAdmin are both 0x3c9c16022f210d28a72e9fdf4ee8e2a4281b148a, an account with no code and nonce 0; DEFAULT_ADMIN_ROLE is held by 0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5, an account with no code and nonce 53, granted in the deployment transaction. The same admin can upgrade the proxy (_authorizeUpgrade, line 117).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a verifier with code: the signed function uses ECDSA.recover only and no isValidSignature call exists in the contract's sources.
- Ruled out: a direct path without a signature: DepositFeeCampaign is the only function that records a campaign deposit, and it always requires the verifier's signature (line 83).
- Ruled out: an unused address: the proxy is initialized (slot 0 is 1) with its own verifier and admin; the implementation's constructor disables its initializers.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

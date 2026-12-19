---
id: vote-eebbae14-signer-upgrade-only
format: 2
title: Bridge vote settings freeze if the admin signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin signer's account takes real code; only a proxy upgrade can replace that
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13'
  name: Vote
  code: verified
  code_url: https://etherscan.io/address/0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925#code
  proxy_of: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  copies: 1
  upgradeable: 'yes'
  admin: '0x56ae29bca00b3d9d7377b64872bb0554efb9c02d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade the Vote proxy to code that can replace the admin signer, and replace it, before that signer's account
  takes real code.
evidence_level: source
checks:
- id: setenv
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  lines:
  - 49
  - 67
  has: Bridge = IBridge(bridgeAddress_);
  says: adminSetEnv sets the bridge, expiry and threshold after the admin signature check
  for:
  - evidence-1
  - what
- id: threshold
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  lines:
  - 74
  - 84
  has: relayerThreshold = newThreshold;
  says: adminChangeRelayerThreshold sets the threshold after the admin signature check
  for:
  - evidence-1
  - what
- id: recover
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  lines:
  - 398
  - 405
  has: bool res = recoverAddress == superAdminAddress;
  says: the signature is recovered with ECDSA and compared with the stored admin key
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  line: 39
  has: superAdminAddress = 0x0Be3957E303A37372927D0030AC5C2F6B3525836;
  says: initialize is the only place that writes the admin key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: initdone
  storage: '0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized, so initialize cannot run again
  for:
  - action
  - justification
  - what
- id: signer
  storage: '0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13'
  slot: '0x2'
  is: '0x0000000000000000000000000be3957e303a37372927d0030ac5c2f6b3525836'
  says: the stored admin key is 0x0be3...5836
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x0be3957e303a37372927d0030ac5c2f6b3525836'
  is: empty
  says: the admin key's account has no code
  for:
  - evidence-2
- id: nonce
  call: '0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13'
  fn: sigNonce()(uint256)
  is: '2'
  says: two signed admin changes have been accepted
  for:
  - evidence-2
- id: signerrole
  call: '0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x0be3957e303a37372927d0030ac5c2f6b3525836'
  is: 'true'
  says: the signer holds ADMIN_ROLE, so it can call the signed setters itself
  for:
  - notes
- id: pa
  call: '0x56ae29bca00b3d9d7377b64872bb0554efb9c02d'
  fn: getProxyAdmin(address)(address)
  args:
  - '0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13'
  is: '0x56ae29bca00b3d9d7377b64872bb0554efb9c02d'
  says: 0x56ae...9c02d is the ProxyAdmin of this proxy
  for:
  - action
  - what
- id: pa-upgrade
  selector: '0x56ae29bca00b3d9d7377b64872bb0554efb9c02d'
  fn: upgradeAndCall(address,address,bytes)
  says: the ProxyAdmin can upgrade the proxy
  for:
  - action
  - what
- id: pa-owner
  call: '0x56ae29bca00b3d9d7377b64872bb0554efb9c02d'
  fn: owner()(address)
  is: '0xf71a3a38e5c9159885ae7298d013185f495c1971'
  says: the ProxyAdmin's owner is 0xf71a...1971
  for:
  - action
  - justification
- id: owner-code
  code: '0xf71a3a38e5c9159885ae7298d013185f495c1971'
  is: empty
  says: the ProxyAdmin owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0xf71a3a38e5c9159885ae7298d013185f495c1971'
  min: 77
  says: the ProxyAdmin owner has sent transactions and is live
  for:
  - notes
- id: noerc1271
  selector: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - notes
- id: withdraw
  source: '0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925'
  file: contracts/Vote.sol
  lines:
  - 478
  - 489
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: adminWithdraw moves ETH or tokens out without the admin signature
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13'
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
- who: r-eebbae14, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Bridge Vote EIP-1967 proxy (added for retired implementation 0x3d10a3f0; now runs 0x023d7404): the
    admin key is written only in initialize, so only an upgrade by the live ProxyAdmin owner replaces it; its ECDSA
    signature (no ERC-1271 path) gates setting the bridge, threshold and expiry. Relayers vote by transaction; adminWithdraw
    needs no signature. Moved from rotate-signer to signer-upgrade-only (PQ-17, INFORMATIONAL, re-rated from LOW).
    The refuter agreed with no objections (signed relayer changes also have a direct grantRole path).'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: admin key fixed in initialize, signed bridge/threshold/expiry setters, live ProxyAdmin owner upgrades. signer-upgrade-only PQ-17 INF fits."
  claims: "d76b3574f5bcf5778a57e5f4975e0fdf535ab6f4f7e8c66cfeb3b83bdb39ba47"
related: []
---

## What happens

This bridge vote contract changes its bridge address, vote threshold and expiry only with an ECDSA signature of one admin key, set once at setup. If that key's account takes real code, these settings freeze until a proxy upgrade; an EIP-7702 delegation keeps working.

## Evidence

- [adminSetEnv and adminChangeRelayerThreshold](https://etherscan.io/address/0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925#code) accept only a signature that recovers to the admin key fixed in initialize.
- The [admin key 0x0be3…5836](https://etherscan.io/address/0x0be3957e303a37372927d0030ac5c2f6b3525836) has no code today, and two signed changes have been made (sigNonce is 2).

## Reviewer notes

### Mechanism

Vote runs behind an EIP-1967 transparent proxy. adminSetEnv (lines 49-67) and adminChangeRelayerThreshold (74-84) require the caller to hold ADMIN_ROLE and a signature over sigNonce and the new values; checkAdmin*Signature (392-471) recover it with OpenZeppelin ECDSA.recover and compare it with the private superAdminAddress, which only initialize writes (line 39). Storage slot 2 holds 0x0be3...5836; the Initializable slot reads 1, so initialize cannot run again, and no other function writes the slot. Only an upgrade by the ProxyAdmin 0x56ae...9c02d, owned by EOA 0xf71a...1971 (nonce 77, no code), can replace the key. The path is live: the signer has no code, holds ADMIN_ROLE itself, the contract has no pause, sigNonce is 2, relayerThreshold 2, expiry 500,000 blocks, Bridge 0x2214...6a49. Relayer votes are by msg.sender (RELAYER_ROLE), not signatures, so proposals and payouts do not depend on this key. adminAddRelayer/adminRemoveRelayer also need the signature, but a DEFAULT_ADMIN_ROLE holder (the signer and 0xf71a...1971 both are) can grantRole/revokeRole RELAYER_ROLE directly (AccessControl 122-140); totalRelayer is 0 while 18 proposals exist. adminWithdraw (478-489) lets DEFAULT_ADMIN_ROLE move ETH or tokens out without a signature, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature(bytes32,bytes) selector, and the checks use ECDSA.recover only.
- Ruled out: a function that replaces the signer: none writes superAdminAddress besides initialize (line 39), and initialize is spent (Initializable slot = 1); so the root issue is signer-upgrade-only, not rotate-signer-before-migrating.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls the precompile with all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a pooled-funds committee forged by signatures: relayers vote by sending transactions (onlyRole(RELAYER_ROLE)), not by ECDSA signatures checked here; the admin signature gates only settings.
- Ruled out: funds locked: the proxy holds 0 ETH and 0 USDT, USDC and WETH at the block, and adminWithdraw by a DEFAULT_ADMIN_ROLE holder moves any balance out without the signature.
- Ruled out: the Bridge 0x221441b7...6a49 checks the same hard-coded signer in its own initialize; it is another address and another row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

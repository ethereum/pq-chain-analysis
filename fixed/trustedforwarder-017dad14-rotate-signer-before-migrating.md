---
id: trustedforwarder-017dad14-rotate-signer-before-migrating
format: 2
title: "The forwarder's signed relays stop when the app signer's account takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if an app signer the owner sets takes real code; none is set now, and the owner can replace it."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x017dad14aefcbbe52f174afe5db5f06f44d1791f"
  name: "trustedforwarder"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xff000047abea9064c699c0727148776e4e17771c#code
  proxy_of: "0xff000047abea9064c699c0727148776e4e17771c"
  copies: 7
  family: "0x4b39f9420cb2bc09c05f92e989ad6d22d5f16cc3ee5734b89d99336c234f759c"
  upgradeable: "no"
  admin: "0xd941de33189e87d1e2f95213fd5897470a116e6c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Replace the app signer with updateSigner, or clear it with deactivateSigner, before its account takes real code."
evidence_level: "source"
checks:
- id: signed-path-gate
  source: "0xff000047abea9064c699c0727148776e4e17771c"
  file: src/TrustedForwarder.sol
  lines: [121, 123]
  has: "if (signerCache != address(0)) {"
  says: the signed relay checks the caller's signature only once a signer is set
  for: [what]
- id: unsigned-closed
  source: "0xff000047abea9064c699c0727148776e4e17771c"
  file: src/TrustedForwarder.sol
  lines: [71, 74]
  has: "revert TrustedForwarder__CannotUseWithoutSignature();"
  says: once a signer is set, the relay without a signature reverts, so no unsigned path stands beside the signed one
  for: [what, notes]
- id: rotate
  source: "0xff000047abea9064c699c0727148776e4e17771c"
  file: src/TrustedForwarder.sol
  lines: [168, 173]
  has: "function updateSigner(address signer_) external onlyOwner {"
  says: the owner replaces the app signer
  for: [evidence-1, justification, action]
- id: deactivate
  source: "0xff000047abea9064c699c0727148776e4e17771c"
  file: src/TrustedForwarder.sol
  lines: [180, 182]
  has: "function deactivateSigner() external onlyOwner {"
  says: the owner can clear the app signer, which reopens unsigned relays
  for: [action, notes]
- id: recover
  source: "0xff000047abea9064c699c0727148776e4e17771c"
  file: src/TrustedForwarder.sol
  lines: [226, 235]
  has: "recoveredSigner = ecrecover(digest, v, r, s);"
  says: the relay's signature must recover to the stored app signer
  for: [what, evidence-1]
- id: signer-zero
  call: "0x017dad14aefcbbe52f174afe5db5f06f44d1791f"
  fn: signer()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the app signer is unset at the block, so relays run without a signature today
  for: [what, evidence-1, justification]
- id: owner-set
  call: "0x017dad14aefcbbe52f174afe5db5f06f44d1791f"
  fn: owner()(address)
  is: "0x000000000000000000000000d941de33189e87d1e2f95213fd5897470a116e6c"
  says: the clone has an owner, whose updateSigner opens the signed path
  for: [justification, action]
- id: owner-plain
  code: "0xd941de33189e87d1e2f95213fd5897470a116e6c"
  is: empty
  says: the owner is a plain account, so it can call updateSigner and deactivateSigner itself
  for: [justification, action, notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed forwardCall requires ecrecover to the stored signer once set (src/TrustedForwarder.sol:121-123), unsigned one then reverts; signer()=0 today, plain-account owner can set it"
  claims: "1f528620fae29efa0943f25a14cac8ff92369205dcb39dcee77f859b418995e3"
related: []
---

## What happens

This forwarder relays calls to any target and passes on the sender. Once its owner sets an app signer, every relay needs that signer's ECDSA signature and unsigned relays revert. No signer is set today. A signer whose account takes real code would stop relays until the owner replaces or clears it.

## Evidence

- [forwardCall](https://etherscan.io/address/0xff000047abea9064c699c0727148776e4e17771c#code) checks relays against the app signer with ecrecover once one is set; [updateSigner](https://etherscan.io/address/0xff000047abea9064c699c0727148776e4e17771c#code) lets the owner replace it. None is set today.

## Reviewer notes

### Mechanism

This minimal-proxy clone delegates to the TrustedForwarder implementation. forwardCall(target, message, signature) reads the stored signer and, when it is not zero, requires _ecdsaRecover over the EIP-712 APP_SIGNER_TYPEHASH digest (message, target, sender) to return it, then forwards with the ERC-2771 context appended; the unsigned forwardCall(target, message) forwards the same way with no signature check. updateSigner (onlyOwner) sets the signer and deactivateSigner (onlyOwner) clears it; while a signer is set the unsigned forwardCall reverts, so no unsigned path stands beside the signed one. At the block this clone holds no value and reads signer() = 0 with a plain-account owner, so the signed path is dormant until the owner opens it. Under EIP-8151 an app signer whose account has real code is not recovered, and the signed relays revert until the owner re-sets the signer; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 378 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x4b39f942`, 7 addresses of the sweep run this code at the block and two more rows of the family held no code.
- Confirmer, at the block: this clone's signer() is zero; its owner 0xd941de33… has no code and nonce 0 (presumed live). The implementation's verified source has no ERC-1271 call and no other write to the signer than the initializer, updateSigner and deactivateSigner.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): What happens rewritten for this one clone (the unsigned relay reverts once a signer is set; none is set today); justification says no signer is set; action starts with a verb and names deactivateSigner; checks added for the unsigned-path revert, updateSigner, deactivateSigner and the owner's empty code; the unbacked note on the other clones' signers and owners dropped.

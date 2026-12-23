---
id: sessionmanager-00000000-rotate-signer-before-migrating
format: 2
title: Wallet session keys stop counting here once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Session and identity keys are ECDSA only; one whose account takes real code is refused here.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000000030bcc832f7d657f50d6be35c92b3'
  name: SessionManager
  code: verified
  code_url: https://etherscan.io/address/0x00000000000030bcc832f7d657f50d6be35c92b3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell wallets that use sessions to approve a new key before a session or identity key's account takes real
  code.
evidence_level: source
checks:
- id: wallet
  source: '0x00000000000030bcc832f7d657f50d6be35c92b3'
  file: src/extensions/sessions/SessionManager.sol
  line: 39
  has: address wallet = msg.sender;
  says: the caller of recoverSapientSignature is taken as the wallet
  for:
  - what
- id: idset
  source: '0x00000000000030bcc832f7d657f50d6be35c92b3'
  file: src/extensions/sessions/SessionSig.sol
  line: 92
  has: if (sig.identitySigner == address(0)) {
  says: a configuration without an identity signer is refused
  for:
  - what
- id: idrec
  source: '0x00000000000030bcc832f7d657f50d6be35c92b3'
  file: src/extensions/sessions/SessionSig.sol
  line: 117
  has: address recoveredIdentitySigner = ecrecover(attestationHash, v, r, s);
  says: each attestation's signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: idcmp
  source: '0x00000000000030bcc832f7d657f50d6be35c92b3'
  file: src/extensions/sessions/SessionSig.sol
  line: 118
  has: if (recoveredIdentitySigner != sig.identitySigner) {
  says: the recovered attestation signer must equal the configuration's identity signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sessrec
  source: '0x00000000000030bcc832f7d657f50d6be35c92b3'
  file: src/extensions/sessions/SessionSig.sol
  line: 172
  has: callSignature.sessionSigner = ecrecover(callHash, v, r, s);
  says: each call's session signer is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sesszero
  source: '0x00000000000030bcc832f7d657f50d6be35c92b3'
  file: src/extensions/sessions/SessionSig.sol
  line: 173
  has: if (callSignature.sessionSigner == address(0)) {
  says: a recovery that returns no address is refused
  for:
  - evidence-1
  - justification
  - what
- id: explicit
  source: '0x00000000000030bcc832f7d657f50d6be35c92b3'
  file: src/extensions/sessions/explicit/ExplicitSessionManager.sol
  lines:
  - 50
  - 58
  has: if (allSessionPermissions[i].signer == sessionSigner) {
  says: an explicit call needs a permissions entry for the recovered session signer
  for:
  - action
  - what
- id: implicit
  source: '0x00000000000030bcc832f7d657f50d6be35c92b3'
  file: src/extensions/sessions/implicit/ImplicitSessionManager.sol
  line: 30
  has: if (sessionSigner != attestation.approvedSigner) {
  says: an implicit call's session signer must be the one the attestation approves
  for:
  - what
- id: image
  source: '0x00000000000030bcc832f7d657f50d6be35c92b3'
  file: src/extensions/sessions/SessionManager.sol
  line: 121
  has: return sig.imageHash;
  says: the module returns the configuration's image hash to the wallet
  for:
  - notes
- id: usage
  source: '0x00000000000030bcc832f7d657f50d6be35c92b3'
  file: src/extensions/sessions/explicit/ExplicitSessionManager.sol
  line: 26
  has: setLimitUsage(wallet, limits[i].usageHash, limits[i].usageAmount);
  says: incrementUsageLimit writes usage counters keyed by the calling wallet
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00000000000030bcc832f7d657f50d6be35c92b3'
  is: '0'
  says: the module holds 0 ETH
  for:
  - notes
- id: user
  storage: '0xf2b61690df8dc27e19b6e8b0eee7d573366b9a4a'
  slot: '0x000000000000000000000000f2b61690df8dc27e19b6e8b0eee7d573366b9a4a'
  is: '0x0000000000000000000000000000000000001f3c39d61698ab21131a12134454'
  says: wallet 0xf2b61690 runs the wallet code at 0x00001f3c
  for:
  - evidence-2
- id: used
  tx: '0xe383d109bdd5e933c0aea75c72e63b659412f9826308ea1bd2fecda72bbdf38b'
  to: '0xf2b61690df8dc27e19b6e8b0eee7d573366b9a4a'
  ok: true
  says: a transaction straight to wallet 0xf2b61690 succeeded; an index of traces shows it calling this module
  for:
  - evidence-2
- id: open
  source: '0x0000000000001f3c39d61698ab21131a12134454'
  file: src/modules/Calls.sol
  lines:
  - 36
  - 48
  has: revert InvalidSignature(decoded, _signature);
  says: the wallet's execute checks the payload's signature and names no allowed sender
  for:
  - evidence-2
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction; delegations
    still recover
  for:
  - what
- id: no4337
  call: '0x0000000000001f3c39d61698ab21131a12134454'
  fn: entrypoint()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the wallet code's ERC-4337 entry point is the zero address, so that entry is off
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-206, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Session module of a smart wallet; re-labelled from fixed signers to keys a wallet''s session configuration
    replaces, PQ-17, INFORMATIONAL, covered (no unfixed). The author left open how wallets reach the module; an
    index of traces shows one wallet, 0xf2b61690, and it calls the module from execute, which any account may send,
    so a key''s own account can send and vouch. The refuter agreed and added that ERC-4337 is off in that wallet
    code; the notes and a check say so.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recoverSignature uses ecrecover for the identity key (117-119) and each session key (172-173); the wallet's execute names no sender and its ERC-4337 entry is off."
  claims: "5b8c7299680adfecb0968b15b341bff884cd0b7730d01c0580077042b523b462"
related: []
---

## What happens

This module approves a smart wallet's calls when a session key signs each call; an implicit session also needs the wallet's identity key to sign an attestation. Both use ECDSA. A key whose account takes real code is refused unless that account sends the wallet's transaction and vouches in it.

## Evidence

- [recoverSignature](https://etherscan.io/address/0x00000000000030bcc832f7d657f50d6be35c92b3#code) recovers the identity key and each session key with ecrecover and refuses a mismatch or an empty answer.
- [Wallet 0xf2b61690](https://etherscan.io/tx/0xe383d109bdd5e933c0aea75c72e63b659412f9826308ea1bd2fecda72bbdf38b) used the module in execute, which any account may send with a valid signature.

## Reviewer notes

### Mechanism

A wallet calls recoverSapientSignature (SessionManager.sol, lines 23-122) with its payload; msg.sender is taken as the wallet (line 39). SessionSig.recoverSignature decodes the session configuration (identity signer, session permissions, blacklist) and requires an identity signer (line 92). Each attestation is recovered with ecrecover and must equal the identity signer (lines 117-119). Each call's signature is recovered with ecrecover (line 172) and must not be zero (line 173). An explicit call needs a permissions entry for that session signer (ExplicitSessionManager.sol, lines 50-58); an implicit call needs the attestation's approvedSigner to be the session signer (ImplicitSessionManager.sol, line 30). The module returns the configuration's image hash (line 121), which the calling wallet compares with its own configuration. Under EIP-8151 a key whose account has real code recovers nothing: the identity check reverts (the stored identity signer is non-zero), and a zero session signer reverts. The one wallet an index of traces shows using the module, 0xf2b61690 (six transactions in April 2026), called it from execute(bytes,bytes), which checks the signature and no sender; different accounts sent those transactions. So the account that signs can send the call and vouch in it: covered, no unfixed. ERC-4337 is off in that wallet code (its entrypoint reads zero), so no session signature is checked in a validation where the signer could not vouch first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount to the precompile: both recoveries use the Solidity ecrecover builtin, which forwards the available gas (lines 117 and 172).
- Ruled out: an empty answer taken as a match: the identity signer must be non-zero (line 92) and a zero session signer reverts (line 173).
- Ruled out: an ERC-1271 path for keys with code: recoverSignature has none (lines 73-188).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.

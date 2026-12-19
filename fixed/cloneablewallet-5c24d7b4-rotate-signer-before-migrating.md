---
id: cloneablewallet-5c24d7b4-rotate-signer-before-migrating
format: 2
title: Wallet keys stop signing once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a key's account takes real code; it rotates first, or still acts by sending if its
  cosigner signs.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c24d7b4adfa7c6638307ce29bb5790338b9594e'
  name: CloneableWallet
  label: 'deployed by Portto: Hot Wallet'
  code: verified
  code_url: https://etherscan.io/address/0x2b7c55a5aba0667eec775b3fac044fcc0387fd83#code
  proxy_of: '0x2b7c55a5aba0667eec775b3fac044fcc0387fd83'
  copies: 179
  family: f0b83a6d5d8c3685cef579156def4d91
  upgradeable: 'no'
value:
  usd: 57
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a key or cosigner via setAuthorized through the wallet, or emergencyRecovery, before its account
  takes real code.
evidence_level: source
checks:
- id: inv2
  source: '0x2b7c55a5aba0667eec775b3fac044fcc0387fd83'
  file: contracts/Wallet/CoreWallet.sol
  lines:
  - 626
  - 627
  has: address signer = ecrecover(operationHash, v[0], r[0], s[0]);
  says: invoke2 recovers the signer and the cosigner from two ECDSA signatures
  for:
  - evidence-1
  - justification
  - what
- id: inv2auth
  source: '0x2b7c55a5aba0667eec775b3fac044fcc0387fd83'
  file: contracts/Wallet/CoreWallet.sol
  line: 644
  has: require(requiredCosigner == signer || requiredCosigner == cosigner, "Invalid authorization.");
  says: invoke2 runs only when the recovered pair matches the stored authorization
  for:
  - evidence-1
  - what
- id: sendsigner
  source: '0x2b7c55a5aba0667eec775b3fac044fcc0387fd83'
  file: contracts/Wallet/CoreWallet.sol
  lines:
  - 583
  - 593
  has: require(requiredCosigner == cosigner || requiredCosigner == msg.sender, "Invalid authorization.");
  says: invoke1SignerSends takes the authorized key from the caller and recovers only the cosigner
  for:
  - evidence-1
  - justification
  - what
- id: sendcosigner
  source: '0x2b7c55a5aba0667eec775b3fac044fcc0387fd83'
  file: contracts/Wallet/CoreWallet.sol
  lines:
  - 533
  - 549
  has: require(requiredCosigner == signer || requiredCosigner == msg.sender, "Invalid authorization.");
  says: invoke1CosignerSends recovers only the authorized key and takes the cosigner from the caller
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x2b7c55a5aba0667eec775b3fac044fcc0387fd83'
  file: contracts/Wallet/CoreWallet.sol
  lines:
  - 412
  - 461
  has: if (address(authorizations[authVersion + uint256(signer)]) != cosigner) {
  says: isValidSignature approves a message for the wallet only from recovered signatures matching a stored pair
  for:
  - what
- id: setauth
  source: '0x2b7c55a5aba0667eec775b3fac044fcc0387fd83'
  file: contracts/Wallet/CoreWallet.sol
  lines:
  - 306
  - 320
  has: authorizations[authVersion + uint256(_authorizedAddress)] = _cosigner;
  says: setAuthorized adds, changes or removes an authorized key and its cosigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: invoked
  source: '0x2b7c55a5aba0667eec775b3fac044fcc0387fd83'
  file: contracts/Wallet/CoreWallet.sol
  line: 132
  has: require(msg.sender == address(this), "must be called from `invoke()`");
  says: setAuthorized can only be called by the wallet itself, through one of its invoke functions
  for:
  - action
  - evidence-2
  - what
- id: recovery
  source: '0x2b7c55a5aba0667eec775b3fac044fcc0387fd83'
  file: contracts/Wallet/CoreWallet.sol
  lines:
  - 331
  - 342
  has: authVersion += AUTH_VERSION_INCREMENTOR;
  says: emergencyRecovery, called by the recovery address, clears all keys and installs a new key pair
  for:
  - action
  - evidence-2
  - what
- id: onlyrec
  source: '0x2b7c55a5aba0667eec775b3fac044fcc0387fd83'
  file: contracts/Wallet/CoreWallet.sol
  line: 109
  has: require(msg.sender == recoveryAddress, "sender must be recovery address");
  says: the recovery address acts by sending the call itself, with no signature
  for:
  - action
  - evidence-2
  - what
- id: inv0
  source: '0x2b7c55a5aba0667eec775b3fac044fcc0387fd83'
  file: contracts/Wallet/CoreWallet.sol
  line: 504
  has: require(address(authorizations[authVersion + uint256(msg.sender)]) == msg.sender, "Invalid authorization.");
  says: invoke0 lets a key with no cosigner act alone by sending, with no signature
  for:
  - what
- id: init
  call: '0x5c24d7b4adfa7c6638307ce29bb5790338b9594e'
  fn: initialized()(bool)
  is: 'true'
  says: this wallet was initialized with its own keys
  for:
  - notes
- id: version
  call: '0x5c24d7b4adfa7c6638307ce29bb5790338b9594e'
  fn: authVersion()(uint256)
  is: '1461501637330902918203684832716283019655932542976'
  says: 'authVersion is still 1 << 160: no emergency recovery has run on this wallet'
  for:
  - notes
- id: recaddr
  call: '0x5c24d7b4adfa7c6638307ce29bb5790338b9594e'
  fn: recoveryAddress()(address)
  is: '0x72bC46FEce09ba119EA450994CE8987641ADf101'
  says: the recovery address set on this wallet
  for:
  - action
  - evidence-2
- id: reccode
  code: '0x72bc46fece09ba119ea450994ce8987641adf101'
  is: empty
  says: 'the recovery address has no code: it is a plain key'
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Portto (Blocto) CloneableWallet, a minimal clone of verified CoreWallet. invoke2 recovers an
    authorized key and its cosigner by ECDSA and requires the stored pair; either one''s own call counts as its
    approval in the same invoke (CoreWallet.sol 549, 593), but message approvals (isValidSignature, 412-461) come
    only from recovered ECDSA pairs, with no direct path. Keys are replaced through the wallet (setAuthorized) or
    cleared by the recovery address 0x72bc…f101, a plain key. Re-rated LOW -> INFORMATIONAL PQ-17, consistent with
    the four filed cloneablewallet-* cards. Holds 0.032 ETH ($57, this address''s own). Candidate: who holds the
    key pair (only the wallet''s events show it, beyond the gateway''s log range), so whose stays empty. The refuter
    was unsure on that same point only.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stored key/cosigner pairs checked by ecrecover (CoreWallet.sol:626-644, 412-461), replaceable via setAuthorized/emergencyRecovery (306-342); all checks re-ran ok"
  claims: "95daaf50572e0698035a55ec72ea7ac7500b966d6a0c455651b4bc88a940744f"
related: []
---

## What happens

The wallet moves funds when a key and its cosigner approve, each by an ECDSA signature or by sending the call itself. A key with real code stops signing, including message approvals; it is replaced through the wallet or by the recovery address.

## Evidence

- The [verified source](https://etherscan.io/address/0x2b7c55a5aba0667eec775b3fac044fcc0387fd83#code) checks the key and its cosigner by ECDSA against stored pairs; either one can send the call itself instead.
- Keys are replaced through the wallet itself, or by its [recovery address](https://etherscan.io/address/0x72bc46fece09ba119ea450994ce8987641adf101), a plain key, which can reset them all.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of CloneableWallet (Dapper wallet, version 1.2.0), initialized with its own state. Authorizations map an authorized key to its cosigner. invoke2 recovers both from ECDSA signatures; invoke1CosignerSends recovers the key and takes the cosigner from msg.sender; invoke1SignerSends takes the key from msg.sender and recovers the cosigner; invoke0 needs a key with no cosigner as msg.sender. isValidSignature (ERC-1271 for the wallet) recovers one or two signatures and checks the stored pair; it has no msg.sender alternative. Under EIP-8151 a key or cosigner whose account has real code no longer recovers: invoke2 and isValidSignature fail for it, and the one-signature paths work only if the migrated account itself sends the call. setAuthorized (only through invoke) replaces a pair; emergencyRecovery, sent by the recovery address, bumps authVersion and installs one new pair. authVersion is still 1 << 160, so no recovery has run. The wallet holds about 0.032 ETH and had no calls in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 179 addresses run this code.
- Ruled out: erc1271: the wallet never asks its keys through ERC-1271; a key with real code is checked only by ecrecover or as msg.sender (lines 518-549, 564-593, 609-644).
- Ruled out: direct-path: a migrated key or cosigner can still act by sending the invoke call itself, but only while the other half of the pair still signs by ECDSA (or has no cosigner, via invoke0); if both take real code, only the recovery address restores the wallet.
- Ruled out: unused-implementation: this address is a clone with its own state, initialized() true and a recovery address set.
- Ruled out: breaks-by-itself: the recoveries use Solidity ecrecover with all remaining gas; the scan finds no constant gas (ec_gas_const null) and there are no replays or window recoveries for the family.

### Questions

- Who holds this wallet's authorized key and cosigner (Portto's service or the wallet's user)? They are only in the wallet's events, which the gateway does not scan; whose stays unset until that is shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

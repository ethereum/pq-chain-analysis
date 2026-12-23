---
id: bloctoaccountcloneablewallet-3384abd4-signed-shortcut-lost
format: 2
title: Blocto wallet keys moved to real code lose their ECDSA signed paths
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a key holder moves to real code; that holder can still send operations itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3384abd4c63810188e07524d86ff15fcef99010d'
  name: BloctoAccountCloneableWallet
  project: blocto
  code: verified
  code_url: https://etherscan.io/address/0x53a2a0af86b0134c7a7b4bd40884daa78c48416e#code
  proxy_of: '0x53a2a0af86b0134c7a7b4bd40884daa78c48416e'
  copies: 219
  family: 03a06f8e954501c3ef06e86ccf375001
  upgradeable: 'yes'
value:
  usd: 37
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a key with setAuthorized before its account takes real code, or have that holder send its operations
  directly.
evidence_level: source
checks:
- id: ecdsa-signer
  source: '0x53a2a0af86b0134c7a7b4bd40884daa78c48416e'
  file: contracts/CoreWallet/CoreWallet.sol
  line: 570
  has: address signer = ecrecover(operationHash, v, r, s);
  says: invoke1CosignerSends recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: cosigner-sends
  source: '0x53a2a0af86b0134c7a7b4bd40884daa78c48416e'
  file: contracts/CoreWallet/CoreWallet.sol
  line: 586
  has: require(requiredCosigner == signer || requiredCosigner == msg.sender
  says: invoke1CosignerSends accepts the stored cosigner as the caller, without its signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-sends
  source: '0x53a2a0af86b0134c7a7b4bd40884daa78c48416e'
  file: contracts/CoreWallet/CoreWallet.sol
  line: 614
  has: address cosigner = ecrecover(operationHash, v, r, s);
  says: invoke1SignerSends recovers only the cosigner with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-sends-auth
  source: '0x53a2a0af86b0134c7a7b4bd40884daa78c48416e'
  file: contracts/CoreWallet/CoreWallet.sol
  line: 620
  has: authorizations[authVersion + uint256(uint160(msg.sender))]
  says: invoke1SignerSends takes the caller as the signer and looks up its cosigner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-1271
  source: '0x53a2a0af86b0134c7a7b4bd40884daa78c48416e'
  file: contracts/CoreWallet/CoreWallet.sol
  line: 520
  has: if (address(uint160(authorizations[authVersion + uint256(uint160(signer))])) != cosigner) {
  says: isValidSignature compares the recovered ECDSA signer and cosigner with the stored pair
  for:
  - what
- id: schnorr
  source: '0x53a2a0af86b0134c7a7b4bd40884daa78c48416e'
  file: contracts/CoreWallet/CoreWallet.sol
  line: 486
  has: return verifySchnorr(operationHash, _signature)
  says: a 65-byte signature with the high bit of v set is checked as a Schnorr signature
  for:
  - what
- id: schnorr-key
  source: '0x53a2a0af86b0134c7a7b4bd40884daa78c48416e'
  file: contracts/CoreWallet/CoreWallet.sol
  line: 449
  has: bytes32 px = mergedKeys[authVersion + uint256(keyIndexWithParity)];
  says: the Schnorr check uses a stored merged key
  for:
  - what
- id: merged-key
  call: '0x3384abd4c63810188e07524d86ff15fcef99010d'
  fn: mergedKeys(uint256)(bytes32)
  args:
  - '1461501637330902918203684832716283019655932543105'
  is: '0x51c8a803213404bb5b797ce2c4857dda85eac2ab942fbc0c1a48146d744237e2'
  says: a merged Schnorr key is stored at index 129 of the current version
  for:
  - what
- id: auth-version
  call: '0x3384abd4c63810188e07524d86ff15fcef99010d'
  fn: authVersion()(uint256)
  is: '1461501637330902918203684832716283019655932542976'
  says: 'the key version is still 1: no emergency recovery has run'
  for:
  - what
- id: rotate
  source: '0x53a2a0af86b0134c7a7b4bd40884daa78c48416e'
  file: contracts/CoreWallet/CoreWallet.sol
  line: 330
  has: authorizations[authVersion + uint256(uint160(_authorizedAddress))] = _cosigner;
  says: setAuthorized writes a new cosigner, or removes a signer, in the stored pairs
  for:
  - action
  - evidence-2
- id: only-invoked
  source: '0x53a2a0af86b0134c7a7b4bd40884daa78c48416e'
  file: contracts/CoreWallet/CoreWallet.sol
  line: 134
  has: require(msg.sender == address(this)
  says: setAuthorized runs only when the wallet calls itself through an invoke
  for:
  - action
  - evidence-2
- id: assets
  source: '0x53a2a0af86b0134c7a7b4bd40884daa78c48416e'
  file: contracts/CoreWallet/CoreWallet.sol
  lines:
  - 50
  - 51
  has: the assets owned by this wallet
  says: the authorized keys manage the wallet's own assets
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3384abd4c63810188e07524d86ff15fcef99010d'
  is: '20683500000000000'
  says: the wallet holds 0.0207 ETH
  for:
  - whose
- id: initialized
  call: '0x3384abd4c63810188e07524d86ff15fcef99010d'
  fn: initialized()(bool)
  is: true
  says: the wallet is initialized
  for:
  - notes
- id: recovery
  call: '0x3384abd4c63810188e07524d86ff15fcef99010d'
  fn: recoveryAddress()(address)
  is: '0xb0c85331df94fca69b3937c6ff2ea612508dde6c'
  says: the recovery address that can call emergencyRecovery
  for:
  - notes
- id: recovery-code
  code: '0xb0c85331df94fca69b3937c6ff2ea612508dde6c'
  is: empty
  says: the recovery address has no code
  for:
  - notes
- id: emergency
  source: '0x53a2a0af86b0134c7a7b4bd40884daa78c48416e'
  file: contracts/CoreWallet/CoreWallet.sol
  line: 359
  has: external onlyRecoveryAddress {
  says: emergencyRecovery is a direct call by the recovery address, with no signature
  for:
  - notes
- id: team
  source: '0x53a2a0af86b0134c7a7b4bd40884daa78c48416e'
  file: contracts/BloctoAccount.sol
  line: 18
  has: contract BloctoAccount is UUPSUpgradeable
  says: the verified source is Blocto's account contract
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3384abd4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Blocto cloneable wallet: a signer or cosigner key that takes real code fails the ECDSA checks but
    can still act by calling invoke1SignerSends/invoke1CosignerSends itself; nothing locks. Moved from PQ-17 to
    PQ-19 (signed path lost beside a direct one), INFORMATIONAL. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA recovery at CoreWallet.sol:570/614 beside msg.sender acceptance at 586/624 (and invoke0) leaves the direct call open; setAuthorized onlyInvoked at 330/134; state reads match"
  claims: "4658401131b6d7746b5cea1c334136c556f1f1fb12b4a570811fb23c2366561f"
related: []
---

## What happens

This Blocto wallet runs operations approved by a stored signer and cosigner key, checked with ECDSA or a stored merged Schnorr key. A key whose account takes real code fails the ECDSA checks; its holder can still call the wallet itself. An EIP-7702 delegation keeps working.

## Evidence

- [invoke1SignerSends](https://etherscan.io/address/0x53a2a0af86b0134c7a7b4bd40884daa78c48416e#code) recovers the cosigner with ECDSA while the signer sends the call; invoke1CosignerSends does the reverse.
- [setAuthorized](https://etherscan.io/address/0x53a2a0af86b0134c7a7b4bd40884daa78c48416e#code) replaces a signer or its cosigner through the wallet's own invoke path.

## Reviewer notes

### Mechanism

The proxy runs BloctoAccount 1.4.0 (CoreWallet). invoke1CosignerSends recovers the signer with ECDSA (line 570) and accepts the cosigner as msg.sender (line 586); invoke1SignerSends recovers the cosigner (line 614) and accepts the signer as msg.sender (lines 620-624). isValidSignature, which the ERC-4337 validation also calls (BloctoAccount line 104), recovers one or two ECDSA signatures (lines 496-504) and compares them with the stored pair (line 520), or, for a 65-byte signature with the high bit of v set, verifies a Schnorr signature against a stored merged key (lines 443-462, 485-486). The Schnorr check uses ecrecover only as curve arithmetic: the address it returns comes from the signature's nonce point, not from a holder's account. At the block authVersion is 1 (no emergency recovery has run) and mergedKeys at index 129 (Schnorr flag, key 0, parity 1) is set. setAuthorized and setMergedKey change the keys through invoke (onlyInvoked, line 134). The recovery address can also install a new pair by a direct call to emergencyRecovery (lines 354-369); at the block it is an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 219 addresses run this code.
- Ruled out: PQ-17 (rotate-signer-before-migrating): a holder that moves to real code keeps the same acts by calling invoke1SignerSends or invoke1CosignerSends itself, so it is a lost signed path, not a lock.
- Ruled out: A fixed gas amount: every recovery uses Solidity's ecrecover with all remaining gas; no replay of this code family is listed.
- Ruled out: An unused or uninitialized address: initialized() is true and the EIP-1967 slot points to the implementation.
- Ruled out: Who holds the signer and cosigner keys is not read: only the Authorized event logs name them, so the card names no holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

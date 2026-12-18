---
id: waymontsafetimelockedrecoverymodule-179b1fca-rotate-signer-before-migrating
format: 2
title: Safe recovery module's key must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the recovery key's account takes real code; the Safe's owners can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  name: WaymontSafeTimelockedRecoveryModule
  project: waymont
  code: verified
  code_url: https://etherscan.io/address/0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c#code
  proxy_of: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the Safe's owners replace the recovery key with swapOwner here, by a Safe transaction, before the key's
  account takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  has: 363d3d373d3d3d363d73bb8626f6dca9d537c5413dc9bbd012ab1d9e972c5af4
  says: the address is a minimal proxy of 0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c
  for:
  - notes
- id: qrec
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 128
  has: else signer = ecrecover(txHash, v, r, s);
  says: queueSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: qcmp
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 131
  has: require(isOwner(signer), "Invalid signature.");
  says: the recovered signer must be a stored recovery key
  for:
  - evidence-1
  - justification
  - what
- id: exsig
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 91
  has: checkSignatures(txHash, signatures);
  says: execTransaction checks the signatures against the stored keys
  for:
  - evidence-1
  - what
- id: rec
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: lib/safe-contracts/contracts/CheckSignatures.sol
  line: 67
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: lib/safe-contracts/contracts/CheckSignatures.sol
  lines:
  - 58
  - 71
  has: if (v > 30) {
  says: the loop has only the eth_sign and plain ecrecover branches
  for:
  - evidence-1
- id: cmp
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: lib/safe-contracts/contracts/CheckSignatures.sol
  line: 69
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered address must be a stored key
  for:
  - evidence-1
  - justification
  - what
- id: pgq
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 146
  has: require(policyGuardianSigner.isValidSignature(queueSignatureMsgHashData, policyGuardianSignature) == bytes4(0x20c13b0b),
    "Policy guardian signature validation failed.");
  says: queuing needs the policy guardian's approval
  for:
  - what
- id: pge
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 94
  has: if (address(policyGuardianSigner) != address(0)) require(policyGuardianSigner.isValidSignature(txHashData,
    policyGuardianSignature) == bytes4(0x20c13b0b), "Policy guardian signature validation failed.");
  says: execution needs the policy guardian's approval
  for:
  - what
- id: tlsrc
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 102
  has: require(block.timestamp >= minExecutionTimestamp, "Timelock not satisfied.");
  says: execution waits for the signing timelock
  for:
  - what
- id: exec
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 107
  has: if (safe.execTransactionFromModule(to, value, data, operation)) emit ExecutionSuccess(txHash);
  says: the module executes any call as the Safe
  for:
  - what
- id: nonceinc
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 84
  has: nonce++
  says: each execTransaction increments the nonce
  for:
  - evidence-3
- id: owners
  call: '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  fn: getOwners()(address[])
  is:
  - '0x626d6b64c1f318335192640a7aa7063d62f56883'
  says: the one stored recovery key is 0x626d...6883
  for:
  - evidence-2
  - what
- id: th
  call: '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  fn: getThreshold()(uint256)
  is: 1
  says: one recovery signature suffices
  for:
  - evidence-2
  - what
- id: kcode
  code: '0x626d6b64c1f318335192640a7aa7063d62f56883'
  is: empty
  says: the recovery key's account has no code
  for:
  - evidence-2
- id: knonce
  nonce: '0x626d6b64c1f318335192640a7aa7063d62f56883'
  is: 0
  says: the recovery key's account has nonce 0
  for:
  - evidence-2
- id: modtl
  call: '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  fn: signingTimelock()(uint256)
  is: 345600
  says: the signing timelock is 345,600 seconds (four days)
  for:
  - what
- id: pgs
  call: '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  fn: policyGuardianSigner()(address)
  is: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  says: the module requires the policy guardian signer 0x5b34...87ce
  for:
  - what
- id: mnonce
  call: '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  fn: nonce()(uint256)
  is: 0
  says: no execTransaction has gone through
  for:
  - evidence-3
- id: safe
  call: '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  fn: safe()(address)
  is: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  says: the module acts for Safe 0x7c97...48ae, the only caller of its setters
  for:
  - action
  - evidence-3
  - what
  - whose
- id: mods
  call: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  - '0x0000000000000000000000000000000000000001'
  says: the module is enabled on the Safe
  for:
  - evidence-3
  - what
  - whose
- id: swap
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: lib/safe-contracts/contracts/base/IsolatedOwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  says: swapOwner replaces a stored recovery key
  for:
  - action
  - evidence-2
  - justification
- id: gate
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: lib/safe-contracts/contracts/common/SafeAuthorized.sol
  line: 14
  has: require(msg.sender == address(safe), "GS031");
  says: only the Safe can call the setters
  for:
  - action
  - evidence-2
  - justification
- id: swapok
  call: '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  data: '0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000626d6b64c1f318335192640a7aa7063d62f568830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  is: 0x
  says: swapOwner called by the Safe succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swapno
  call: '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  data: '0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000626d6b64c1f318335192640a7aa7063d62f568830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x626d6b64c1f318335192640a7aa7063d62f56883'
  reverts_with: GS031
  says: swapOwner from the key's own address reverts
  for:
  - action
  - evidence-2
- id: safeowners
  call: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  fn: getOwners()(address[])
  is:
  - '0x93684d94d5e149a99b8e6027e029da5631ec0564'
  - '0x5b34e701393b197d267e6619d01711121f3e87ce'
  says: the Safe's owners are a Waymont advanced signer and the policy guardian signer
  for:
  - whose
- id: safeth
  call: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  fn: getThreshold()(uint256)
  is: 2
  says: a Safe transaction needs both owners
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  is: '2982586485162696806'
  says: the Safe holds 2.98 ETH
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-179b1fca, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: WaymontSafeTimelockedRecoveryModule clone (impl 0xbb86...972c), the only
    module of Safe 0x7c97...48ae (2.98 ETH). One stored recovery key 0x626d...6883 (no code, threshold 1), checked
    by ECDSA only, can run calls as the Safe after a four-day timelock with the policy guardian''s co-signature.
    Only the Safe can swapOwner or disable the module. A migrated key stops recovery only; the owners keep control.
    INFORMATIONAL PQ-17, liveness; module nonce 0. 51 of the 117 Waymont Safes have such a module clone (copies
    left to review.rows copies). Refuter agreed with no objection.'
related: []
---

## What happens

This module lets one stored recovery key run any call as the Safe, after a four-day timelock and with the policy guardian's co-signature. It recovers that key with ECDSA. If that key's account takes real code, recovery stops until the Safe's owners replace the key.

## Evidence

- [queueSignature and execTransaction](https://etherscan.io/address/0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c#code) accept only signatures that recover by ECDSA to a stored recovery key.
- Its one key, [0x626d6b64c1f318335192640a7aa7063d62f56883](https://etherscan.io/address/0x626d6b64c1f318335192640a7aa7063d62f56883), has no code and has nonce 0; only the Safe can call swapOwner.
- It is enabled on [the Safe](https://etherscan.io/address/0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae), which holds 2.98 ETH; no recovery has gone through it (its nonce is 0).

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of 0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c, enabled as the only module of Safe 0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae (Safe 1.4.0, threshold 2). queueSignature (lines 120-155) recovers one signature over the EIP-712 hash with ecrecover (with or without the eth_sign prefix) and requires isOwner(signer); it also asks the policy guardian signer 0x5b34e701393b197d267e6619d01711121f3e87ce to approve the queued signature, then records the time. execTransaction (lines 82-109) runs checkSignatures (CheckSignatures.sol, lines 58-71: ecrecover only, stored-owner check), asks the guardian signer again, requires each signature to have been queued at least signingTimelock (345,600 seconds) and at most one week more before, and calls execTransactionFromModule. The stored recovery set is 0x626d6b64c1f318335192640a7aa7063d62f56883 alone, threshold 1. swapOwner and the other setters are gated by SafeAuthorized (msg.sender must be safe(), fixed at initialize), so the Safe changes them by a Safe transaction confirmed by both its owners; it can also disableModule. Under EIP-8151 a recovery key with real code recovers nothing, so recovery through this module stops while the owners keep running the Safe.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: queueSignature and checkNSignatures have only ecrecover branches; no signer contract is asked.
- Ruled out: direct-path: the recovery key has no call that acts on the Safe without its signature.
- Ruled out: key-state: the key is set, has no code and has nonce 0; threshold 1.
- Ruled out: setter: swapOwner from the Safe succeeds in an eth_call and reverts GS031 from the key's address.
- Ruled out: breaks-by-itself: the recovery forwards all gas; no replays are listed.
- Ruled out: unused-implementation: this is an initialized clone serving one Safe, not the implementation.
- Ruled out: Guardian: the module calls the guardian signer itself, so a Safe's own disabling of the guardian does not reach it; that key's notice is the guardian signer's row.
- Ruled out: Copies: of the 117 Safes from factory 0x4e1dcf7ad4e460cfd30791ccc4f9c8a4f820ec67 that list the guardian signer as owner, 51 have a clone of 0xbb86...972c as module, each requiring that guardian. The richest Safe, 0x67d7f935116f6482c6ecfa15384e3646a19f8a62, has no module.
- Ruled out: No filed card covers Waymont contracts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

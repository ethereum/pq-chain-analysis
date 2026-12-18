---
id: waymontsafeadvancedsigner-93684d94-rotate-signer-before-migrating
format: 2
title: WaymontSafeAdvancedSigner key must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the stored key's account takes real code; a Safe transaction can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93684d94d5e149a99b8e6027e029da5631ec0564'
  name: WaymontSafeAdvancedSigner
  project: waymont
  code: verified
  code_url: https://etherscan.io/address/0x1987af72db975d7909f5b9444ad9aeeadd3850f1#code
  proxy_of: '0x1987af72db975d7909f5b9444ad9aeeadd3850f1'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the Safe's owners replace the key with swapOwner here, by a Safe transaction, before the key's account
  takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x93684d94d5e149a99b8e6027e029da5631ec0564'
  has: 363d3d373d3d3d363d731987af72db975d7909f5b9444ad9aeeadd3850f15af4
  says: the address is a minimal proxy of 0x1987af72db975d7909f5b9444ad9aeeadd3850f1
  for:
  - notes
- id: ivs
  source: '0x1987af72db975d7909f5b9444ad9aeeadd3850f1'
  file: src/WaymontSafeAdvancedSigner.sol
  line: 35
  has: checkSignatures(keccak256(_data), _signature);
  says: isValidSignature checks the signatures against the stored keys
  for:
  - evidence-1
  - what
- id: rec
  source: '0x1987af72db975d7909f5b9444ad9aeeadd3850f1'
  file: lib/safe-contracts/contracts/CheckSignatures.sol
  line: 67
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0x1987af72db975d7909f5b9444ad9aeeadd3850f1'
  file: lib/safe-contracts/contracts/CheckSignatures.sol
  lines:
  - 58
  - 71
  has: if (v > 30) {
  says: the loop has only the eth_sign and plain ecrecover branches
  for:
  - evidence-1
- id: cmp
  source: '0x1987af72db975d7909f5b9444ad9aeeadd3850f1'
  file: lib/safe-contracts/contracts/CheckSignatures.sol
  line: 69
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered address must be a stored key
  for:
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x93684d94d5e149a99b8e6027e029da5631ec0564'
  fn: getOwners()(address[])
  is:
  - '0x6e41ac7190e00b9be748b8212e639d45d0d77e9d'
  says: the one stored key is 0x6e41...7e9d
  for:
  - evidence-2
  - what
- id: th
  call: '0x93684d94d5e149a99b8e6027e029da5631ec0564'
  fn: getThreshold()(uint256)
  is: 1
  says: one signature suffices
  for:
  - evidence-2
  - what
- id: kcode
  code: '0x6e41ac7190e00b9be748b8212e639d45d0d77e9d'
  is: empty
  says: the key's account has no code
  for:
  - evidence-2
- id: knonce
  nonce: '0x6e41ac7190e00b9be748b8212e639d45d0d77e9d'
  is: 0
  says: the key's account has nonce 0
  for:
  - evidence-2
- id: refuse
  call: '0x93684d94d5e149a99b8e6027e029da5631ec0564'
  data: '0x20c13b0b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  reverts_with: GS026
  says: a signature that does not recover to the stored key is refused
  for:
  - evidence-1
- id: safe
  call: '0x93684d94d5e149a99b8e6027e029da5631ec0564'
  fn: safe()(address)
  is: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  says: the Safe it serves, and the only caller of its setters, is 0x7c97...48ae
  for:
  - action
  - evidence-3
  - whose
- id: swap
  source: '0x1987af72db975d7909f5b9444ad9aeeadd3850f1'
  file: lib/safe-contracts/contracts/base/IsolatedOwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  says: swapOwner replaces a stored key
  for:
  - action
  - evidence-2
  - justification
- id: gate
  source: '0x1987af72db975d7909f5b9444ad9aeeadd3850f1'
  file: lib/safe-contracts/contracts/common/SafeAuthorized.sol
  line: 14
  has: require(msg.sender == address(safe), "GS031");
  says: only the Safe can call the setters
  for:
  - action
  - evidence-2
  - justification
- id: swapok
  call: '0x93684d94d5e149a99b8e6027e029da5631ec0564'
  data: '0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006e41ac7190e00b9be748b8212e639d45d0d77e9d0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  is: 0x
  says: swapOwner called by the Safe succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swapno
  call: '0x93684d94d5e149a99b8e6027e029da5631ec0564'
  data: '0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006e41ac7190e00b9be748b8212e639d45d0d77e9d0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x6e41ac7190e00b9be748b8212e639d45d0d77e9d'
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
  says: the Safe's owners are this contract and the policy guardian signer
  for:
  - evidence-3
  - what
  - whose
- id: safeth
  call: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs both owners
  for:
  - evidence-3
  - justification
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
- id: mod
  call: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  - '0x0000000000000000000000000000000000000001'
  says: the Safe has one module enabled, 0x179b...1c09
  for:
  - what
- id: modsafe
  call: '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  fn: safe()(address)
  is: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  says: the module acts for this Safe
  for:
  - what
- id: modtl
  call: '0x179b1fca20a93c7dda98be9fe0df109a08cb1c09'
  fn: signingTimelock()(uint256)
  is: 345600
  says: the module's signing timelock is 345,600 seconds (four days)
  for:
  - what
- id: modexec
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 107
  has: if (safe.execTransactionFromModule(to, value, data, operation)) emit ExecutionSuccess(txHash);
  says: the module executes any call as the Safe
  for:
  - what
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
- who: r-93684d94, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: WaymontSafeAdvancedSigner clone (impl 0x1987...50f1), one of the two owners
    of Safe 0x7c97...48ae (threshold 2, 2.98 ETH). It confirms only when its one stored key 0x6e41...7e9d (no code,
    nonce 0, threshold 1) signs, checked by ecrecover (plain or eth_sign), no ERC-1271, no approveHash/execTransaction
    route. Only the Safe can swapOwner (simulated). A migrated key stalls the Safe until the recovery module replaces
    it. INFORMATIONAL PQ-17, liveness. Each Waymont Safe has its own clone (richest Safe''s clone 0x49fa...f15c
    left to review.rows copies). Refuter agreed; noted what-2 omits that recovery also needs the module''s key and
    the guardian''s co-signature, which the recovery module''s own card states.'
related: []
---

## What happens

This contract is one of a Safe's two owners. It confirms for the Safe only when its one stored key signs, recovered with ECDSA. If that key's account takes real code, the Safe cannot reach its threshold until its recovery module, after a four-day timelock, replaces the key.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x1987af72db975d7909f5b9444ad9aeeadd3850f1#code) passes only when each signature recovers by ECDSA to a stored key; it asks no signer contract.
- Its one key, [0x6e41ac7190e00b9be748b8212e639d45d0d77e9d](https://etherscan.io/address/0x6e41ac7190e00b9be748b8212e639d45d0d77e9d), has no code and has nonce 0; only the Safe can call swapOwner.
- [The Safe](https://etherscan.io/address/0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae) needs both owners, this contract and a policy guardian signer, and holds 2.98 ETH.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of 0x1987af72db975d7909f5b9444ad9aeeadd3850f1. The Safe 0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae (Safe 1.4.0, threshold 2, owners this clone and 0x5b34e701393b197d267e6619d01711121f3e87ce) asks it with v=0 through the legacy isValidSignature(bytes,bytes). isValidSignature (WaymontSafeAdvancedSigner.sol, line 35) runs checkSignatures on keccak256(_data); checkNSignatures (CheckSignatures.sol, lines 58-71) splits each 65-byte signature, recovers it with ecrecover, and requires the result to be a stored owner (line 69). There is no ERC-1271 or approved-hash branch. The stored owner set is 0x6e41ac7190e00b9be748b8212e639d45d0d77e9d alone, threshold 1. swapOwner, addOwnerWithThreshold, removeOwner and changeThreshold (IsolatedOwnerManager.sol) are gated by SafeAuthorized: msg.sender must be safe(), which initialize set to 0x7c97...48ae and cannot set again (setupOwners requires threshold 0). The Safe reaches them by a Safe transaction, which needs this contract's confirmation, or by its enabled module 0x179b1fca20a93c7dda98be9fe0df109a08cb1c09 (recovery key 0x626d6b64c1f318335192640a7aa7063d62f56883, threshold 1, signing timelock 345,600 seconds, policy guardian co-signature from 0x5b34...87ce), whose execTransaction calls execTransactionFromModule. Under EIP-8151 a key whose account has real code recovers nothing, so after an unprepared migration only the module route remains.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: checkNSignatures has only the two ecrecover branches and a stored-owner check; a bogus signature from the Safe reverts GS026.
- Ruled out: direct-path: the Safe owner is this contract, which has no function that calls the Safe or approveHash; the key holder cannot confirm by a direct call, so this is not the Safe owner notice.
- Ruled out: key-state: the key 0x6e41ac7190e00b9be748b8212e639d45d0d77e9d is set, has no code and has nonce 0, and the threshold is 1.
- Ruled out: setter: swapOwner from the Safe succeeds in an eth_call; from the key's address it reverts GS031.
- Ruled out: breaks-by-itself: the recovery forwards all gas; no replays are listed.
- Ruled out: unused-implementation: this is an initialized clone serving one Safe, not the implementation.
- Ruled out: Copies: each Safe has its own clone. The family's richest Safe, 0x67d7f935116f6482c6ecfa15384e3646a19f8a62 (124.11646 rETH, 1.4458 ETH), is served by the clone 0x49faa6e8dbb373887a3b1268db3cdf8e3ec9f15c, which has no row. Of the 117 Safes from factory 0x4e1dcf7ad4e460cfd30791ccc4f9c8a4f820ec67 that list 0x5b34...87ce as an owner, 105 have a clone of 0x1987...50f1 as the other owner.
- Ruled out: No filed card covers Waymont contracts; the Safe, the policy guardian signer and the module have their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

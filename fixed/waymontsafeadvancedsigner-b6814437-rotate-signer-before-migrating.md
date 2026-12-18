---
id: waymontsafeadvancedsigner-b6814437-rotate-signer-before-migrating
format: 2
title: Waymont signer key must be replaced before the key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks if the stored key's account takes real code; the Safe can replace the key first, but not after.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb68144374b2153ccc0956ed886be3321e64eb1cf'
  name: WaymontSafeAdvancedSigner
  project: waymont
  code: verified
  code_url: https://etherscan.io/address/0x1987af72db975d7909f5b9444ad9aeeadd3850f1#code
  proxy_of: '0x1987af72db975d7909f5b9444ad9aeeadd3850f1'
  copies: 115
  family: ebbf069127fa230b69374b5f20c227d2
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the stored key with swapOwner, by a Safe transaction signed by both owners, before the key's account
  takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0xb68144374b2153ccc0956ed886be3321e64eb1cf'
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
  - what
- id: loop
  source: '0x1987af72db975d7909f5b9444ad9aeeadd3850f1'
  file: lib/safe-contracts/contracts/CheckSignatures.sol
  lines:
  - 58
  - 71
  has: if (v > 30) {
  says: the loop has the eth_sign and plain ecrecover branches and no contract-signature branch
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x1987af72db975d7909f5b9444ad9aeeadd3850f1'
  file: lib/safe-contracts/contracts/CheckSignatures.sol
  line: 69
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered address must be a stored key
  for:
  - evidence-1
  - what
- id: owners
  call: '0xb68144374b2153ccc0956ed886be3321e64eb1cf'
  fn: getOwners()(address[])
  is:
  - '0x44fd5619e415bdfb8eacd888116a8fc60087d717'
  says: the one stored key is 0x44fd...d717
  for:
  - evidence-2
  - what
- id: th
  call: '0xb68144374b2153ccc0956ed886be3321e64eb1cf'
  fn: getThreshold()(uint256)
  is: 1
  says: one signature suffices
  for:
  - what
- id: kcode
  code: '0x44fd5619e415bdfb8eacd888116a8fc60087d717'
  is: empty
  says: the key's account has no code
  for:
  - evidence-2
  - what
- id: knonce
  nonce: '0x44fd5619e415bdfb8eacd888116a8fc60087d717'
  is: 0
  says: the key's account has nonce 0
  for:
  - evidence-2
  - what
- id: safe
  call: '0xb68144374b2153ccc0956ed886be3321e64eb1cf'
  fn: safe()(address)
  is: '0x8c226bdf1ab31eae8f55fdebfcc28fbd399ba2a4'
  says: the Safe it serves, and the caller its setters require, is 0x8c226b...a2a4
  for:
  - action
  - what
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
  - what
- id: gate
  source: '0x1987af72db975d7909f5b9444ad9aeeadd3850f1'
  file: lib/safe-contracts/contracts/common/SafeAuthorized.sol
  line: 14
  has: require(msg.sender == address(safe), "GS031");
  says: the owner setters require the caller to be the Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swapok
  call: '0xb68144374b2153ccc0956ed886be3321e64eb1cf'
  data: '0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000044fd5619e415bdfb8eacd888116a8fc60087d7170000000000000000000000001111111111111111111111111111111111111111'
  from: '0x8c226bdf1ab31eae8f55fdebfcc28fbd399ba2a4'
  is: 0x
  says: swapOwner called by the Safe succeeds
  for:
  - action
  - justification
- id: swapno
  call: '0xb68144374b2153ccc0956ed886be3321e64eb1cf'
  data: '0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000044fd5619e415bdfb8eacd888116a8fc60087d7170000000000000000000000001111111111111111111111111111111111111111'
  from: '0x44fd5619e415bdfb8eacd888116a8fc60087d717'
  reverts_with: GS031
  says: swapOwner from the key's address reverts
  for:
  - action
  - evidence-2
- id: reinit
  call: '0xb68144374b2153ccc0956ed886be3321e64eb1cf'
  fn: initialize(address,address[],uint256)
  args:
  - '0x8c226bdf1ab31eae8f55fdebfcc28fbd399ba2a4'
  - - '0x1111111111111111111111111111111111111111'
  - 1
  reverts_with: GS200
  says: initialize cannot run again once threshold is set
  for:
  - justification
  - what
- id: refuse
  call: '0xb68144374b2153ccc0956ed886be3321e64eb1cf'
  data: '0x20c13b0b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8c226bdf1ab31eae8f55fdebfcc28fbd399ba2a4'
  reverts_with: GS026
  says: a signature that recovers to another address is refused
  for:
  - evidence-1
- id: sowners
  call: '0x8c226bdf1ab31eae8f55fdebfcc28fbd399ba2a4'
  fn: getOwners()(address[])
  is:
  - '0xb68144374b2153ccc0956ed886be3321e64eb1cf'
  - '0x5b34e701393b197d267e6619d01711121f3e87ce'
  says: the Safe's owners are this contract and the policy guardian signer
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: sthr
  call: '0x8c226bdf1ab31eae8f55fdebfcc28fbd399ba2a4'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs both owners
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: snonce
  call: '0x8c226bdf1ab31eae8f55fdebfcc28fbd399ba2a4'
  fn: nonce()(uint256)
  is: 1
  says: the Safe has executed one transaction
  for:
  - evidence-3
  - what
- id: sver
  call: '0x8c226bdf1ab31eae8f55fdebfcc28fbd399ba2a4'
  fn: VERSION()(string)
  is: 1.4.0
  says: the Safe runs version 1.4.0
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8c226bdf1ab31eae8f55fdebfcc28fbd399ba2a4'
  is: '0'
  says: the Safe holds 0 ETH at the block
  for:
  - evidence-3
- id: modules
  call: '0x8c226bdf1ab31eae8f55fdebfcc28fbd399ba2a4'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: the Safe has no module enabled
  for:
  - evidence-3
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: team
  source: '0x1987af72db975d7909f5b9444ad9aeeadd3850f1'
  file: src/WaymontSafeAdvancedSigner.sol
  line: 10
  has: contract WaymontSafeAdvancedSigner is CheckSignatures {
  says: the verified source names the signer Waymont
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b6814437, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): the Waymont signer trusts a stored ECDSA key
    that must be replaced before its account takes real code; at block 26,438,999 the stored key has no code and
    nonce 0, the Safe holding it has no enabled module so the key cannot be replaced after migration, and the Safe
    holds 0 ETH with nonce 1 (impact liveness). Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers with ecrecover and requires stored key; key 0x44fd has no code and nonce 0; Safe threshold 2 with no module, 0 ETH, nonce 1; swapOwner only via Safe"
  claims: "0d7b6d28b072fbaed0a1a48d3377f21d5d42a1d4bb26e7215f9d272779765b5d"
related: [waymontsafeadvancedsigner-93684d94-rotate-signer-before-migrating]
---

## What happens

This contract is one of a Safe's two owners; it confirms a Safe transaction when its stored key signs with ECDSA. If the key's account takes real code, ecrecover returns nothing and the Safe cannot reach its threshold or replace the key; no module is enabled. The signed path is live at the block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x1987af72db975d7909f5b9444ad9aeeadd3850f1#code) recovers each signature with ECDSA and requires a stored key; it asks no signer contract.
- [0x44fD5619E415Bdfb8EACD888116a8fc60087D717](https://etherscan.io/address/0x44fD5619E415Bdfb8EACD888116a8fc60087D717) has no code and nonce 0; swapOwner is gated to the Safe.
- [The Safe](https://etherscan.io/address/0x8c226bDf1ab31eAe8f55FDEBfCc28FBd399Ba2A4) needs both owners, has no module enabled, holds 0 ETH and has executed one transaction.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of 0x1987af72db975d7909f5b9444ad9aeeadd3850f1. The Safe 0x8c226b...a2a4 (Safe 1.4.0, threshold 2, owners this clone and the policy guardian signer 0x5b34e701393b197d267e6619d01711121f3e87ce) asks it through legacy isValidSignature(bytes,bytes). isValidSignature (WaymontSafeAdvancedSigner.sol, line 35) runs checkSignatures on keccak256(_data); checkNSignatures (CheckSignatures.sol, lines 58-71) splits each 65-byte signature, recovers it with ecrecover (plain or eth_sign branch), and requires the result to be a stored owner (line 69). There is no ERC-1271 call for its owners and no approved-hash branch. The stored owner set is 0x44fd5619e415bdfb8eacd888116a8fc60087d717 alone, threshold 1. swapOwner, addOwnerWithThreshold, removeOwner and changeThreshold (IsolatedOwnerManager.sol) are gated by SafeAuthorized: msg.sender must equal safe(), which initialize set to 0x8c226bdf1ab31eae8f55fdebfcc28fbd399ba2a4; setupOwners requires threshold 0, so initialize cannot run again. The Safe has no module enabled. Under EIP-8151 a key whose account has real code recovers nothing, so after an unprepared migration the Safe cannot reach threshold and cannot call swapOwner. The signed path is live at the block: key set, no code, nonce 0; Safe nonce 1, 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 115 addresses run this code.
- Ruled out: erc1271: checkNSignatures has the eth_sign and plain ecrecover branches and a stored-owner check; a bogus signature from the Safe reverts GS026.
- Ruled out: direct-path: every compiled function was read from the selector list; this contract has no function that calls the Safe or approveHash, and the Safe owner is this contract, not the key's account, so the key holder cannot confirm by a direct call.
- Ruled out: key-state: the stored key 0x44fd...d717 is set, has no code and nonce 0; threshold is 1.
- Ruled out: setter: swapOwner from the Safe succeeds in an eth_call and from the key's address reverts GS031; initialize reverts GS200 because threshold is 1.
- Ruled out: breaks-by-itself: the recovery calls forward all gas and the dossier lists no replays.
- Ruled out: unused-implementation: this is an initialized clone serving Safe 0x8c226b...a2a4, not the implementation 0x1987af...50f1.
- Ruled out: Copies: 115 addresses run this code; the other clones serve other Safes and are their own rows, and this card is about 0xb681...1cf alone. Clone 0x93684d94... has its own card.
- Ruled out: No module: the Safe has no enabled module, so no recovery route replaces the key after migration; the policy guardian signer co-owns the Safe and is a separate card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

---
id: waymontsafepolicyguardiansigner-5b34e701-rotate-signer-before-migrating
format: 2
title: Waymont policy guardian key must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the guardian key's account takes real code; the manager can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  name: WaymontSafePolicyGuardianSigner
  project: waymont
  code: verified
  code_url: https://etherscan.io/address/0x5b34e701393b197d267e6619d01711121f3e87ce#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the policy guardian manager set a new key with setPolicyGuardian before the current key's account takes
  real code.
evidence_level: source
checks:
- id: rec
  source: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  file: src/WaymontSafePolicyGuardianSigner.sol
  line: 291
  has: address signer = ecrecover(dataHash, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  file: src/WaymontSafePolicyGuardianSigner.sol
  line: 295
  has: if (signer == _policyGuardian || (signer == secondaryPolicyGuardian && signer != address(0)) || _policyGuardian
    == address(0) || policyGuardianPermanentlyDisabled || policyGuardianDisabled[Safe(payable(msg.sender))]) return
    bytes4(0x20c13b0b);
  says: it passes for the stored guardian keys or when the guardian is disabled
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  file: src/WaymontSafePolicyGuardianSigner.sol
  line: 301
  has: revert("Invalid policy guardian signature.");
  says: otherwise it refuses
  for:
  - evidence-1
- id: refuse
  call: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  data: '0x20c13b0b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  reverts_with: Invalid policy guardian signature.
  says: a signature that does not recover to the guardian key is refused for the Safe
  for:
  - evidence-1
  - what
- id: pg
  call: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  fn: policyGuardian()(address)
  is: '0xcb9400b032daf2d0b08dc6c4de16123f7567e510'
  says: the stored guardian key is 0xcb94...e510
  for:
  - evidence-2
  - justification
  - what
- id: sec
  call: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  fn: secondaryPolicyGuardian()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no secondary guardian is set
  for:
  - what
- id: perm
  call: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  fn: policyGuardianPermanentlyDisabled()(bool)
  is: false
  says: the guardian is not permanently disabled
  for:
  - evidence-1
  - what
- id: gcode
  code: '0xcb9400b032daf2d0b08dc6c4de16123f7567e510'
  is: empty
  says: the guardian key's account has no code
  for:
  - evidence-2
- id: gnonce
  nonce: '0xcb9400b032daf2d0b08dc6c4de16123f7567e510'
  is: 1797
  says: the guardian key's account has nonce 1797
  for:
  - evidence-2
- id: mgr
  call: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  fn: policyGuardianManager()(address)
  is: '0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a'
  says: the manager is 0x6716...f61a
  for:
  - action
  - evidence-2
  - justification
- id: mowners
  call: '0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a'
  fn: getOwners()(address[])
  is:
  - '0x51e5191af6b30ec64cb7650ca14d79a23c8cd568'
  - '0xb7a526e45d9e73a191528de630ab3fa941e8dd99'
  - '0x27a8485c2af7c48cd32937be1cdaeed9cba18fce'
  - '0xba5d6c1d68a2756a4ba1e858a27533c2368a0e5b'
  - '0x5022b51fda0de942ebadadd6ec6b0e727694252d'
  says: the manager is a Safe with five owners
  for:
  - evidence-2
- id: mth
  call: '0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a'
  fn: getThreshold()(uint256)
  is: 3
  says: three of them must confirm
  for:
  - evidence-2
- id: mo1
  code: '0x51e5191af6b30ec64cb7650ca14d79a23c8cd568'
  is: empty
  says: manager owner 1 has no code
  for:
  - notes
- id: mo2
  code: '0xb7a526e45d9e73a191528de630ab3fa941e8dd99'
  is: empty
  says: manager owner 2 has no code
  for:
  - notes
- id: mo3
  code: '0x27a8485c2af7c48cd32937be1cdaeed9cba18fce'
  is: empty
  says: manager owner 3 has no code
  for:
  - notes
- id: mo4
  code: '0xba5d6c1d68a2756a4ba1e858a27533c2368a0e5b'
  is: empty
  says: manager owner 4 has no code
  for:
  - notes
- id: mo5
  code: '0x5022b51fda0de942ebadadd6ec6b0e727694252d'
  is: empty
  says: manager owner 5 has no code
  for:
  - notes
- id: setsrc
  source: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  file: src/WaymontSafePolicyGuardianSigner.sol
  line: 112
  has: function setPolicyGuardian(address _policyGuardian) external onlyPolicyGuardianManager {
  says: setPolicyGuardian replaces the key, for the manager only
  for:
  - action
  - justification
- id: mgate
  source: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  file: src/WaymontSafePolicyGuardianSigner.sol
  line: 107
  has: require(msg.sender == policyGuardianManager, "Sender is not the policy guardian manager.");
  says: the manager check
  for:
  - action
  - justification
- id: setok
  call: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  data: '0xeda2f3dc0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a'
  is: 0x
  says: setPolicyGuardian called by the manager succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setno
  call: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  data: '0xeda2f3dc0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xcb9400b032daf2d0b08dc6c4de16123f7567e510'
  reverts_with: Sender is not the policy guardian manager.
  says: setPolicyGuardian from the key's own address reverts
  for:
  - action
- id: nolock
  source: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  file: src/WaymontSafePolicyGuardianSigner.sol
  line: 247
  has: function disablePolicyGuardianWithoutPolicyGuardian(Safe safe, bytes calldata signatures) external {
  says: a Safe can disable the guardian without its signature after the timelock
  for:
  - what
- id: tl
  call: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  fn: getPolicyGuardianTimelock(address)(uint256)
  args:
  - '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  is: 1209600
  says: the Safe's timelock is 1,209,600 seconds (two weeks)
  for:
  - what
- id: sdis
  call: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  fn: policyGuardianDisabled(address)(bool)
  args:
  - '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  is: false
  says: the guardian is not disabled for the Safe
  for:
  - evidence-1
  - what
- id: rdis
  call: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  fn: policyGuardianDisabled(address)(bool)
  args:
  - '0x67d7f935116f6482c6ecfa15384e3646a19f8a62'
  is: false
  says: the guardian is not disabled for the richest Safe
  for:
  - notes
- id: sowners
  call: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  fn: getOwners()(address[])
  is:
  - '0x93684d94d5e149a99b8e6027e029da5631ec0564'
  - '0x5b34e701393b197d267e6619d01711121f3e87ce'
  says: this contract is an owner of Safe 0x7c97...48ae
  for:
  - evidence-3
  - what
  - whose
- id: sth
  call: '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  fn: getThreshold()(uint256)
  is: 2
  says: that Safe needs both owners
  for:
  - evidence-3
  - what
- id: seth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae'
  is: '2982586485162696806'
  says: that Safe holds 2.98 ETH
  for:
  - evidence-3
  - whose
- id: rowners
  call: '0x67d7f935116f6482c6ecfa15384e3646a19f8a62'
  fn: getOwners()(address[])
  is:
  - '0x49faa6e8dbb373887a3b1268db3cdf8e3ec9f15c'
  - '0x5b34e701393b197d267e6619d01711121f3e87ce'
  says: this contract is an owner of Safe 0x67d7...8a62
  for:
  - evidence-3
  - what
  - whose
- id: rth
  call: '0x67d7f935116f6482c6ecfa15384e3646a19f8a62'
  fn: getThreshold()(uint256)
  is: 2
  says: that Safe needs both owners
  for:
  - evidence-3
  - what
- id: reth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x67d7f935116f6482c6ecfa15384e3646a19f8a62'
  is: '1445800538614575563'
  says: that Safe holds 1.45 ETH
  for:
  - evidence-3
  - whose
- id: rreth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: balanceOf(address)(uint256)
  args:
  - '0x67d7f935116f6482c6ecfa15384e3646a19f8a62'
  is: '124116460000000000000'
  says: that Safe holds 124.11646 rETH
  for:
  - evidence-3
  - whose
- id: glob
  source: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  file: src/WaymontSafePolicyGuardianSigner.sol
  line: 128
  has: function disablePolicyGuardianGlobally() external onlyPolicyGuardianManager {
  says: the manager can turn the guardian off for all Safes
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
- who: r-5b34e701, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: ''each needs both owners'' is false for 0x7c97...48ae, which has the Waymont timelocked
    recovery module 0x179b...1c09 enabled (1 recovery signer, 4-day timelock) that moves funds without owner 0x9368...0564.
    Say instead that every path of both Safes needs this contract''s confirmation, the recovery module of 0x7c97
    included (it asks this contract too).; what-2 (wording, optional): for 0x7c97 the module asks this contract
    as msg.sender = module, so a per-Safe disable after the timelock r (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: WaymontSafePolicyGuardianSigner, co-owner of 117 of the 123 Safes on singleton
    0xc962...2132 (incl. 0x7c97...48ae and the richest 0x67d7...8a62, 124.1 rETH). It passes a Safe''s legacy isValidSignature
    only when ECDSA recovers the stored policy guardian 0xcb94...e510 (no code, nonce 1797), unless the guardian
    is disabled. The manager Safe 0x6716...f61a (3 of 5) can replace or disable it (simulated); a Safe with threshold
    > 1 can disable it alone after a two-week timelock. A migrated guardian stalls Safes until then; nothing locks
    for good: INFORMATIONAL PQ-17, liveness. Refuter objected only to evidence-3''s ''each needs both owners'' (0x7c97
    also has a recovery module); the reader reworded it to the 2-of-2 threshold fact and resubmitted ACCEPTED.'
related: []
---

## What happens

This contract co-owns Safes and confirms for them when its stored policy guardian key signs (recovered with ECDSA) or the guardian is off. If that key's account takes real code, those Safes stop until the manager replaces or turns off the key, or a Safe disables it after its timelock.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x5b34e701393b197d267e6619d01711121f3e87ce#code) recovers the signature with ECDSA and passes only for the stored guardian key, unless the guardian is disabled.
- The key [0xcb9400b032daf2d0b08dc6c4de16123f7567e510](https://etherscan.io/address/0xcb9400b032daf2d0b08dc6c4de16123f7567e510) has no code and has nonce 1797; the [manager](https://etherscan.io/address/0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a), a 3-of-5 Safe, can replace it.
- It co-owns [this Safe](https://etherscan.io/address/0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae) (2.98 ETH) and [the richest](https://etherscan.io/address/0x67d7f935116f6482c6ecfa15384e3646a19f8a62) (124.1 rETH, 1.45 ETH), both with threshold 2 of 2 owners.

## Reviewer notes

### Mechanism

Safes on singleton 0xc962e67d9490e154d81181879ddf4cd3b65d2132 list this contract as an owner and ask it with v=0 through the legacy isValidSignature(bytes,bytes). isValidSignature (lines 274-302) recovers one 65-byte signature with ecrecover over keccak256(_data) and passes if the signer is policyGuardian (0xcb94...e510) or a nonzero secondaryPolicyGuardian (unset), or if the guardian is off: policyGuardian zero, permanently disabled, or policyGuardianDisabled[msg.sender]. Otherwise it passes only for _tempApprovedDataHash, set inside _validateSignatures. The manager (Safe 0x6716...f61a, threshold 3 of 5) can setPolicyGuardian, setSecondaryPolicyGuardian, disablePolicyGuardianGlobally or disablePolicyGuardianPermanently, and hand the role on in two steps. A Safe can call disablePolicyGuardian itself (a Safe transaction, which needs the guardian), or, with signatures of its other owners, queueDisablePolicyGuardian and, after getPolicyGuardianTimelock (default 1,209,600 seconds) and within one week, disablePolicyGuardianWithoutPolicyGuardian; _validateSignatures requires a Safe threshold above 1. The recovery modules call isValidSignature themselves, so policyGuardianDisabled is read for the module, not the Safe; only the manager's routes free them. Under EIP-8151 a guardian key with real code recovers nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: isValidSignature asks no signer contract; its only recovery is ecrecover, and a bogus signature from the Safe reverts 'Invalid policy guardian signature.'.
- Ruled out: direct-path: this contract cannot call a Safe or approveHash, so the guardian key cannot confirm by a direct call.
- Ruled out: key-state: policyGuardian is 0xcb9400b032daf2d0b08dc6c4de16123f7567e510 (no code, nonce 1797); secondaryPolicyGuardian is zero; not permanently disabled.
- Ruled out: setter: setPolicyGuardian from the manager succeeds in an eth_call and reverts for the key's address; the manager's owners are five accounts without code.
- Ruled out: breaks-by-itself: the recovery forwards all gas; no replays are listed.
- Ruled out: Scale: of the 123 Safes created on 0xc962...2132 by factory 0x4e1dcf7ad4e460cfd30791ccc4f9c8a4f820ec67 (ProxyCreation, blocks 17,444,000-26,438,999), 117 list this contract as an owner: 113 with two owners and threshold 2, four with it as sole owner and threshold 1 (no ETH; they lack the timelock route). None has the guardian disabled for it. 51 of them have a Waymont recovery module that requires this guardian.
- Ruled out: No filed card covers Waymont contracts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

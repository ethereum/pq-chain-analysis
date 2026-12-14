---
id: ethereumbridgestoragev2-dbd9164b-rotate-signer-before-migrating
format: 2
title: Bridge signer registry needs key rotation before signers move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until signers move to real code; the bridge's owner can replace those keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7'
  name: EthereumBridgeStorageV2
  code: verified
  code_url: https://etherscan.io/address/0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c#code
  proxy_of: '0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x09d4345eefdda263f503fbe25cbb7eca19a4f243'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any signer key with setSigners before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c'
  file: EthereumBridgeStorageV2.sol
  line: 75
  has: address recovered = ecrecover(msgHash, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c'
  file: EthereumBridgeStorageV2.sol
  lines:
  - 76
  - 77
  has: if (recovered > lastAddr && mapSigners[recovered]) verifiedSigners++;
  says: a recovered address counts only if it is a stored signer above the previous one
  for:
  - what
- id: quorum
  source: '0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c'
  file: EthereumBridgeStorageV2.sol
  lines:
  - 61
  - 62
  has: return (_getVerifiedSigners(msgHash, v, r, s, mapSigners) == (totalSigners / 2) + 1);
  says: the count of valid signers must equal half the stored signers plus one
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c'
  file: EthereumBridgeStorageV2.sol
  lines:
  - 824
  - 831
  has: return msgHash.signersVerification(v, r, s, _signers, _mapSigners);
  says: signerVerification checks the signatures against the stored signer set
  for:
  - what
- id: signers
  call: '0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7'
  fn: signers()(address[])
  is:
  - '0x35bb8a7530382ad1b551476a004386b1541828d8'
  - '0x399407b83a720c59823f2cc8ca0cf844409ee6b1'
  - '0x882e059904b2a868574992ad3d33281033237656'
  - '0x9996327a5c34c79cf336757cececfa7190921f15'
  - '0xd73d57b5a80b007967cbd3d1abb522b422cab613'
  says: the registry stores five signers
  for:
  - what
- id: sig1
  code: '0x35bb8a7530382ad1b551476a004386b1541828d8'
  is: empty
  says: the account has no code
  for:
  - notes
- id: sig2
  code: '0x399407b83a720c59823f2cc8ca0cf844409ee6b1'
  is: empty
  says: the account has no code
  for:
  - notes
- id: sig3
  code: '0x882e059904b2a868574992ad3d33281033237656'
  is: empty
  says: the account has no code
  for:
  - notes
- id: sig4
  code: '0x9996327a5c34c79cf336757cececfa7190921f15'
  is: empty
  says: the account has no code
  for:
  - notes
- id: sig5
  code: '0xd73d57b5a80b007967cbd3d1abb522b422cab613'
  is: empty
  says: the account has no code
  for:
  - notes
- id: junk
  call: '0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7'
  fn: signerVerification(bytes32,uint8[],bytes32[],bytes32[])(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - - 27
    - 28
    - 27
  - - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000002'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - - '0x0000000000000000000000000000000000000000000000000000000000000002'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: false
  says: signerVerification returns false for three made-up signatures
  for:
  - notes
- id: regbridge
  call: '0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7'
  fn: bridge()(address)
  is: '0x540356ad23cf863f42f991a452eb734f4559e635'
  says: the registry's bridge is 0x540356ad23cf863f42f991a452eb734f4559e635
  for:
  - what
- id: bridge-slot
  storage: '0x540356ad23cf863f42f991a452eb734f4559e635'
  slot: 102
  is: '0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7'
  says: the bridge's storage slot 102 holds this registry's address
  for:
  - what
- id: bridge-impl
  storage: '0x540356ad23cf863f42f991a452eb734f4559e635'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x86f17ff56e2c3c138d7e1ddf5a45dff098485122'
  says: the bridge's EIP-1967 implementation slot holds 0x86f17ff56e2c3c138d7e1ddf5a45dff098485122
  for:
  - what
- id: bridge-calls
  selector: '0x86f17ff56e2c3c138d7e1ddf5a45dff098485122'
  fn: signerVerification(bytes32,uint8[],bytes32[],bytes32[])
  says: the bridge implementation's code pushes the signerVerification selector
  for:
  - what
- id: guard
  source: '0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c'
  file: EthereumBridgeStorageV2.sol
  lines:
  - 720
  - 723
  has: require(msg.sender == bridge() || msg.sender == admin());
  says: onlyAllowedOwner admits only the stored bridge or admin
  for:
  - evidence-2
  - what
- id: setsig
  source: '0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c'
  file: EthereumBridgeStorageV2.sol
  lines:
  - 798
  - 809
  has: onlyAllowedOwner { emit SignersChanged(_signers, signers_); BridgeUtilsV2.updateMap(_signers, false, _mapSigners);
    delete _signers; _signers = signers_; BridgeUtilsV2.updateMap(signers_, true, _mapSigners);
  says: setSigners, guarded by onlyAllowedOwner, replaces the whole signer set
  for:
  - action
  - evidence-2
  - what
- id: setcallers
  source: '0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c'
  file: EthereumBridgeStorageV2.sol
  lines:
  - 779
  - 787
  has: onlyOwner { _admin = admin_; _bridge = bridge_; }
  says: setCallers lets the owner set the admin and the bridge
  for:
  - notes
- id: owner
  call: '0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7'
  fn: owner()(address)
  is: '0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27'
  says: the registry's owner is 0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27
  for:
  - justification
- id: bowner
  call: '0x540356ad23cf863f42f991a452eb734f4559e635'
  fn: owner()(address)
  is: '0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27'
  says: the bridge's owner is 0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27
  for:
  - action
  - what
- id: owner-code
  code: '0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: owner-nonce
  nonce: '0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27'
  is: 44
  says: the owner account has sent 44 transactions
  for:
  - notes
- id: fwd-ok
  call: '0x540356ad23cf863f42f991a452eb734f4559e635'
  data: '0xa3772662000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27'
  is: 0x
  says: the bridge's setSigners called by its owner succeeds
  for:
  - action
  - justification
  - what
- id: fwd-other
  call: '0x540356ad23cf863f42f991a452eb734f4559e635'
  data: '0xa3772662000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: the bridge's setSigners called by another account reverts as not the owner
  for:
  - what
- id: fwd-override
  call: '0x540356ad23cf863f42f991a452eb734f4559e635'
  data: '0xa3772662000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27'
  override:
    '0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000065': '0x0000000000000000000000002222222222222222222222222222222222222222'
        '0x0000000000000000000000000000000000000000000000000000000000000066': '0x0000000000000000000000002222222222222222222222222222222222222222'
  reverts: true
  says: with the registry's admin and bridge slots replaced, the bridge's setSigners called by its owner reverts
  for:
  - action
  - justification
  - what
- id: callers-ok
  call: '0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7'
  data: '0xb831c422000000000000000000000000d69d4ebabc988d7dd1ecf2800f8aba60c04d9c27000000000000000000000000540356ad23cf863f42f991a452eb734f4559e635'
  from: '0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27'
  is: 0x
  says: setCallers called by the registry's owner succeeds
  for:
  - notes
- id: admin
  call: '0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7'
  fn: admin()(address)
  is: '0xa5b3624070adf64bc9ba79a9554683d5136bd410'
  says: the registry's admin is 0xa5b3624070adf64bc9ba79a9554683d5136bd410
  for:
  - notes
- id: admin-impl
  storage: '0xa5b3624070adf64bc9ba79a9554683d5136bd410'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xbcf21586c90c72241ad7197bedc29037252517dd'
  says: the admin's EIP-1967 implementation slot holds 0xbcf21586c90c72241ad7197bedc29037252517dd
  for:
  - notes
- id: admin-nosel
  selector: '0xbcf21586c90c72241ad7197bedc29037252517dd'
  fn: setSigners(address[])
  absent: true
  says: the admin implementation's code has no setSigners selector
  for:
  - notes
- id: ps-junk
  call: '0x540356ad23cf863f42f991a452eb734f4559e635'
  data: '0x4fae65010000000000000000000000000000000000000000000000000000000000726cf800000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003'
  from: '0xf690bb73927857b9011ce86a75de7e7dae370f95'
  override:
    '0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000065': '0x0000000000000000000000002222222222222222222222222222222222222222'
        '0x0000000000000000000000000000000000000000000000000000000000000066': '0x0000000000000000000000002222222222222222222222222222222222222222'
  is: 0x
  says: processSigners from a relayer with made-up signatures, the registry's admin and bridge slots replaced, does
    not revert
  for:
  - notes
- id: relayers
  call: '0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7'
  fn: relayers()(address[])
  is:
  - '0xf690bb73927857b9011ce86a75de7e7dae370f95'
  - '0xe7a0a8c4d729b11d76c567208116f54306c408b5'
  says: the registry stores two relayers
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-dbd9164b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (signer registry for bridge 0x540356ad23cf863f42f991a452eb734f4559e635): relays need
    3 of 5 stored ECDSA signers; the bridge owner can rotate them with setSigners. INFORMATIONAL candidate. The
    refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e414308de6e746c760a883064043539b972258d4ba3e07a733eb9c0b9343d8f7"
related: []
---

## What happens

This registry approves the bridge's relays when exactly three of its five signer keys sign with ECDSA. A signer whose account takes real code stops counting; if three do, relays stop. An EIP-7702 delegation keeps working. The bridge's owner can replace the signers today.

## Evidence

- [signersVerification](https://etherscan.io/address/0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c#code) recovers each signature with ecrecover and needs half the stored signers plus one.
- [setSigners](https://etherscan.io/address/0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c#code) replaces the whole signer set when the bridge or the registry's admin calls it.

## Reviewer notes

### Mechanism

The registry is a proxy to EthereumBridgeStorageV2 (0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c). signerVerification (lines 824-831) runs signersVerification (lines 49-63): _getVerifiedSigners (lines 65-80) recovers each (v, r, s) with ecrecover, counts a recovered address only if it is a stored signer above the previous one, and the count must equal half the stored signers plus one. Five signers are stored, so exactly three distinct keys must sign. The bridge 0x540356ad23cf863f42f991a452eb734f4559e635 (unverified implementation 0x86f17ff56e2c3c138d7e1ddf5a45dff098485122) holds this registry in storage slot 102 and its code pushes the signerVerification selector. setSigners (lines 798-809) is guarded by onlyAllowedOwner (lines 720-723): the registry's bridge or admin. The bridge's own setSigners accepts its owner 0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27 (an account with no code) and rejects others; with the registry's admin and bridge slots replaced, the owner's call reverts, so it forwards into this registry. The registry's owner (the same account) can also name itself admin with setCallers (lines 779-787), and a call of it from the owner succeeds. The registry's admin 0xa5b3624070adf64bc9ba79a9554683d5136bd410 runs code with no setSigners selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: _getVerifiedSigners has none (lines 65-80).
- Ruled out: unset or junk keys: five signers are stored, none has code, and signerVerification returns false for three made-up signatures.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas (line 75).
- Ruled out: processSigners from a relayer with made-up signatures: with the registry's caller slots replaced it still does not revert, so it wrote nothing to this registry.
- Ruled out: a later on-chain recheck of a signature someone else relied on: signatures are checked in the relay call that uses them.

### Questions

- Do relays still run? The bridge 0x540356ad23cf863f42f991a452eb734f4559e635 emitted no logs in blocks 26,419,000 to 26,438,999, and its relayers 0xf690bb73927857b9011ce86a75de7e7dae370f95 and 0xe7a0a8c4d729b11d76c567208116f54306c408b5 hold about 0.000022 ETH each. When was processPack or processSigners last called?
- Do both processPack and processSigners of the bridge's unverified implementation 0x86f17ff56e2c3c138d7e1ddf5a45dff098485122 pass their signatures to this registry's signerVerification?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

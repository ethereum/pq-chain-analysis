---
id: mainnetdeliveryverifier-c61f6b51-fixed-signer
format: 2
title: Wormhole guardian check needs a guardian's vouch once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a guardian moves its account to real code; its account can vouch by sending the public
  VAA check.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  name: MainnetDeliveryVerifier
  code: verified
  code_url: https://etherscan.io/address/0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Plan for a guardian's account to send and vouch in the VAA check once it takes real code, or deploy a new
  verifier with fresh guardians.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  file: Messages.sol
  line: 116
  has: address signatory = ecrecover(hash, sig.v, sig.r, sig.s);
  says: each guardian signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: guardian-key
  source: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  file: Messages.sol
  line: 134
  has: if(signatory != guardianSet.keys[sig.guardianIndex]){
  says: the recovered address must equal the guardian key at its index
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  file: Messages.sol
  line: 119
  has: require(signatory != address(0), "ecrecover failed with signature");
  says: a recovery that returns no address reverts the call
  for:
  - action
  - justification
  - what
- id: quorum
  source: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  file: Messages.sol
  line: 216
  has: return ((numGuardians * 2) / 3) + 1;
  says: quorum is two thirds of the keys plus one
  for:
  - evidence-1
  - what
- id: q19
  call: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  fn: quorum(uint256)(uint256)
  args:
  - 19
  is: 13
  says: 13 signatures make a quorum of 19 guardians
  for:
  - evidence-1
  - what
- id: set
  call: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 7
  is:
  - - '0x5893B5A76c3f739645648885bDCcC06cd70a3Cd3'
    - '0xfF6CB952589BDE862c25Ef4392132fb9D4A42157'
    - '0x114De8460193bdf3A2fCf81f86a09765F4762fD1'
    - '0x107A0086b32d7A0977926A205131d8731D39cbEB'
    - '0x8C82B2fd82FaeD2711d59AF0F2499D16e726f6b2'
    - '0x42579bFFbCF4276E290aB8E4C162bd4052b97970'
    - '0x938f104AEb5581293216ce97d771e0CB721221B1'
    - '0xF3ea0AD4FFB5a178AE4EBc21861651B25BdcbB91'
    - '0x9D16870160e703324D057c3361c34C5beFBa2c34'
    - '0x000aC0076727b35FBea2dAc28fEE5cCB0fEA768e'
    - '0xAF45Ced136b9D9e24903464AE889F5C8a723FC14'
    - '0xf93124b7c738843CBB89E864c862c38cddCccF95'
    - '0xD2CC37A4dc036a8D232b48f62cDD4731412f4890'
    - '0xDA798F6896A3331F64b48c12D1D57Fd9cbe70811'
    - '0xaE565927Bb8dB25CD8Bf3e7BB663D70023e4Ea78'
    - '0x3F851Ad586A47ceF8d04748f33ab0D71395f06b4'
    - '0x178e21ad2E77AE06711549CFBB1f9c7a9d8096e8'
    - '0x7899cEAB1DC961Dae9defDB7A4f521269a5448FC'
    - '0x61D9800f9FCb4160FB0C6cf3A0902592bAC2B434'
  - 1793745778
  says: guardian set 7 holds the 19 fixed keys and expiry 1793745778
  for:
  - evidence-1
  - justification
  - what
- id: wormhole-set
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 7
  is:
  - - '0x5893B5A76c3f739645648885bDCcC06cd70a3Cd3'
    - '0xfF6CB952589BDE862c25Ef4392132fb9D4A42157'
    - '0x114De8460193bdf3A2fCf81f86a09765F4762fD1'
    - '0x107A0086b32d7A0977926A205131d8731D39cbEB'
    - '0x8C82B2fd82FaeD2711d59AF0F2499D16e726f6b2'
    - '0x42579bFFbCF4276E290aB8E4C162bd4052b97970'
    - '0x938f104AEb5581293216ce97d771e0CB721221B1'
    - '0xF3ea0AD4FFB5a178AE4EBc21861651B25BdcbB91'
    - '0x9D16870160e703324D057c3361c34C5beFBa2c34'
    - '0x000aC0076727b35FBea2dAc28fEE5cCB0fEA768e'
    - '0xAF45Ced136b9D9e24903464AE889F5C8a723FC14'
    - '0xf93124b7c738843CBB89E864c862c38cddCccF95'
    - '0xD2CC37A4dc036a8D232b48f62cDD4731412f4890'
    - '0xDA798F6896A3331F64b48c12D1D57Fd9cbe70811'
    - '0xaE565927Bb8dB25CD8Bf3e7BB663D70023e4Ea78'
    - '0x3F851Ad586A47ceF8d04748f33ab0D71395f06b4'
    - '0x178e21ad2E77AE06711549CFBB1f9c7a9d8096e8'
    - '0x7899cEAB1DC961Dae9defDB7A4f521269a5448FC'
    - '0x61D9800f9FCb4160FB0C6cf3A0902592bAC2B434'
  - 0
  says: Wormhole's current guardian set 7 holds the same 19 keys
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  file: MainnetDeliveryVerifier.sol
  line: 30
  has: _state.guardianSets[setIndex] = Structs.GuardianSet(dynamicKeys, end);
  says: the constructor stores the 19 keys and the expiry once
  for:
  - action
  - evidence-2
  - justification
  - what
- id: immutable
  source: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  file: MainnetDeliveryVerifier.sol
  line: 14
  has: uint32 public immutable validUntil;
  says: the expiry validUntil is immutable
  for:
  - action
  - evidence-2
  - what
- id: window
  source: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  file: MainnetDeliveryVerifier.sol
  lines:
  - 46
  - 50
  has: block.timestamp >= validFrom && block.timestamp < validUntil && block.timestamp < deadline && deadline <=
    validUntil,
  says: verify requires the block time to be before validUntil
  for:
  - what
- id: validuntil
  call: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  fn: validUntil()(uint32)
  is: 1793745778
  says: validUntil is 1793745778, 3 November 2026
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time is 1794969479, 18 November 2026
  for:
  - what
- id: verify-reverts
  call: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  fn: verify(bytes,bytes,uint64)(bytes32)
  args:
  - 0x
  - 0x
  - 1793745778
  reverts_with: claim or policy expired
  says: verify reverts on its expiry guard at the block
  for:
  - evidence-3
  - what
- id: live-source
  source: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  file: Messages.sol
  lines:
  - 16
  - 20
  has: (valid, reason) = verifyVMInternal(vm, false);
  says: the public parseAndVerifyVM runs the guardian check on the parsed VAA
  for:
  - evidence-3
  - what
- id: live-vm
  call: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  fn: parseAndVerifyVM(bytes)((uint8,uint32,uint32,uint16,bytes32,uint64,uint8,bytes,uint32,(bytes32,bytes32,uint8,uint8)[],bytes32),bool,string)
  args:
  - '0x0100000007006aea6371000000000001f4693ab623dddd6cfedefe6ad7d3f2c30367ea72b9ab309fa9e0d4d03e62d52f000000000000000020'
  is:
  - - 1
    - 1793745777
    - 0
    - 1
    - '0xf4693ab623dddd6cfedefe6ad7d3f2c30367ea72b9ab309fa9e0d4d03e62d52f'
    - 0
    - 32
    - 0x
    - 7
    - []
    - '0x08ddbdf2b16411d1d7bae04401cfce4b2891261d050c7de6fff0d84c6d9d3e9b'
  - false
  - no quorum
  says: the inherited VAA check runs at the block, reads set 7 and returns no quorum with no signatures
  for:
  - action
  - evidence-3
  - justification
  - what
- id: impl-slot
  storage: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty at the block
  for:
  - evidence-2
- id: no-upgrade
  selector: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade2
  selector: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - action
  - evidence-2
  - what
- id: no-setter
  selector: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  fn: setGuardianSet(address[])
  absent: true
  says: the contract has no setGuardianSet function
  for:
  - action
  - evidence-2
  - what
- id: code
  code: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  is: contract
  bytes: 9170
  says: the address runs 9,170 bytes of code at the block
  for:
  - evidence-2
- id: public-check
  source: '0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543'
  file: Messages.sol
  line: 16
  has: function parseAndVerifyVM(bytes calldata encodedVM) public view returns
  says: the VAA check is public with no caller restriction
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: ecrecover matches the fixed 19 guardian keys, parseAndVerifyVM is public and the VAA digest names no caller, so a guardian can send it and vouch; covered"
  claims: "e1384f81d9a33771976a18da31d1235d7ab7a2d85a9d8bcd56ee34361a31466f"
related: []
---

## What happens

Wormhole guardian signatures are checked with ECDSA, 13 of 19 against a fixed set. Its delivery policy expired in November 2026 and no setter reopens it; the public VAA check runs. Real code at a guardian counts only when its account vouches, which it can do by sending the VAA check; 7702 works.

## Evidence

- The [verified source](https://etherscan.io/address/0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543#code) recovers signatures with ECDSA, matches the guardian key at its index, and needs 13 of 19.
- The [constructor](https://etherscan.io/address/0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543#code) stores the 19 keys and the expiry once; no function changes either, and the contract is not a proxy.
- [verify](https://etherscan.io/address/0xc61f6b51a37eee28adc37db4c2845e9dd3d6a543#code) reverts with "claim or policy expired" at the block; the public VAA check still runs.

## Reviewer notes

### Mechanism

The verifier inherits Wormhole's Messages. The constructor (MainnetDeliveryVerifier.sol 17-37) stores 19 keys in _state.guardianSets[7] with expiry end and sets the set index; nothing else writes them, and the contract is not a proxy. verify (44-60) requires block.timestamp < validUntil and deadline <= validUntil (46-50), then calls this.parseAndVerifyVM (52). parseAndVerifyVM (Messages.sol 16-20) calls verifyVMInternal (40-102), which loads getGuardianSet (42), skips expiry for the current index (80), requires quorum(keys.length) signatures (90; quorum 13 of 19, 216), and calls verifySignatures (95). verifySignatures (111-141) recovers each signature with ecrecover (116), reverts on address 0 (119), and requires the recovered address to equal guardianSet.keys[sig.guardianIndex] (134); no ERC-1271 branch. At block 26,438,999, validUntil() is 1,793,745,778 (2026-11-03), block time is 1,794,969,479 (2026-11-18), and verify reverts with 'claim or policy expired'; no setter or upgrade exists. The inherited public parseAndVerifyVM remains callable and returns 'no quorum' for a VAA with no signatures, so the fixed-key check is still live. Under EIP-8151 a guardian with real code makes ecrecover return 0 unless its own code vouches in the transaction; the guardian's account can send the public parseAndVerifyVM itself and vouch, so the amended text covers it (lead's 15:00 interim on #209).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a guardian with code: verifySignatures only calls ecrecover and compares with guardianSet.keys[sig.guardianIndex] (Messages.sol 111-141).
- Ruled out: the delivery path still open: verify reverts 'claim or policy expired' at the block (validUntil 1793745778 before block time 1794969479); the public parseAndVerifyVM remains callable and reads set 7.
- Ruled out: a setter or upgrade: not a proxy, validUntil immutable, no upgradeTo, upgradeToAndCall or setGuardianSet selector, constructor the only writer.
- Ruled out: a direct path without a signature: payload only frames a receipt; verify and parseAndVerifyVM are the only signature checks and no other function returns the delivery hash.
- Ruled out: a different root issue: ecrecover runs with all gas, the check is in the same call that uses the VAA, and the recovered address is compared with stored guardian keys, not the caller or a named user.
- Ruled out: an EIP-7702 delegation: still recovers, so the card says a delegation keeps working.
- Ruled out: other copies: the dossier lists one copy and no code family; this card is this address alone.
- Ruled out: submitters cannot make a guardian vouch in their own call: only the guardian's own code writes the vouch, so the fix is the guardian's account sending the check.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.

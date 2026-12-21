---
id: feemanagerv3-5c591971-rotate-signer-before-migrating
format: 2
title: FeeManagerV3 refuses fee updates if its Lit key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Updates fail only once the Lit key's account takes real code, and the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  name: FeeManagerV3
  code: verified
  code_url: https://etherscan.io/address/0x5c591971f4b3875a6d443b53a6fd7071c6e966fd#code
  copies: 2
  family: fcdc7aa542827e4e8f314310f39321b6
  upgradeable: 'no'
  admin: '0xf5e6471851d517f1985d5c18d97141e6d4ed1ecf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new key with updateLitPublicKey before the Lit key's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  file: FeeManagerV3.sol
  line: 4196
  has: (address recovered, , ) = ECDSA.tryRecover(keccak256(abi.encode(inputData, timestamp)), signature);
  says: updateFee recovers the signer of the input data with ECDSA
  for:
  - evidence-1
  - what
- id: trynorevert
  source: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  file: FeeManagerV3.sol
  lines:
  - 172
  - 175
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: tryRecover returns zero, without reverting, when ecrecover gives zero
  for:
  - evidence-1
  - what
- id: compare
  source: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  file: FeeManagerV3.sol
  lines:
  - 4199
  - 4201
  has: if (recovered != litPublicKey) {
  says: any recovered address other than the stored Lit key reverts with SignatureFailed
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  file: FeeManagerV3.sol
  lines:
  - 4217
  - 4219
  has: if (!verifier.verifyProof(proof, instances)) {
  says: the stored verifier must accept the proof
  for:
  - what
- id: store
  source: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  file: FeeManagerV3.sol
  line: 4224
  has: dynamicFee = ((((dynamicFeeUnscaled * scalingFactorMul) / scalingFactorDiv) + 5e12) / 1e13) * 1e13;
  says: an accepted update writes dynamicFee
  for:
  - what
- id: setter
  source: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  file: FeeManagerV3.sol
  lines:
  - 4155
  - 4157
  has: function updateLitPublicKey(address _litPublicKey) public onlyOwner {
  says: the owner can replace the Lit key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: litcomment
  source: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  file: FeeManagerV3.sol
  lines:
  - 4105
  - 4106
  has: // lit network public key
  says: the stored key is the Lit network's key
  for:
  - action
- id: no1271
  bytecode: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no1271legacy
  bytecode: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: owner
  call: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  fn: owner()(address)
  is: '0xf5e6471851d517f1985d5c18d97141e6d4ed1ecf'
  says: the owner is 0xf5e6…1ecf
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xf5e6471851d517f1985d5c18d97141e6d4ed1ecf'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
  - justification
- id: litkey
  call: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  fn: litPublicKey()(address)
  is: '0x5a284aa2a6cc1f4a46fa1dc44232267fa569305d'
  says: the stored Lit key is 0x5a28…305d
  for:
  - what
- id: litcode
  code: '0x5a284aa2a6cc1f4a46fa1dc44232267fa569305d'
  is: empty
  says: the Lit key's account has no code
  for:
  - notes
- id: litnonce
  nonce: '0x5a284aa2a6cc1f4a46fa1dc44232267fa569305d'
  is: 0
  says: the Lit key's account has sent no transaction
  for:
  - notes
- id: verifier
  call: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  fn: verifier()(address)
  is: '0xa1e8a03882c5b5c3a3537c607578dd523f829bb6'
  says: the stored verifier is 0xa1e8…9bb6
  for:
  - notes
- id: verifiercode
  code: '0xa1e8a03882c5b5c3a3537c607578dd523f829bb6'
  is: contract
  bytes: 21359
  says: the verifier has 21,359 bytes of code
  for:
  - notes
- id: expiry
  call: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  fn: signatureExpiryThreshold()(uint256)
  is: 1800
  says: a signed timestamp is accepted for 1,800 seconds
  for:
  - notes
- id: fee
  call: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  fn: dynamicFee()(uint256)
  is: 0
  says: the stored fee is 0
  for:
  - what
- id: desc
  call: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  fn: description()(string)
  is: AAVEETH6h
  says: its description is AAVEETH6h
  for:
  - notes
- id: predeploy
  code: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  is: empty
  at: 23140906
  says: the address had no code at block 23,140,906
  for:
  - notes
- id: deployed
  code: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  is: contract
  bytes: 3285
  at: 23140907
  says: the contract has run here since block 23,140,907
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  is: 0
  says: the contract holds 0 ETH
  for:
  - notes
- id: simzero
  call: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  fn: updateFee(bytes,uint256[],uint256,uint256,bytes)()
  args:
  - 0x
  - - 1
  - 1794969479
  - 1
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  reverts_with: '0x6714e17a'
  says: a signature that recovers zero, as EIP-8151 returns for a signer with real code, reverts with SignatureFailed
  for:
  - evidence-1
  - justification
  - what
- id: simok
  call: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  fn: updateFee(bytes,uint256[],uint256,uint256,bytes)()
  args:
  - 0x
  - - 1
  - 1794969479
  - 1
  - '0xd96ab9835965e190edcb6c4da60d2c6c797d649402242b997189ecd76153f70d073f417c15d58d5b98987e6f133f6bea959321ebaed38f8a8784194efda5357f1b'
  override:
    '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000001111111111111111111111111111111111111111'
    '0x1111111111111111111111111111111111111111':
      code: '0x600160005260206000f3'
  is: []
  says: with a test key stored and a verifier that accepts, a call signed by that key succeeds
  for:
  - what
- id: copy-code
  bytecode: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  has: a26469706673582212205e93e1fb9196b5db095585599d4a2d54dcbfbbb6af8fc2f6d799941d07e5745d64736f6c634300081e0033
  says: 0x6e09…c3c7 ends in the same compiler metadata as this code
  for:
  - evidence-3
  - what
- id: own-code
  bytecode: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  has: a26469706673582212205e93e1fb9196b5db095585599d4a2d54dcbfbbb6af8fc2f6d799941d07e5745d64736f6c634300081e0033
  says: this code ends in that compiler metadata
  for:
  - evidence-3
  - what
- id: copy-pre
  code: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  is: empty
  at: 23140913
  says: 0x6e09…c3c7 had no code at block 23,140,913
  for:
  - notes
- id: copy-dep
  code: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  is: contract
  bytes: 3285
  at: 23140914
  says: 0x6e09…c3c7 has run 3,285 bytes of code since block 23,140,914
  for:
  - notes
- id: copy-owner
  call: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  fn: owner()(address)
  is: '0xb7aadd330a64088a85e500874dcdcfb7f253feb4'
  says: 0x6e09…c3c7 is owned by 0xb7aa…feb4
  for:
  - evidence-3
- id: copy-fee
  call: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  fn: dynamicFee()(uint256)
  is: 2880000000000000
  says: 0x6e09…c3c7 stores a fee of 2.88e15
  for:
  - evidence-3
  - what
- id: copy-desc
  call: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  fn: description()(string)
  is: AAVEETH6h
  says: 0x6e09…c3c7 has the description AAVEETH6h
  for:
  - notes
- id: v2-owner
  call: '0x522eb7a9b94fc016e98e35e8562c79ddda8aefc0'
  fn: owner()(address)
  is: '0xb7aadd330a64088a85e500874dcdcfb7f253feb4'
  says: FeeManagerV3_v2 0x522e…efc0 is owned by 0xb7aa…feb4
  for:
  - notes
- id: v2-fee
  call: '0x522eb7a9b94fc016e98e35e8562c79ddda8aefc0'
  fn: dynamicFee()(uint256)
  is: 2920000000000000
  says: 0x522e…efc0 stores a fee of 2.92e15
  for:
  - notes
- id: v2-desc
  call: '0x522eb7a9b94fc016e98e35e8562c79ddda8aefc0'
  fn: description()(string)
  is: AAVEETH6h
  says: 0x522e…efc0 has the description AAVEETH6h
  for:
  - notes
- id: feeslot
  storage: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  slot: 7
  is: 0
  says: dynamicFee's storage slot 7 holds 0
  for:
  - what
- id: vault
  call: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  fn: vault()(address)
  is: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  says: its vault is Balancer's V3 vault 0xba13…9ba9
  for:
  - what
- id: pool-mgr
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  data: '0xe9ddeb2600000000000000000000000012216142f02663d7a3f3016ac4bbbaa1d0b05db8'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000006e09d8ef4b4139053b670cc5912811c99449c3c70000000000000000000000000000000000000000000000000000000000000000'
  says: the vault names the copy 0x6e09…c3c7, not this address, as swap fee manager of pool 0x1221…5db8
  for:
  - evidence-3
  - what
- id: pool-fee
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: getStaticSwapFeePercentage(address)(uint256)
  args:
  - '0x12216142f02663d7a3f3016ac4bbbaa1d0b05db8'
  is: 2880000000000000
  says: pool 0x1221…5db8's swap fee is 2.88e15, the copy's fee
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-5c591971, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 and facts: this address has never been used. Its only transaction is its creation at block
    23,140,907 (Blockscout: 0 transactions to it), and its fee slot was never written. The same deployer created
    the identical copy 0x6e09…c3c7 at block 23,140,914; that copy is the one in use (pool 0x1221…5db8 names it swap
    fee manager and carries its fee 2.88e15). ''Activity: not established'' should read ''never called since deployment''.;
    Per the rule that a card describes one address in use, this row s (the card was edited after this answer)'
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FeeManagerV3 (first deployment): updateFee accepts only an ECDSA signature from the stored Lit
    key 0x5a28 (no code); any other recovery, zero included, reverts SignatureFailed; the owner (EOA) can updateLitPublicKey.
    Dormant: never used (fee slot 0); the Balancer V3 vault names the copy 0x6e09 (now an added row), not this address,
    as swap fee manager of pool 0x1221. LOW -> INFORMATIONAL PQ-17, liveness. The refuter objected that ''live''
    was wrong for a never-used deployment and that the copy in use went unnamed; the author revised it to dormant,
    naming 0x6e09 with checks, and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: FeeManagerV3.sol:4196-4201 and pinned checks establish signature failure after migration; the owner can rotate the key, dormancy is disclosed, and no duplicate exists."
  claims: "ea4dc2684b747366a1cc57d666ae5ff9c11591b692ee3615b0c6b323d1591c07"
related: []
---

## What happens

It sets a swap fee when its verifier accepts a proof and its stored Lit key signed the input with ECDSA. If that account takes real code, updates revert until the owner sets a new key. It is dormant: it stores no fee, and Balancer's vault names its copy 0x6e09…c3c7 as the pool's fee manager.

## Evidence

- [updateFee](https://etherscan.io/address/0x5c591971f4b3875a6d443b53a6fd7071c6e966fd#code) recovers the signature with ECDSA and reverts with SignatureFailed unless it is the stored Lit key; a recovery of zero reverts the same way.
- [updateLitPublicKey](https://etherscan.io/address/0x5c591971f4b3875a6d443b53a6fd7071c6e966fd#code) lets the owner, [0xf5e6…1ecf](https://etherscan.io/address/0xf5e6471851d517f1985d5c18d97141e6d4ed1ecf), replace the key; that account has no code.
- Balancer's vault names the copy [0x6e09…c3c7](https://etherscan.io/address/0x6e09d8ef4b4139053b670cc5912811c99449c3c7), owned by 0xb7aa…feb4, as swap fee manager of pool 0x1221…5db8, whose fee is the copy's.

## Reviewer notes

### Mechanism

updateFee (lines 4180-4226) is open to any caller. It reverts with SignatureFailed when the timestamp is more than signatureExpiryThreshold (1,800 s, owner setter) old, recovers the signer of keccak256(abi.encode(inputData, timestamp)) with OpenZeppelin's tryRecover (line 4196), which returns zero without reverting when ecrecover gives zero (lines 172-175), and reverts with SignatureFailed unless the result is the stored litPublicKey (lines 4199-4201), 0x5a28…305d, an account with no code and nonce 0. It then asks the stored verifier, 0xa1e8…9bb6 (21,359 bytes of code), to accept the proof (lines 4217-4219) and writes dynamicFee (line 4224). Simulated at the block: a zero signature reverts with 0x6714e17a, SignatureFailed; with a test key stored and a verifier that returns true, a signed call succeeds. Under EIP-8151 ecrecover returns zero for a signer with real code, so the path reverts as in that simulation. The owner, 0xf5e6…1ecf, an account with no code, sets the key with updateLitPublicKey (lines 4155-4157). The path is dormant: nothing pauses it, the key is set and the verifier has code, but dynamicFee (slot 7) is 0. The copy in use is 0x6e09…c3c7: same code since block 23,140,914 (this one since 23,140,907), owner 0xb7aa…feb4, fee 2.88e15; the vault names it swap fee manager of pool 0x1221…5db8, whose fee is 2.88e15. FeeManagerV3_v2 0x522e…efc0 (fee 2.92e15) has the same owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a key with real code: neither isValidSignature selector is in the code, and updateFee only compares the recovered address (lines 4196-4201).
- Ruled out: a fixed gas budget for the recovery: tryRecover uses Solidity's ecrecover (line 172), which forwards the remaining gas.
- Ruled out: a zero key that a zero recovery would match: litPublicKey is 0x5a28…305d at the block.
- Ruled out: a proxy: the code has no upgrade path and sets its key in the constructor; it had no code at block 23,140,906.
- Ruled out: the copy 0x6e09d8ef4b4139053b670cc5912811c99449c3c7: same code, in use, with its own owner, key and fee; it has its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

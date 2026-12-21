---
id: feemanagerv3-6e09d8ef-rotate-signer-before-migrating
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
  address: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  name: FeeManagerV3
  code: verified
  code_url: https://etherscan.io/address/0x6e09d8ef4b4139053b670cc5912811c99449c3c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7aadd330a64088a85e500874dcdcfb7f253feb4'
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
  source: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  file: FeeManagerV3.sol
  line: 4196
  has: (address recovered, , ) = ECDSA.tryRecover(keccak256(abi.encode(inputData, timestamp)), signature);
  says: updateFee recovers the signer of the input data with ECDSA
  for:
  - evidence-1
  - what
- id: trynorevert
  source: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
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
  source: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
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
  source: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  file: FeeManagerV3.sol
  lines:
  - 4217
  - 4219
  has: if (!verifier.verifyProof(proof, instances)) {
  says: the stored verifier must accept the proof
  for:
  - what
- id: store
  source: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  file: FeeManagerV3.sol
  line: 4224
  has: dynamicFee = ((((dynamicFeeUnscaled * scalingFactorMul) / scalingFactorDiv) + 5e12) / 1e13) * 1e13;
  says: an accepted update writes dynamicFee
  for:
  - what
- id: publish
  source: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  file: FeeManagerV3.sol
  lines:
  - 4236
  - 4240
  has: admin.setStaticSwapFeePercentage(pools[i], fee);
  says: publishFee sets the stored fee on the pools given through the vault
  for:
  - what
- id: setter
  source: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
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
  source: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  file: FeeManagerV3.sol
  lines:
  - 4105
  - 4106
  has: // lit network public key
  says: the stored key is the Lit network's key
  for:
  - action
- id: no1271
  bytecode: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no1271legacy
  bytecode: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: owner
  call: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  fn: owner()(address)
  is: '0xb7aadd330a64088a85e500874dcdcfb7f253feb4'
  says: the owner is 0xb7aa…feb4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-threshold
  call: '0xb7aadd330a64088a85e500874dcdcfb7f253feb4'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 signatures
  for:
  - evidence-2
  - justification
  - what
- id: safe-owners
  call: '0xb7aadd330a64088a85e500874dcdcfb7f253feb4'
  fn: getOwners()(address[])
  is:
  - '0xbb863bce1d7afbb84e35e31e87cdcddaf9952599'
  - '0xec6bb68e2099717d627944ec43f7334c6024b481'
  - '0x3bc31c6fc377d3a5825b9259cf4c3ea7e87a6910'
  says: the owner Safe has 3 owners
  for:
  - evidence-2
- id: safe-version
  call: '0xb7aadd330a64088a85e500874dcdcfb7f253feb4'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - notes
- id: litkey
  call: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  fn: litPublicKey()(address)
  is: '0x1a601e2aadb0710c587b7c6b13a0142907022508'
  says: the stored Lit key is 0x1a60…2508
  for:
  - what
- id: litcode
  code: '0x1a601e2aadb0710c587b7c6b13a0142907022508'
  is: empty
  says: the Lit key's account has no code
  for:
  - notes
- id: litnonce
  nonce: '0x1a601e2aadb0710c587b7c6b13a0142907022508'
  is: 0
  says: the Lit key's account has sent no transaction
  for:
  - notes
- id: verifier
  call: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  fn: verifier()(address)
  is: '0xbda7b85529d70e7c5895bae5cb20cf9bc5a652ca'
  says: the stored verifier is 0xbda7…52ca
  for:
  - notes
- id: verifiercode
  code: '0xbda7b85529d70e7c5895bae5cb20cf9bc5a652ca'
  is: contract
  bytes: 21358
  says: the verifier has 21,358 bytes of code
  for:
  - notes
- id: expiry
  call: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  fn: signatureExpiryThreshold()(uint256)
  is: 25200
  says: a signed timestamp is accepted for 25,200 seconds
  for:
  - notes
- id: fee
  call: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  fn: dynamicFee()(uint256)
  is: 2880000000000000
  says: the stored fee is 2.88e15, 0.288%
  for:
  - evidence-3
  - what
- id: fee-before
  storage: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  slot: 7
  is: 2900000000000000
  at: 24423083
  says: the fee slot held 2.9e15 at block 24,423,083
  for:
  - evidence-3
  - what
- id: fee-set
  storage: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  slot: 7
  is: 2880000000000000
  at: 24423084
  says: the fee slot holds 2.88e15 at block 24,423,084
  for:
  - evidence-3
  - what
- id: lasttx
  tx: '0xa94e80323e641fb0d4df8a0234d50d5e34dee7703ccef81a172c233b506cc572'
  to: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  ok: true
  says: a successful updateFee call to this contract
  for:
  - evidence-3
  - what
- id: feelog
  logs: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  topic: '0x8c4d35e54a3f2ef1134138fd8ea3daee6a3c89e10d2665996babdf70261e2c76'
  from: 24423084
  to: 24423084
  count: 1
  has: 000a3b5840f40000
  says: FeeUpdated(2.88e15) was emitted at block 24,423,084
  for:
  - evidence-3
  - what
- id: simzero
  call: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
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
  call: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  fn: updateFee(bytes,uint256[],uint256,uint256,bytes)()
  args:
  - 0x
  - - 1
  - 1794969479
  - 1
  - '0xd96ab9835965e190edcb6c4da60d2c6c797d649402242b997189ecd76153f70d073f417c15d58d5b98987e6f133f6bea959321ebaed38f8a8784194efda5357f1b'
  override:
    '0x6e09d8ef4b4139053b670cc5912811c99449c3c7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000001111111111111111111111111111111111111111'
    '0x1111111111111111111111111111111111111111':
      code: '0x600160005260206000f3'
  is: []
  says: with a test key stored and a verifier that accepts, a call signed by that key succeeds
  for:
  - what
- id: simwrongkey
  call: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  fn: updateFee(bytes,uint256[],uint256,uint256,bytes)()
  args:
  - 0x
  - - 1
  - 1794969479
  - 1
  - '0xd96ab9835965e190edcb6c4da60d2c6c797d649402242b997189ecd76153f70d073f417c15d58d5b98987e6f133f6bea959321ebaed38f8a8784194efda5357f1b'
  override:
    '0x6e09d8ef4b4139053b670cc5912811c99449c3c7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000001111111111111111111111111111111111111111'
    '0x1111111111111111111111111111111111111111':
      code: '0x600160005260206000f3'
  reverts_with: '0x6714e17a'
  says: the same valid signature by another key reverts with SignatureFailed while the real Lit key is stored
  for:
  - notes
- id: predeploy
  code: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  is: empty
  at: 23140913
  says: the address had no code at block 23,140,913
  for:
  - notes
- id: deployed
  code: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  is: contract
  bytes: 3285
  at: 23140914
  says: the contract has run here since block 23,140,914
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  is: 0
  says: the contract holds 0 ETH
  for:
  - notes
- id: vault
  call: '0x6e09d8ef4b4139053b670cc5912811c99449c3c7'
  fn: vault()(address)
  is: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  says: its vault is Balancer's V3 vault 0xba13…9ba9
  for:
  - notes
- id: pool-mgr
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  data: '0xe9ddeb2600000000000000000000000012216142f02663d7a3f3016ac4bbbaa1d0b05db8'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000006e09d8ef4b4139053b670cc5912811c99449c3c70000000000000000000000000000000000000000000000000000000000000000'
  says: the vault names this contract swap fee manager of pool 0x1221…5db8
  for:
  - evidence-3
  - what
- id: pool-fee
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: getStaticSwapFeePercentage(address)(uint256)
  args:
  - '0x12216142f02663d7a3f3016ac4bbbaa1d0b05db8'
  is: 2880000000000000
  says: pool 0x1221…5db8's swap fee is 2.88e15, this contract's fee
  for:
  - evidence-3
- id: copy-key
  call: '0x5c591971f4b3875a6d443b53a6fd7071c6e966fd'
  fn: litPublicKey()(address)
  is: '0x5a284aa2a6cc1f4a46fa1dc44232267fa569305d'
  says: the copy 0x5c59…66fd stores another Lit key
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6e09d8ef, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FeeManagerV3 0x6e09 (added in review): updateFee accepts only an ECDSA signature from the stored
    Lit key 0x1a60 (no code); any other recovery, zero included, reverts SignatureFailed (simulated). Balancer V3
    vault names it swap fee manager of pool 0x1221; an update at block 24,423,084 set 0.288%, still the fee at the
    block. The owner, a live 2-of-3 Safe, can updateLitPublicKey. whose empty, as the 0x5c59 card. INFORMATIONAL
    PQ-17, liveness. The refuter objected that ''dormant'' and ''last update'' rested on sampled reads; the author
    dropped both and backed the update with reads at N-1 and N, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks confirm the live Lit-key signature gate, zero-recovery rejection, owner key rotation and 0.288% fee; no duplicate is filed."
  claims: "1fd66bd4c9c4e4513391d05b217af87c501bfcc4d4a8b883c3d903d42a4fd79b"
related: []
---

## What happens

It sets Balancer pool 0x1221…5db8's swap fee when a proof passes its verifier and its stored Lit key signed the input with ECDSA. If that key's account takes real code, updates revert until the owner sets a new key. An update at block 24,423,084 set its fee to 0.288%, which it holds at 26,438,999.

## Evidence

- [updateFee](https://etherscan.io/address/0x6e09d8ef4b4139053b670cc5912811c99449c3c7#code) reverts with SignatureFailed unless the ECDSA signer is the stored Lit key; a recovery of zero reverts the same way.
- [updateLitPublicKey](https://etherscan.io/address/0x6e09d8ef4b4139053b670cc5912811c99449c3c7#code) lets the owner, a Safe ([0xb7aa…feb4](https://etherscan.io/address/0xb7aadd330a64088a85e500874dcdcfb7f253feb4)) needing 2 of 3 owners, replace the key.
- [An update](https://etherscan.io/tx/0xa94e80323e641fb0d4df8a0234d50d5e34dee7703ccef81a172c233b506cc572) set 0.288%; the vault names this contract swap fee manager of pool 0x1221…5db8 and applies that fee.

## Reviewer notes

### Mechanism

updateFee (lines 4180-4226) is open to any caller. It reverts with SignatureFailed when the timestamp is more than signatureExpiryThreshold (25,200 s, owner setter) old, recovers the signer of keccak256(abi.encode(inputData, timestamp)) with OpenZeppelin's tryRecover (line 4196), which returns zero without reverting when ecrecover gives zero (lines 172-175), and reverts with SignatureFailed unless the result is the stored litPublicKey (lines 4199-4201), 0x1a60…2508, an account with no code and nonce 0. It then asks the stored verifier, 0xbda7…52ca (21,358 bytes), to accept the proof (lines 4217-4219) and writes dynamicFee (line 4224). publishFee (lines 4233-4247), open to anyone, pushes the stored fee to the vault for the pools given. The owner, Safe 1.4.1 0xb7aa…feb4 (threshold 2 of 3), can replace the key, the verifier, the expiry and the scaling factors (lines 4155-4170). Simulated at the block: a zero signature reverts with 0x6714e17a, SignatureFailed; a valid signature by a test key reverts the same while the real key is stored; with the test key stored and a verifier that accepts, the call succeeds. A real update, transaction 0xa94e…c572 at block 24,423,084, emitted FeeUpdated(2.88e15); slot 7 held 2.9e15 at block 24,423,083 and 2.88e15 at 24,423,084; it holds 2.88e15 at the block, and the vault's fee for pool 0x1221…5db8 is 2.88e15 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with real code: neither isValidSignature selector is in the code, and updateFee only compares the recovered address (lines 4196-4201).
- Ruled out: a fixed gas budget for the recovery: tryRecover uses Solidity's ecrecover (line 172), which forwards the remaining gas.
- Ruled out: a direct path for the Lit key: updateFee never reads the caller, and only updateFee writes dynamicFee (line 4224); the owner can change the fee only by installing a new key or verifier.
- Ruled out: a zero key that a zero recovery would match: litPublicKey is 0x1a60…2508 at the block.
- Ruled out: a proxy: the code has no upgrade path and sets its key in the constructor; it had no code at block 23,140,913.
- Ruled out: the copy 0x5c591971f4b3875a6d443b53a6fd7071c6e966fd: same code, never used, with its own owner and key 0x5a28…305d; it has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

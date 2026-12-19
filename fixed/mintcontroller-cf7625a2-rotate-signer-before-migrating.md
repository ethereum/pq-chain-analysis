---
id: mintcontroller-cf7625a2-rotate-signer-before-migrating
format: 2
title: MintController's verifier must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the verifier's account takes real code, and the owner can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  name: MintController
  project: namespace
  code: verified
  code_url: https://etherscan.io/address/0xcf7625a2fb60b0822444e5964b4ce80c148e7fad#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the verifier's account takes real code, add a replacement key with setVerifier so minting can continue.
evidence_level: source
checks:
- id: recover
  source: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  file: contracts/l1/MintController.sol
  line: 119
  has: address extractedSigner = ECDSA.recover(signatureDigest, signature);
  says: the mint signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: verifier-check
  source: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  file: contracts/l1/MintController.sol
  line: 121
  has: require(verifiers[extractedSigner], "Invalid signature");
  says: the recovered address must be on the verifier list
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  file: contracts/l1/MintController.sol
  lines:
  - 203
  - 205
  has: function setVerifier(address verifier) external onlyOwner {
  says: setVerifier adds a verifier and only the owner may call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minter
  source: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  file: contracts/l1/MintController.sol
  line: 116
  has: require(context.verifiedMinter == msg.sender, "Not verified minter");
  says: the caller must be the address the signed order names as minter
  for:
  - what
- id: subname
  source: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  file: contracts/l1/MintController.sol
  lines:
  - 98
  - 108
  has: INameWrapper(wrapperProxy).setSubnodeRecord(
  says: mint creates the subname in the ENS NameWrapper through the wrapper proxy
  for:
  - what
- id: digest
  source: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  file: contracts/l1/MintController.sol
  lines:
  - 157
  - 178
  has: _hashTypedDataV4(
  says: the signature is over the EIP-712 hash of the mint order
  for:
  - what
- id: fuses
  source: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  file: contracts/l1/MintController.sol
  lines:
  - 180
  - 190
  has: INameWrapper(nameWrapper).allFusesBurned(name, CANNOT_UNWRAP)
  says: mint first checks the parent's cannot-unwrap fuse on the NameWrapper
  for:
  - notes
- id: payout
  source: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  file: contracts/l1/MintController.sol
  lines:
  - 124
  - 155
  has: payable(paymentReceiver).call{
  says: a mint pays the price to the payment receiver and the fee to the treasury
  for:
  - notes
- id: owner
  call: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  fn: owner()(address)
  is: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  says: the owner that can call setVerifier
  for:
  - action
  - evidence-2
  - justification
- id: owner-safe
  call: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two of its signers
  for:
  - action
  - evidence-2
  - justification
- id: owner-signers
  call: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  fn: getOwners()(address[])
  is:
  - '0xfc03d326be058ac242f86c482d23f4dfd67b029e'
  - '0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8'
  - '0x035ebd096afa6b98372494c7f08f3402324117d3'
  says: the owner Safe has three signers
  for:
  - evidence-2
- id: verifier-set
  storage: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  slot: '0x93e21828fb6d4fea2e38ba8ca4763180ade1b67d6650256446f2c752bd9b0a75'
  is: 1
  says: the verifier key 0xf468…8dbe is on the list at the block
  for:
  - evidence-3
  - what
- id: verifier-eoa
  code: '0xf4684693f4c78616c6a1391524280fc47c898dbe'
  is: empty
  says: the verifier is an account with no code today
  for:
  - action
  - justification
- id: mint-live
  call: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  data: '0x41b874dc00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000003026f12a5b45c626affc3f722a5d41645dc311cc000000000000000000000000000000000000000000000000000000000000014050e93a012b4e9491a01d266d0ca005ad7ddc4fa930f5826b63d4f2fc23dfaf21000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003026f12a5b45c626affc3f722a5d41645dc311cc000000000000000000000000000000000000000000000000001fffffffffffff000000000000000000000000000000000000000000000000000000006afe61070000000000000000000000003026f12a5b45c626affc3f722a5d41645dc311cc00000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000000013612d63663736323561322d6c6976656e657373000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b34775c932a207a1bf1d238c6edcdfc4e67962b7ed2b6971c03a3f66614d142d343c96e56c9e1f7a26989b0533e39127b2d3709150faca657f19c8003a3504631b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056578747261000000000000000000000000000000000000000000000000000000'
  from: '0x3026F12a5b45C626AFFc3f722a5D41645DC311Cc'
  override:
    '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad':
      stateDiff:
        '0x0c164e26a1f74150577cda3641367155aad68f252f8428b5158f829fe1994bb2': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a mint with a test key stubbed into the verifier list succeeds at the block
  for:
  - evidence-3
  - what
- id: mint-gated
  call: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  data: '0x41b874dc00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000003026f12a5b45c626affc3f722a5d41645dc311cc000000000000000000000000000000000000000000000000000000000000014050e93a012b4e9491a01d266d0ca005ad7ddc4fa930f5826b63d4f2fc23dfaf21000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003026f12a5b45c626affc3f722a5d41645dc311cc000000000000000000000000000000000000000000000000001fffffffffffff000000000000000000000000000000000000000000000000000000006afe61070000000000000000000000003026f12a5b45c626affc3f722a5d41645dc311cc00000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000000013612d63663736323561322d6c6976656e657373000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b34775c932a207a1bf1d238c6edcdfc4e67962b7ed2b6971c03a3f66614d142d343c96e56c9e1f7a26989b0533e39127b2d3709150faca657f19c8003a3504631b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056578747261000000000000000000000000000000000000000000000000000000'
  from: '0x3026F12a5b45C626AFFc3f722a5D41645DC311Cc'
  reverts_with: Invalid signature
  says: the same mint without the stub reverts on the signature check
  for:
  - notes
- id: parent-fuses
  call: '0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401'
  fn: allFusesBurned(bytes32,uint32)(bool)
  args:
  - '0x50e93a012b4e9491a01d266d0ca005ad7ddc4fa930f5826b63d4f2fc23dfaf21'
  - 1
  is: true
  says: the parent name's cannot-unwrap fuse is burned
  for:
  - evidence-3
  - what
- id: parent-data
  call: '0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401'
  fn: getData(uint256)(address,uint32,uint64)
  args:
  - '0x50e93a012b4e9491a01d266d0ca005ad7ddc4fa930f5826b63d4f2fc23dfaf21'
  is:
  - '0xaf52761e365ed8141008b9977892e47ebb7e5728'
  - 196609
  - 1831401671
  says: the parent is wrapped to an owner and expires long after the block
  for:
  - notes
- id: parent-approval
  call: '0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xaf52761e365ed8141008b9977892e47ebb7e5728'
  - '0x25adb7e69390fbfeee26f3c8053955d4d4428afd'
  is: true
  says: the parent's owner still approves the wrapper proxy
  for:
  - evidence-3
  - what
- id: last-tx
  tx: '0xbefaf67bc696f8a104e1765d7a9b0bd9f5e8a5b83555da0e8fd737dce0c91cbc'
  to: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  ok: true
  says: the latest transaction to this contract, at block 26,323,003, succeeded
  for:
  - notes
- id: no-1271
  bytecode: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: ecdsa-zero
  source: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 143
  - 144
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns no address is an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts instead of returning a zero address
  for:
  - what
- id: project-ref
  ref: https://github.com/thenamespace/contracts/blob/407ea913aa4b2465c2262af98955b1a824857e15/scripts/deploy_l1_mint_controller.ts
  says: Namespace's deploy script names this owner, verifier and wrapper proxy
  for:
  - project
- id: owner-version
  call: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner Safe runs Safe 1.3.0
  for:
  - notes
- id: wrapper-slot
  storage: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  slot: 7
  is: '0x25adb7e69390fbfeee26f3c8053955d4d4428afd'
  says: the wrapperProxy slot holds the proxy mint calls
  for:
  - notes
- id: namewrapper-slot
  storage: '0xcf7625a2fb60b0822444e5964b4ce80c148e7fad'
  slot: 8
  is: '0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401'
  says: the nameWrapper slot holds the ENS NameWrapper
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
- who: r-cf7625a2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MintController 0xcf7625a2 (verified, not upgradeable): mint verifies an EIP-712 order with ECDSA.recover
    and requires verifiers[signer]; the 2-of-3 Safe owner 0xb7b18611 adds keys with setVerifier. The verifier 0xf4684693
    is on the list and has no code; the signed path is live at the block: parent museagents.eth has CANNOT_UNWRAP
    burned and its owner still approves the wrapper proxy, a mint with a test key stubbed into the list succeeds,
    the same call without the stub reverts Invalid signature, and the latest real mint (block 26,323,003) recovers
    to the verifier. PQ-17 INFORMATIONAL confirmed: add a replacement key before the verifier''s account takes real
    code. The earlier lead that the parent names expired is wrong at this block; the eight parents in the latest
    fifty mints all expire after it. The verifier list cannot be enumerated (no event), so the card does not claim
    all minting halts. Project namespace backed by the team''s deploy script at 407ea913. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source recovers with ECDSA and requires a listed verifier; setVerifier is owner-only on a live 2-of-3 Safe; the listed key and parent approval make the path live."
  claims: "9374347fbaca0e349add79c949d0226ca5fb1f72637ffccbac9d4a9febf54f56"
related: []
---

## What happens

Mint orders are EIP-712 signed by a verifier; the code recovers the signer and accepts only a listed key. If the key takes real code its signatures stop counting until the owner adds another; a 7702 delegation works. The path is live: the key is listed and the parent approves the wrapper proxy.

## Evidence

- The [verified source](https://etherscan.io/address/0xcf7625a2fb60b0822444e5964b4ce80c148e7fad#code) recovers the signer with ECDSA and accepts it only if the owner's list holds it; no ERC-1271 path.
- The owner is a [2-of-3 Safe](https://etherscan.io/address/0xb7b18611b8c51b4b3f400baf09db49e61e0af044); setVerifier, which adds a key, is owner-only.
- The verifier [0xf468…8dbe](https://etherscan.io/address/0xf4684693f4c78616c6a1391524280fc47c898dbe) is still on the list at the block, and a mint with a test key in its place goes through.

## Reviewer notes

### Mechanism

mint (MintController.sol lines 45-71) calls verifySignature (110-122): it requires context.verifiedMinter == msg.sender (116), rebuilds the EIP-712 digest over the MintContext (157-178), recovers the signer with ECDSA.recover (119) and requires verifiers[signer] (121). The verifiers mapping is written only by setVerifier (203-205) and removeVerifier (207-209), both onlyOwner; owner() is 0xb7b18611b8c51b4b3f400baf09db49e61e0af044, a Safe 1.3.0 with three signers and threshold two. After the check mint calls INameWrapper(wrapperProxy).setSubnodeRecord (77-85 with resolver data, 98-108 without) and first checks allFusesBurned(parentNode, CANNOT_UNWRAP) on the real NameWrapper (185). Under EIP-8151 ecrecover returns nothing for an account with real code; ECDSA.recover turns that into a revert (ECDSA.sol 143-144 and 167), so a mint carrying that account's signature reverts, and the service must sign with another key on the list or the owner must add one. A mint keeps nothing: transferFunds (124-155) pays the price to the payment receiver, the fee to the treasury and the remainder back to the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code test for a signer with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and verifySignature has no branch on the signer's code.
- Ruled out: a direct-call bypass for the verifier: mint requires a signature that recovers to a verifier, so the verifier's own account cannot mint without one either.
- Ruled out: the path being closed: at block 26,438,999 the verifier is still on the list (storage 0x93e2…a75 = 1), the parent name 0x50e9… is wrapped with fuses 0x30001 (CANNOT_UNWRAP burned), expires 1,831,401,671 against a block time of 1,794,969,479, and its owner 0xaf52… still approves the wrapper proxy 0x25ad…; a mint with a test key stubbed into the verifier list succeeds at the block, and the same call without the stub reverts Invalid signature. The latest transaction to this contract, at block 26,323,003, succeeded.
- Ruled out: the lead that the parent names expired: the eight parent nodes in the contract's latest fifty mint transactions are all wrapped with an expiry after the block (earliest 1,801,391,927), and seven of their owners still approve the wrapper proxy (parent 0x3a0e… no longer does). The list comes from the explorer's transaction list; each parent's state is read on chain.
- Ruled out: the other copy 0x313442ba…: not this address; here storage slot 8 holds the ENS NameWrapper 0xd4416b13…, allFusesBurned answers on it and the mint simulation goes through, so the swapped-argument fault of that copy is not present here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

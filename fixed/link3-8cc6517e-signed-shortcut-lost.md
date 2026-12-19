---
id: link3-8cc6517e-signed-shortcut-lost
format: 2
title: Link3 users whose accounts take real code lose its signed shortcuts
status: candidate
severity: INFORMATIONAL
justification: Moving an account to real code loses only the signed shortcut; direct calls still do the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  name: Link3
  code: bytecode
  code_url: https://etherscan.io/address/0x8cc6517e45db7a0803fef220d9b577326a12033f#code
  proxy_of: '0x31da978036e54ce98463e8e8ec97479fac20b104'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell Link3 users whose accounts will take real code to subscribe and edit profiles by direct calls; signatures
  stop working.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000031da978036e54ce98463e8e8ec97479fac20b104'
  says: the proxy runs the implementation 0x31da…b104
  for:
  - notes
- id: name
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  fn: name()(string)
  is: Link3
  says: the token's name is Link3
  for:
  - name
  - what
- id: supply
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  fn: totalSupply()(uint256)
  is: '23216'
  says: 23,216 Link3 profiles exist at the block
  for:
  - whose
- id: owner1
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0xb54b03cfca57624d360c2182d4e053b3fde14392'
  says: profile 1 belongs to 0xb54b…4392
  for:
  - whose
- id: owner1-eoa
  code: '0xb54b03cfca57624d360c2182d4e053b3fde14392'
  is: empty
  says: the owner of profile 1 is an account with no code
  for:
  - whose
- id: sub-typehash
  bytecode: '0x31da978036e54ce98463e8e8ec97479fac20b104'
  has: 51d9200d31ba31f13fce5204a661ccc3547aff67a045575b07ac73c55494c62c
  says: the code holds the EIP-712 type hash of subscribeWithSig(profileIds, preDatas, postDatas, nonce, deadline)
  for:
  - evidence-1
  - what
- id: meta-typehash
  bytecode: '0x31da978036e54ce98463e8e8ec97479fac20b104'
  has: 23359961f741a908f9a68b097206ad2f1eb5776fbe35c38d13550918bbb704de
  says: the code holds the EIP-712 type hash of setMetadataWithSig
  for:
  - what
- id: permit-typehash
  bytecode: '0x31da978036e54ce98463e8e8ec97479fac20b104'
  has: c38e80151e418ea1c74df5b4bdd7b03e4feb2ce9d4f9c0e86a6940bf0a3bfef2
  says: the code holds the EIP-712 type hash of permit(spender, tokenId, nonce, deadline)
  for:
  - what
- id: sub-ok
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  data: '0x026103e90000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000bdc7856ebba069f46f4fae81aed3e6525ee96b78000000000000000000000000000000000000000000000000000000000000001b299cac2a3d1bab209d72caffb99d22091809b56b98486b0aa641aacc43b88acd46423b08152f8c902f5bc4ca3be2732e58aebd187773cc12f62b5f4dd460188b000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: subscribeWithSig to profile 1, sent by a third party, succeeds with an ECDSA signature of the sender it
    names, 0xbdc7…6b78
  for:
  - evidence-1
  - justification
  - what
- id: sub-bad-sender
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  data: '0x026103e90000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000001b299cac2a3d1bab209d72caffb99d22091809b56b98486b0aa641aacc43b88acd46423b08152f8c902f5bc4ca3be2732e58aebd187773cc12f62b5f4dd460188b000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: INVALID_SIGNATURE
  says: 'the same signature naming another sender is refused: the recovered address must equal the sender named
    in the call'
  for:
  - evidence-1
  - what
- id: sub-direct
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  data: '0x4940e2d1000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbdc7856ebba069f46f4fae81aed3e6525ee96b78'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: the same account subscribes to profile 1 by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: meta-stranger
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  data: '0xd0e56c38000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000001b97f62bf5de2d29f52c75f940995cf52126f370a552d9b7168b2e13d9389ba0a92d7dbcada21420f89397c601009879e39f4a5adfd964f2751b3bd17e7dbbeee9000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: INVALID_SIGNATURE
  says: setMetadataWithSig for profile 1 refuses a valid EIP-712 signature from a key that does not own the profile
  for:
  - what
- id: permit-bad
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  data: '0x7ef67f99000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000174876e7ff'
  reverts_with: INVALID_SIGNATURE
  says: permit checks a signature and refuses a wrong one
  for:
  - what
- id: meta-direct
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  data: '0x593aa2830000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0xb54b03cfca57624d360c2182d4e053b3fde14392'
  is: 0x
  says: the owner of profile 1 sets its metadata by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: avatar-direct
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  data: '0x87beeb2b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0xb54b03cfca57624d360c2182d4e053b3fde14392'
  is: 0x
  says: the owner sets the avatar by a direct call
  for:
  - action
- id: primary-direct
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  data: '0x7c08d9fd0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb54b03cfca57624d360c2182d4e053b3fde14392'
  is: 0x
  says: the owner sets its primary profile by a direct call
  for:
  - action
- id: operator-direct
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  data: '0xafa83e680000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb54b03cfca57624d360c2182d4e053b3fde14392'
  is: 0x
  says: the owner approves an operator by a direct call
  for:
  - action
- id: approve-direct
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb54b03cfca57624d360c2182d4e053b3fde14392'
  is: 0x
  says: the owner approves a spender for its profile by a direct call, beside permit
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x31da978036e54ce98463e8e8ec97479fac20b104'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  selector: '0x31da978036e54ce98463e8e8ec97479fac20b104'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-2
  - what
- id: paused
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - evidence-3
  - what
- id: transfer-paused
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  data: '0x23b872dd000000000000000000000000b54b03cfca57624d360c2182d4e053b3fde14392000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb54b03cfca57624d360c2182d4e053b3fde14392'
  reverts_with: 'Pausable: paused'
  says: a profile transfer by its own owner reverts because the contract is paused
  for:
  - evidence-3
  - what
- id: ns-owner
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  fn: getNamespaceOwner()(address)
  is: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
  says: the namespace owner is 0x39e0…c3ce
  for:
  - evidence-3
- id: ns-eoa
  code: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
  is: empty
  says: the namespace owner is an account with no code
  for:
  - evidence-3
- id: unpause
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  data: '0x02329a290000000000000000000000000000000000000000000000000000000000000000'
  from: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
  is: 0x
  says: the namespace owner can lift the pause
  for:
  - evidence-3
- id: unpause-other
  call: '0x8cc6517e45db7a0803fef220d9b577326a12033f'
  data: '0x02329a290000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: ONLY_NAMESPACE_OWNER
  says: anyone else is refused
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8cc6517e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19 (signed-shortcut-lost), INFORMATIONAL, candidate (bytecode only): the Link3 profile
    proxy checks every signed function (subscribe, profile edits, permit, collect, register-essence, set-subscribe-data)
    against the named sender or the profile owner with ECDSA only; each has a direct call that does the same thing,
    and there is no stored signer to rotate. Refuter agreed (it noted the card names only some of the signed functions;
    all have direct calls).'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: each signed function compares the ECDSA signer with the named sender or profile owner, with no ERC-1271 path, and each has a direct call. PQ-19 at INFORMATIONAL, candidate on bytecode evidence."
  claims: "9ea838f2660bda401baf97eb644a6d5ec8995a7d1fd719dca1e64ee727881bbd"
related: []
---

## What happens

Link3 lets a user subscribe by an ECDSA signature naming it, or by a direct call; profile edits and approvals take a signature too. An account that takes real code loses only the signed way; an EIP-7702 delegation keeps it. The contract is paused, which stops transfers but not these calls.

## Evidence

- [subscribeWithSig](https://etherscan.io/address/0x8cc6517e45db7a0803fef220d9b577326a12033f) accepts an ECDSA signature of the sender named in the call and refuses it for any other sender.
- [The code](https://etherscan.io/address/0x31da978036e54ce98463e8e8ec97479fac20b104#code) lets callers subscribe and owners edit profiles directly, and never asks a signer through ERC-1271.
- [paused()](https://etherscan.io/address/0x8cc6517e45db7a0803fef220d9b577326a12033f#readProxyContract) is true; transfers revert, and the namespace owner, a key with no code, can unpause.

## Reviewer notes

### Mechanism

The ERC-1967 proxy runs unverified implementation 0x31da…b104, a CyberConnect-style profile NFT named Link3 (23,216 profiles). Its *WithSig functions build an EIP-712 digest (type hashes for subscribeWithSig, setMetadataWithSig, setAvatarWithSig, setPrimaryProfileWithSig, setSubscribeDataWithSig, collectWithSig and permit are in the code), recover the signer with ecrecover (every STATICCALL forwards all gas) and revert INVALID_SIGNATURE unless it matches. For subscribeWithSig the match is the sender argument: a throwaway key's signature succeeds in an eth_call at the block and the same signature naming another sender is refused. For profile edits a valid signature from a non-owner key is refused. Each signed function has a direct twin (subscribe, setMetadata, setAvatar, setPrimaryProfile, setOperatorApproval, approve) that succeeds from the caller or the profile's owner at the block. The contract is paused (transfers revert), but subscribe and the profile edits run while paused; the namespace owner, an EOA, can unpause. Under EIP-8151 an account with real code no longer recovers, so only the signed shortcut is lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored signer key to rotate (the row's earlier claim): the signature checks read here compare the recovered address with the sender named in the call or refuse keys that do not own the profile; no signer setter is among the selectors.
- Ruled out: a fixed gas amount for the recovery: every STATICCALL in the implementation forwards GAS, and 0x0bb8 (3,000) is not pushed.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector is in the code.
- Ruled out: createProfile: a plain eth_call at the block reverts with no reason; any signer a profile middleware might check lives in another contract and was not read here.
- Ruled out: other copies: the dossier names none; upgradeTo answers ONLY_ENGINE for callers other than the engine 0xe880…58f2, whose control was not read.

### Questions

- Do setMetadataWithSig, setAvatarWithSig, setPrimaryProfileWithSig, setOperatorApprovalWithSig and permit accept the profile owner's own signature? A stranger's valid signature is refused, but the code is unverified and no accepted transaction was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

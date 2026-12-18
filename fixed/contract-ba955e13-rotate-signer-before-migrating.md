---
id: contract-ba955e13-rotate-signer-before-migrating
format: 2
title: 'Zeeverse collection: replace the signer before its account takes real code'
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  code: bytecode
  code_url: https://etherscan.io/address/0xba955e13208d877f2cf8f2f21dd200bf795063a1#code
  proxy_of: '0x28611e8d35f88acee12f1d173dd1224f88485453'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbc0f98422d979f701f8074c8492632ea9f1c39ba'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  fn: getSignerAddress()(address)
  is: '0x05AC197635B886bdaB846777c3d4537500701D4E'
  says: the signer the contract stores at the block
  for:
  - what
- id: signer-slot
  storage: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  slot: '0x194'
  is: '0x00000000000000000000000005ac197635b886bdab846777c3d4537500701d4e'
  says: the signer sits in storage slot 0x194
  for:
  - notes
- id: getter-slot
  call: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  fn: getSignerAddress()(address)
  is: '0x000000000000000000000000000000000000dEaD'
  override:
    '0xba955e13208d877f2cf8f2f21dd200bf795063a1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000194': '0x000000000000000000000000000000000000000000000000000000000000dead'
  says: getSignerAddress reads slot 0x194
  for:
  - notes
- id: signer-code
  code: '0x05ac197635b886bdab846777c3d4537500701d4e'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-3
  - what
- id: owner
  call: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  fn: owner()(address)
  is: '0xbc0F98422d979F701F8074C8492632ea9F1C39bA'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: setter
  selector: '0x28611e8d35f88acee12f1d173dd1224f88485453'
  fn: setSignerAddress(address)
  says: setSignerAddress is in the code that runs
  for:
  - action
  - evidence-2
  - what
- id: setter-owner
  call: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  fn: setSignerAddress(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xbc0F98422d979F701F8074C8492632ea9F1C39bA'
  is: 0x
  says: the owner can call setSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-stranger
  call: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  fn: setSignerAddress(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: an account other than the owner cannot change the signer
  for:
  - evidence-2
  - justification
  - what
- id: owner-mint
  call: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  fn: mintPredefined(address,uint256)()
  args:
  - '0x1acfA4a69B89dC227feA07Be73279Bf3Ec1DC6A7'
  - 12345
  from: '0xbc0F98422d979F701F8074C8492632ea9F1C39bA'
  is: 0x
  says: the owner can mint a token without the signer
  for:
  - what
- id: owner-mint-stranger
  call: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  fn: mintPredefined(address,uint256)()
  args:
  - '0x1acfA4a69B89dC227feA07Be73279Bf3Ec1DC6A7'
  - 12345
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can mint directly
  for:
  - what
- id: mint-call
  call: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  at: 26290630
  data: '0xee1cf35a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000250000000000000000000000000000000000000000000000000000000006ae1d1c4000000000000000000000000000000000000000000000000000000000000004187c634d05dbd990f8e319af9be78587bbe580ceaf97c49a14bd1e749ea1223f555486edfa2713637c1576fc12972e560f664a879defcd15d508e9331a57d51381c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1acfA4a69B89dC227feA07Be73279Bf3Ec1DC6A7'
  is: 0x
  says: the real signed mint call passes at the block before its transaction
  for:
  - evidence-1
  - what
- id: mint-other-signer
  call: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  at: 26290630
  data: '0xee1cf35a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000250000000000000000000000000000000000000000000000000000000006ae1d1c4000000000000000000000000000000000000000000000000000000000000004187c634d05dbd990f8e319af9be78587bbe580ceaf97c49a14bd1e749ea1223f555486edfa2713637c1576fc12972e560f664a879defcd15d508e9331a57d51381c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1acfA4a69B89dC227feA07Be73279Bf3Ec1DC6A7'
  reverts_with: Invalid signature
  override:
    '0xba955e13208d877f2cf8f2f21dd200bf795063a1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000194': '0x000000000000000000000000000000000000000000000000000000000000dead'
  says: the same call fails once another signer is stored
  for:
  - evidence-1
  - justification
  - what
- id: mint-needs-deposit
  call: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  data: '0xee1cf35a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000250000000000000000000000000000000000000000000000000000000006ae1d1c4000000000000000000000000000000000000000000000000000000000000004187c634d05dbd990f8e319af9be78587bbe580ceaf97c49a14bd1e749ea1223f555486edfa2713637c1576fc12972e560f664a879defcd15d508e9331a57d51381c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1acfA4a69B89dC227feA07Be73279Bf3Ec1DC6A7'
  reverts_with: Token is not deposited
  says: the signed mint needs a deposit record for the token
  for:
  - what
- id: minted-owner
  call: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  fn: ownerOf(uint256)(address)
  args:
  - 592
  is: '0x1acfA4a69B89dC227feA07Be73279Bf3Ec1DC6A7'
  says: the token the signed mint returned belongs to the depositor
  for:
  - what
- id: mint-tx
  tx: '0x75befb81db86c8083d18bf905fcf1fdc1d8dc0204040bb553ddf9e0240246b50'
  to: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  ok: true
  says: a real transaction used the signed mint
  for:
  - evidence-1
  - what
- id: deposit-tx
  tx: '0x83061f4aefdebfec6684a37edd82ffa844ed8bac79a59b3d37aa22637dab29ca'
  to: '0xba955e13208d877f2cf8f2f21dd200bf795063a1'
  ok: true
  says: the depositor's deposit transaction went through
  for:
  - what
- id: signed-mint
  bytecode: '0x28611e8d35f88acee12f1d173dd1224f88485453'
  has: ee1cf35a
  says: the signed mint's selector is in the code that runs
  for:
  - notes
- id: no-1271
  bytecode: '0x28611e8d35f88acee12f1d173dd1224f88485453'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x28611e8d35f88acee12f1d173dd1224f88485453'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: invalid-sig
  bytecode: '0x28611e8d35f88acee12f1d173dd1224f88485453'
  has: 496e76616c6964207369676e6174757265
  says: the code carries the Invalid signature revert reason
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
- who: r-ba955e13, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy 0xba955e13 runs the unverified UUPS implementation 0x28611e8d: a holder who deposits
    a token gets it back by a mint that recovers an EIP-712 signature with ECDSA and requires the stored signer
    0x05AC1976 (no code, nonce 0) in slot 0x194, which setSignerAddress (owner-only) replaces. Re-rated LOW to INFORMATIONAL
    (migration notice, PQ-17), a candidate because the implementation is unverified and every claim rests on bytecode
    and calls. The decisive read is the real mint 0x75befb81, which succeeds at block 26,290,630 and reverts Invalid
    signature with the signer slot overridden. The owner at the block is an EOA (it transferred ownership after
    the block, at 26,449,597, which the card does not claim). The owner''s own mintPredefined is a separate admin
    path and does not replace the holder''s signed return. Refuter agreed; no corrections. Checked with verify_card.py
    (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The implementation's signed mint recovers the signer and compares it with slot 0x194, an account with no code, and owner-only setSignerAddress replaces that key; a real mint succeeds and reverts with the slot overridden."
  claims: "7f51e7a044241fddd232cb453c1440f8c6ead935054f490df2a6f37ba93a1c72"
related: []
---

## What happens

A holder who deposits a token gets it back by a mint signed with the signer key the contract stores. The owner can replace that key, and can mint directly too. If the signer's account takes real code its signatures stop counting; an EIP-7702 delegation keeps working. Replace the key first.

## Evidence

- [The signed mint](https://etherscan.io/tx/0x75befb81db86c8083d18bf905fcf1fdc1d8dc0204040bb553ddf9e0240246b50) is refused with another signer stored: the same call reverts with "Invalid signature".
- [setSignerAddress](https://etherscan.io/address/0x28611e8d35f88acee12f1d173dd1224f88485453#code) changes the signer; only the owner can call it.
- [The signer 0x05AC…](https://etherscan.io/address/0x05AC197635B886bdaB846777c3d4537500701D4E) is an account without code.

## Reviewer notes

### Mechanism

The proxy runs the unverified implementation at 0x28611e8d. The signer is storage slot 0x194: getSignerAddress() returns it, setSignerAddress(address) (0x046dc166) writes it and reverts "Ownable: caller is not the owner" unless the caller is the owner in slot 0xcb. The signed mint (0xee1cf35a) takes a 65-byte signature, a token id and a deadline, needs the deposit record at mapping 0x199[tokenId] set by deposit(uint256), builds an EIP-712 digest over the caller, the token id and the request, recovers it with ecrecover and requires the result to equal slot 0x194, else it reverts "Invalid signature". A real mint at block 26,290,631 succeeds with the same calldata at its parent block and reverts "Invalid signature" when slot 0x194 is overridden to another address. Owner-only mintPredefined(address,uint256) mints without the signer. The same slot also gates a CRV payout (0x6ff7c409) and setAvailableAmount (0x942c3af8), read from the code; no ERC-1271 selector is present.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither isValidSignature selector is in the code (0x1626ba7e, 0x20c13b0b absent), and the recovery result is compared with the stored address only.
- Ruled out: the signed mint being dead: a real transaction used it (0x75befb81), the code has no pause, and the same call succeeds at the block before that transaction; it needs a deposit, and deposits are still made.
- Ruled out: the owner's direct mint as an alternative for depositors: mintPredefined(address,uint256) mints without the signer, so nothing is locked for good; what stops is the signed path until the owner replaces the key or mints directly.
- Ruled out: the CRV payout (0x6ff7c409) as executed evidence: it is read from the code, no transaction used it and no signature for it could be built here, so the card does not rest on it.
- Ruled out: other copies of this code: the tool counts this address alone.
- Ruled out: a fixed gas amount on the way to ecrecover: the recovery is reached with all gas, not a literal stipend.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

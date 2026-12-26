---
id: contract-ff3fcda6-rotate-signer-before-migrating
format: 2
title: LayerZero verifier's one signer must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer takes real code; the EXPAT token and collection keep two other verifiers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  code: bytecode
  code_url: https://etherscan.io/address/0xff3fcda6eba25710389fad96c46dfd5119943672#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer and remove this one through a signed instruction before moving the signer's account to
  real code.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the verifier never asks a signer with code through ERC-1271
  for:
  - notes
- id: signers
  call: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  fn: getSigners()(address[])
  is:
  - '0xf6a3fafa66af2e2417f986e8d95c8a9f9d9ce48d'
  says: the verifier's signer list holds one address
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  call: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  fn: quorum()(uint64)
  is: 1
  says: one signature from the list is enough
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0xf6a3fafa66af2e2417f986e8d95c8a9f9d9ce48d'
  is: empty
  says: the signer is an account without code at the block
  for:
  - what
- id: ecdsa
  call: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  fn: verifySignatures(bytes32,bytes)(bool,uint8)
  args:
  - '0x7710726b96cc558ebe7e558da120a895fe884a7f1122729ddec1e519a8596abc'
  - '0xd13fbc9f484ac867eba49b84e01c093de59da6ff9d5438390d7785172cbaba930efa92129c96e78c236b9279e18f0d26c381f6eb2314d5068ab4c3729a376f1f1c'
  override:
    '0xff3fcda6eba25710389fad96c46dfd5119943672':
      stateDiff:
        '0x1ee3ed21b56d8893fddb3057560a04650de42a5fb5724a3c117a4d8541f006cb': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is:
  - true
  - 0
  says: with a test key put on the signer list, its ECDSA signature of a hash is accepted
  for:
  - action
  - what
- id: ecdsa-refused
  call: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  fn: verifySignatures(bytes32,bytes)(bool,uint8)
  args:
  - '0x7710726b96cc558ebe7e558da120a895fe884a7f1122729ddec1e519a8596abc'
  - '0xd13fbc9f484ac867eba49b84e01c093de59da6ff9d5438390d7785172cbaba930efa92129c96e78c236b9279e18f0d26c381f6eb2314d5068ab4c3729a376f1f1c'
  is:
  - false
  - 3
  says: 'the same signature is refused when the test key is not on the list: the recovered address is matched against
    the stored signers'
  for:
  - what
- id: execute-gate
  call: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  data: '0xb143044b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: is missing role 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775
  says: signed instructions are submitted through execute only by an administrator
  for:
  - action
  - what
- id: execute-admin
  call: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  data: '0xb143044b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xff3fcda6eba25710389fad96c46dfd5119943672':
      stateDiff:
        '0xd92b1c0c5f449b53c1ca0025d4cc9176041942fa0477c6cb64d51881842a221f': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: an account given the administrator role passes that gate
  for:
  - notes
- id: setsigner-self
  call: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  data: '0x31cb6105000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xff3fcda6eba25710389fad96c46dfd5119943672':
      stateDiff:
        '0xd92b1c0c5f449b53c1ca0025d4cc9176041942fa0477c6cb64d51881842a221f': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xfaba723a'
  says: 'even an administrator cannot change the signers directly: only the verifier calling itself can'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setquorum-self
  call: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  data: '0x8585c9450000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xff3fcda6eba25710389fad96c46dfd5119943672':
      stateDiff:
        '0xd92b1c0c5f449b53c1ca0025d4cc9176041942fa0477c6cb64d51881842a221f': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xfaba723a'
  says: the quorum too changes only in a call of the verifier to itself
  for:
  - evidence-1
- id: grant-admin
  call: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  data: '0x2f2ff15da49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xff3fcda6eba25710389fad96c46dfd5119943672':
      stateDiff:
        '0xd92b1c0c5f449b53c1ca0025d4cc9176041942fa0477c6cb64d51881842a221f': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: an administrator can name another administrator by a direct call
  for:
  - notes
- id: grant-refused
  call: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  data: '0x2f2ff15da49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: is missing role 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775
  says: an account without the role cannot
  for:
  - notes
- id: signed-admin
  call: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  data: '0xf3b4ebd000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000065000000000000000000000000ff3fcda6eba25710389fad96c46dfd511994367200000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004137bee07c3b13306e5bc8853d7d5b33eeee5761ffe27437b991b06ff605887dd8631ac57dbbf146093c3e70327232ca9dc5570b68c71b04f34bf9f32b8e2b6d921c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xff3fcda6eba25710389fad96c46dfd5119943672':
      stateDiff:
        '0x303866c57e9aadae03db9815978b6b026d4b836aeff73fdcd88da210c5b735fc': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with a test key on the signer list, a signature of that key names a new administrator
  for:
  - notes
- id: signed-admin-refused
  call: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  data: '0xf3b4ebd000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000065000000000000000000000000ff3fcda6eba25710389fad96c46dfd511994367200000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004137bee07c3b13306e5bc8853d7d5b33eeee5761ffe27437b991b06ff605887dd8631ac57dbbf146093c3e70327232ca9dc5570b68c71b04f34bf9f32b8e2b6d921c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x15ecadee'
  says: without a signature of a listed signer the same call is refused
  for:
  - notes
- id: cfg-expat-30102
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000049d443a94023ae742813f8738d9aab94bf3097be0000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000ff3fcda6eba25710389fad96c46dfd5119943672'
  says: 'the EXPAT token, endpoint 30102: no required verifier, 2 of 3 optional ones, this one among them'
  for:
  - evidence-2
- id: cfg-coll-30102
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000003b58aa6fad2a0917bed498e3be403e5ee2dfc1160000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000ff3fcda6eba25710389fad96c46dfd5119943672'
  says: 'the EXPAT collection, endpoint 30102: no required verifier, 2 of 3 optional ones, this one among them'
  for:
  - evidence-2
- id: cfg-expat-30184
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000049d443a94023ae742813f8738d9aab94bf3097be00000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000ff3fcda6eba25710389fad96c46dfd5119943672'
  says: 'the EXPAT token, endpoint 30184: no required verifier, 2 of 3 optional ones, this one among them'
  for:
  - evidence-2
  - justification
  - what
- id: lib-expat
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x49d443a94023ae742813f8738d9aab94bf3097be'
  - 30184
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: messages from that endpoint go through the library that holds this configuration
  for:
  - evidence-2
- id: cfg-coll-30184
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000003b58aa6fad2a0917bed498e3be403e5ee2dfc11600000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000ff3fcda6eba25710389fad96c46dfd5119943672'
  says: 'the EXPAT collection, endpoint 30184: no required verifier, 2 of 3 optional ones, this one among them'
  for:
  - evidence-2
  - justification
  - what
- id: lib-coll
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  - 30184
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: messages from that endpoint go through the library that holds this configuration
  for:
  - notes
- id: cfg-expat-30416
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000049d443a94023ae742813f8738d9aab94bf3097be00000000000000000000000000000000000000000000000000000000000076d0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000ff3fcda6eba25710389fad96c46dfd5119943672'
  says: 'the EXPAT token, endpoint 30416: no required verifier, 2 of 3 optional ones, this one among them'
  for:
  - evidence-2
- id: cfg-coll-30416
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000003b58aa6fad2a0917bed498e3be403e5ee2dfc11600000000000000000000000000000000000000000000000000000000000076d0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000ff3fcda6eba25710389fad96c46dfd5119943672'
  says: 'the EXPAT collection, endpoint 30416: no required verifier, 2 of 3 optional ones, this one among them'
  for:
  - evidence-2
- id: admin-role
  call: '0xff3fcda6eba25710389fad96c46dfd5119943672'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xdc64c283ab54941fac4844cd62f4d3db51ee50e3'
  is: true
  says: an administrator holds the role that reaches execute at the block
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
- who: r-ff3fcda6, the row's refuter
  date: 2026-12-25
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''the apps that list it keep two other verifiers'' is backed only for the EXPAT
    token and collection; it should say ''the EXPAT token and collection keep two other verifiers'' (the card was
    edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: a LayerZero verifier whose execute needs the ADMIN_ROLE and one signature of its stored signer
    (0xf6a3fafa, quorum 1); setSigner is self-only, so the signer is replaced only through its own signed instruction,
    and quorumChangeAdmin lets any account name a new administrator. INFORMATIONAL PQ-17, impact liveness, no unfixed:
    the signer''s own wallet can make itself administrator and vouch in its own execute transaction, so the amended
    text covers it (the refuter agreed and found the quorumChangeAdmin path); the EXPAT token and collection keep
    two of three verifiers, so nobody else''s funds rest on it alone. The card goes to fixed/ by the sweep when
    nothing is at stake. Left open: who holds ADMIN_ROLE beyond the deployment grant (0xdc64c283, never revoked,
    presumed live) is a log question.'
- who: "reader-60"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer's wallet can name itself administrator by quorumChangeAdmin and vouch in its own execute transaction; the EXPAT token and collection keep two of three verifiers, so the covered reading holds"
  claims: "977a57a7802be65dd1ed8f0b5e54048d279988ae651e3f26947be90214f0a07b"
- who: "skylenet:T-01a2acae-43ea-7059-92f3-8db447154a84, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer's wallet can name itself administrator by quorumChangeAdmin and vouch in its own execute transaction; the EXPAT token and collection keep two of three verifiers, so the covered reading holds"
  claims: "977a57a7802be65dd1ed8f0b5e54048d279988ae651e3f26947be90214f0a07b"
related: []
---

## What happens

This LayerZero verifier approves messages on the ECDSA signature of its one stored signer, and changes signers only on that signer's signature. If that account takes real code, its signatures stop counting and the verifier stops. The EXPAT token and collection keep two other verifiers and need two.

## Evidence

- The [verifier](https://etherscan.io/address/0xff3fcda6eba25710389fad96c46dfd5119943672#code) lists one signer, needs one signature, and refuses a signer change from any account but itself.
- [EXPAT](https://etherscan.io/address/0x49d443a94023ae742813f8738d9aab94bf3097be) takes a message that 2 of 3 listed verifiers approve, on three endpoints; this verifier is one of the three.

## Reviewer notes

### Mechanism

Unverified code with the selectors and behaviour of LayerZero's DVN contract (vid 101). execute is gated by ADMIN_ROLE (keccak256('ADMIN_ROLE')); each instruction carries signatures that verifySignatures recovers with ECDSA over an Ethereum signed-message hash and matches against the signers mapping (slot 5); quorum is 1 and the list holds 0xf6a3fafa, an account with no code and nonce 0. setSigner and setQuorum revert DVN_OnlySelf (0xfaba723a) unless the verifier calls itself, which happens only through execute with a valid signature. Administrators: an administrator grants or revokes ADMIN_ROLE by a direct call; quorumChangeAdmin names a new administrator on a signature of the signer set, taking the new administrator from the calldata and not from who sends it. Under EIP-8151 a signer with real code recovers nothing, so verifySignatures fails, execute skips the instruction, and no signer change can pass: the signer key is replaced only by its own signature. Under the amended text the signer's real code can vouch: an administrator can grant ADMIN_ROLE to the signer's wallet by a direct call, and that wallet vouches and calls execute in one transaction, so the holder that would lose is the one that acts. An administrator (0xdc64c283) has held ADMIN_ROLE since the deployment block, so the signer's wallet can be granted access by a direct call and then vouch and call execute in one transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: unfixed: the signed path is execute, open only to ADMIN_ROLE holders, whom an administrator names by a direct call and the signer can name by its own signature; only the verifier's operator sends the signed instructions, so its signer vouches in its own transaction (patterns.md PQ-17, 2026-12-19 rulings). Nobody else's funds rest on this verifier alone: the two applications found list it as one of 3 optional verifiers with a threshold of 2.
- Ruled out: the exposure side (a forged signer key approving messages) is a separate entry, triage/contract-ff3fcda6-dvn-signer-key.md, not this card.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature selector (0x1626ba7e), check erc1271.
- Ruled out: fees owed to the verifier in the send library 0xbb2ea70c (fees(address)) read 0 at the block; the verifier holds no ETH and no priced token.

### Questions

- Which other applications list this verifier, and are any of them relying on it as a required verifier or with a threshold the other verifiers cannot meet alone? The two applications here come from the UlnConfigSet events of the receive library read for the exposure entry; a reader with logs should confirm there is no other.
- Who holds ADMIN_ROLE at the block (RoleGranted/RoleRevoked logs of this address)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-25: reviewed again and rewritten from checks that were re-run.

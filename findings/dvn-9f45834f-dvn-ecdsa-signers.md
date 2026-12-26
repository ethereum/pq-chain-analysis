---
id: dvn-9f45834f-dvn-ecdsa-signers
format: 2
title: 'LayerZero DVN verifies packets on one ECDSA key a quantum attacker could forge'
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to two applications; their two owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x9f45834f0c8042e36935781b944443e906886a87"
  name: "DVN"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9f45834f0c8042e36935781b944443e906886a87#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have each application switch to a verifier that checks post-quantum signatures, as soon as one exists."
evidence_level: source
checks:
- id: recover
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: '(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);'
  says: each signature slice is checked with ECDSA.tryRecover
  for:
  - what
  - evidence-1
  - justification
  - action
- id: length
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/MultiSig.sol
  line: 82
  has: 'if (_signatures.length != uint256(quorum) * 65) {'
  says: the signatures must be exactly quorum 65-byte signatures
  for:
  - evidence-1
- id: committee
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/MultiSig.sol
  line: 95
  has: 'if (!signers[currentSigner]) return (false, Errors.SignerNotInCommittee);'
  says: a recovered signer must be in the committee
  for:
  - what
- id: ecrecover
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: 'address signer = ecrecover(hash, v, r, s);'
  says: recovery uses the ecrecover precompile (secp256k1)
  for:
  - what
  - evidence-2
  - justification
- id: quorum-admin
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/DVN.sol
  line: 132
  has: 'function quorumChangeAdmin(ExecuteParam calldata _param) external {'
  says: anyone may call quorumChangeAdmin
  for:
  - evidence-3
  - notes
- id: grant-admin
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/DVN.sol
  line: 154
  has: '_grantRole(ADMIN_ROLE, abi.decode(_param.callData, (address)));'
  says: a signed quorumChangeAdmin grants the admin role to the address it names
  for:
  - evidence-3
  - notes
- id: execute-gate
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: 'function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {'
  says: execute is open to admins only
  for:
  - notes
- id: withdraw-token
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/Worker.sol
  line: 127
  has: 'function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {'
  says: an admin can withdraw native or any token balance
  for:
  - notes
- id: set-signer
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: 'function setSigner(address _signer, bool _active) external onlySelf {'
  says: signer changes are onlySelf and take an address
  for:
  - action
  - justification
- id: quorum
  call: '0x9f45834f0c8042e36935781b944443e906886a87'
  fn: quorum()(uint64)
  is: 1
  says: one signature is enough
  for:
  - what
  - notes
- id: signer-size
  call: '0x9f45834f0c8042e36935781b944443e906886a87'
  fn: signerSize()(uint64)
  is: 1
  says: the committee has one signer
  for:
  - what
  - notes
- id: signer-set
  call: '0x9f45834f0c8042e36935781b944443e906886a87'
  fn: signers(address)(bool)
  args: ['0x5fbeaf1cacb6af4d8757660801e9e8976e1f7e2d']
  is: true
  says: the address named at deployment is still a signer
  for:
  - what
  - notes
- id: signer-used
  nonce: '0x5fbeaf1cacb6af4d8757660801e9e8976e1f7e2d'
  min: 1
  says: the signer has sent transactions, so its public key is on chain
  for:
  - notes
- id: adapter-config
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000002699e194dfdb0d560928d6a41ed229ee0ac0b0cf000000000000000000000000000000000000000000000000000000000000765e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e300000000000000000000000009f45834f0c8042e36935781b944443e906886a87000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  says: ReceiveUln302 getUlnConfig for adapter 0x2699e194 and eid 30302 lists this DVN among 4 optional DVNs with a threshold of 2
  for:
  - what
  - notes
- {"id": "receive-lib", "call": "0x1a44076050125825900e736c501f859c50fe728c", "fn": "getReceiveLibrary(address,uint32)(address,bool)", "args": ["0x2699e194dfdb0d560928d6a41ed229ee0ac0b0cf", 30302], "is": ["0xc02ab410f0734efa3f14628780e6e695156024c2", false], "says": "the receive library for that OApp and eid is ReceiveUln302 0xc02ab410", "for": ["what", "notes"]}
- {"id": "admin-role", "call": "0x9f45834f0c8042e36935781b944443e906886a87", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0xb52fa54fc261398058c3ac7b8dd442d7d8b9f0b6"], "is": true, "says": "the deployer 0xb52fa54f holds ADMIN_ROLE", "for": ["notes"]}
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000002ed930413c744823c4c8677b594d7209f5fd8a91000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000000000000000000000000000000000000000002200000000000000000000000004584d612802a3a26b160e3f90341e6443ddb76a00000000000000000000000006559ee34d85a88317bf0bfe307444116c631b670000000000000000000000000ae4e6a9a8b01ee22c6a49af22b674a4e033a23d000000000000000000000000276e6b1138d2d49c0cda86658765d12ef84550c1000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae800000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000058dff8622759ea75910a08dba5d060579271dcd70000000000000000000000005fddd320a1e29bb466fa635661b125d51d976f920000000000000000000000006e70fcdc42d3d63748b7d8883399dcb16bbb5c8c000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df20000000000000000000000007e65bdd15c8db8995f80abf0d6593b57dc8be43700000000000000000000000087048402c32632b7c4d0a892d82bc1160e8b23930000000000000000000000008ddf05f9a5c488b4973897e278b58895bf87cb240000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d1800000000000000000000000092ef4381a03372985985e70fb15e9f081e2e8d1400000000000000000000000094aafe0a92a8300f0a2100a7f3de47d6845747a900000000000000000000000095729ea44326f8add8a9b1d987279dbdc1dd3dff000000000000000000000000972ed7bd3d42d9c0bea3632992ebf7e97186ea4a0000000000000000000000009f45834f0c8042e36935781b944443e906886a87000000000000000000000000a1bc1b9af01a0ec78883aa5dc7decdce897e1e76000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000af75bfd402f3d4ee84978179a6c87d16c4bd1724000000000000000000000000ce5b47fa5139fc5f3c8c5f4c278ad5f56a7b2016000000000000000000000000ce97511db880571a7c31821eb026ef12fcac892e000000000000000000000000d24972c11f91c1bb9eaee97ec96bb9c33cf7af24000000000000000000000000d42306df1a805d8053bc652ce0cd9f62bde80146000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc000000000000000000000000deb742e71d57603d8f769ce36f4353468007fc02000000000000000000000000e4193136b92ba91402313e95347c8e9fad8d27d0000000000000000000000000e552485d02edd3067fe7fcbd4dd56bb1d3a998d2000000000000000000000000f10ea2c0d43bc4973cfbcc94ebafc39d1d4af118"
  at: 26700000
  says: "application 0x2ed93041 counts this verifier for messages from endpoint 30110"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x2ed930413c744823c4c8677b594d7209f5fd8a91"]
  is: "0x56b0a1ec5932f6cf6662bf85f9099365faaf3ecd"
  at: 26700000
  says: "0x56b0a1ec can change the verifiers of 0x2ed93041"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000002699e194dfdb0d560928d6a41ed229ee0ac0b0cf000000000000000000000000000000000000000000000000000000000000765e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e300000000000000000000000009f45834f0c8042e36935781b944443e906886a87000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  at: 26700000
  says: "application 0x2699e194 counts this verifier for messages from endpoint 30302"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x2699e194dfdb0d560928d6a41ed229ee0ac0b0cf"]
  is: "0x50e8160fb41f097910369491cd22877e5ff6698b"
  at: 26700000
  says: "0x50e8160f can change the verifiers of 0x2699e194"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiSig.sol:82-95 uses ecrecover with a 1-of-1 quorum (signer 0x5fbeaf1c); adapter 0x2699e194 lists this DVN among its optional DVNs for eid 30302"
  claims: "af8b53dcf9f71b691b07135c74a36a816d02359679808be3731a1abf4989b1f6"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiSig.sol:82-95 ecrecover quorum 1-of-1 and quorumChangeAdmin (DVN.sol:132-154) match the node reads; no whenNotPaused guard in source; no-execute activity stated in notes."
  claims: "f78ed63da1c9a0d79ecd964226b5e1d1e334924b47676441c749b8c4cb440e1d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their two owners would each have to switch verifiers."
  claims: "980cece89035f767d13c463339cbfdb5ff793d10fc58ede20747c0f73d8fcd2d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their two owners would each have to switch verifiers."
  claims: "db66e0f39eac73f1495a01d57d6424daf410eb4bf78bf0919a4096fe128f0e05"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and the header facts re-ran ok at the card's block. The text changed since its last outside confirmation names the applications' owners as the fix, each backed by its own uses and owner checks: two application owners. No LayerZero verifier checks post-quantum signatures today, so each owner switching needs a new verifier first; MEDIUM holds (several owners, a new deployment)."
  claims: "db66e0f39eac73f1495a01d57d6424daf410eb4bf78bf0919a4096fe128f0e05"
related: []
---

## What happens

This DVN marks a LayerZero packet verified when a quorum of its signers signs it with secp256k1 keys, checked with ecrecover. Its quorum is one key. A quantum attacker who recovers that key can make it verify fabricated packets, which count for the OApps that list this DVN.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x9f45834f0c8042e36935781b944443e906886a87#code) requires quorum × 65 bytes and runs ECDSA.tryRecover on each slice.
- [tryRecover](https://etherscan.io/address/0x9f45834f0c8042e36935781b944443e906886a87#code) gets the signer from ecrecover, a secp256k1 check.
- [quorumChangeAdmin](https://etherscan.io/address/0x9f45834f0c8042e36935781b944443e906886a87#code) grants the admin role to anyone holding a quorum signature.

## Reviewer notes

### Mechanism

Anyone may call quorumChangeAdmin (DVN.sol line 132); it checks expiration, target, vid, the quorum signatures and usedHashes, then grants ADMIN_ROLE to the address in callData (line 154). An admin calls execute (line 171), which checks the same signatures per instruction and calls the target, in practice ReceiveUln302.verify. verifySignatures (MultiSig.sol lines 82-95) requires quorum x 65 bytes and runs ECDSA.tryRecover, i.e. ecrecover, on each slice. At block 26,588,000 the quorum is 1 of 1 with signer 0x5fbeaf1cacb6af4d8757660801e9e8976e1f7e2d. So one secp256k1 key both makes an attacker admin and verifies any packet as this DVN; it commits once the other DVNs of the OApp verify it too. setSigner and setQuorum are onlySelf and take addresses, so the operator can rotate keys but stays on ECDSA.

### Checks

- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- Found from the receive configs of the OFT adapters filed for issue #402 (ReceiveUln302 0xc02ab410, block 26,588,000).
- quorum() = 1 and signerSize() = 1 at block 26,588,000; the signer is 0x5fbeaf1cacb6af4d8757660801e9e8976e1f7e2d.
- Signer read from the constructor arguments of deployment tx 0x0a1cad1f8f2b070546c77082846dd16f1956afdfedc50ef5e3bb1af7853aa80c (block 19,115,341) and confirmed by signers(address) at the block; the signer's nonce is 5.
- XATU traces from block 19,115,000 to 26,600,000 show no execute call to this DVN; it receives assignJob calls (335 in blocks 24,500,000 to 26,600,000), so OApps still configure it.
- Ruled out: no proxy. The DVN is a verifier, not a deposit pool: it holds only fees paid to it. An ADMIN_ROLE holder can move native or token balances out with Worker.withdrawToken (Worker.sol line 127) and fees with withdrawFee and withdrawFeeFromUlnV2; those are not the signed path.
- getUlnConfig(0x2699e194, 30302) on ReceiveUln302: 2 required DVNs (0x589dedbd, 0xa59ba433), 4 optional (0x38027580, 0x3a4636e9, this DVN, 0xa4fe5a5b), threshold 2. A forged verification from this DVN counts toward the threshold.

- Second reading: 0x2699e194 receives eid 30302 through ReceiveUln302 0xc02ab410; the deployer 0xb52fa54f holds ADMIN_ROLE; nothing read names the team.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 two applications with two owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #403; proposed MEDIUM.
- 2026-12-09: second reading; rated MEDIUM at step 3.
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.

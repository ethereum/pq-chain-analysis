---
id: dvn-95729ea4-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to three applications; their three owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  name: DVN
  project:
  code: verified
  code_url: https://etherscan.io/address/0x95729ea44326f8add8a9b1d987279dbdc1dd3dff#code
  copies: 34
  family: '0xe3486cf05f2c00e00767dec63eb46d309ac8b8e4d3b870a9c13c3de4605009f9'
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: "Have each application switch to a verifier that checks post-quantum signatures, as soon as one exists."
evidence_level: source
checks:
- id: c1
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifySignatures recovers each signer with ECDSA.tryRecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/MultiSig.sol
  line: 93
  has: if (error != ECDSA.RecoverError.NoError) return (false, Errors.SignatureError);
  says: a failed recovery rejects the signature set
  for:
  - what
- id: c3
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the ecrecover precompile
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: signers are changed only by the contract itself via setSigner
  for:
  - action
  - evidence-3
  - justification
- id: q1
  call: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  fn: quorum()(uint64)
  is: 1
  says: The signature quorum is 1 at the block
  for:
  - notes
- id: q2
  call: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  fn: signerSize()(uint64)
  is: 1
  says: The signer set has 1 signer at the block
  for:
  - notes
- id: p1
  call: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  fn: paused()(bool)
  is: false
  says: The contract is not paused at the block
  for:
  - notes
- id: s1
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/DVN.sol
  line: 132
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: quorumChangeAdmin has no role or pause modifier
  for:
  - notes
- id: s2
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/DVN.sol
  line: 154
  has: _grantRole(ADMIN_ROLE, abi.decode(_param.callData, (address)));
  says: a valid quorum grants ADMIN_ROLE to any address
  for:
  - notes
- id: s3
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute is ADMIN_ROLE only and checks no pause flag
  for:
  - notes
- id: s4
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/Worker.sol
  line: 127
  has: function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: withdrawToken moves native or any token held, ADMIN_ROLE only
  for:
  - notes
- id: s5
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/Worker.sol
  line: 117
  has: function withdrawFee(address _lib, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: withdrawFee pulls fees from a message lib, ADMIN_ROLE only
  for:
  - notes
- id: s6
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/DVN.sol
  line: 60
  has: ) Worker(_messageLibs, _priceFeed, 12000, address(0x0), _admins) MultiSig(_signers, _quorum) {
  says: the constructor passes a zero role admin, so no DEFAULT_ADMIN_ROLE holder
  for:
  - notes
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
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
  data: "0x43ea4fa90000000000000000000000002da17faf782ae884faf7db2208bbc66b6e085c2200000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df20000000000000000000000008ddf05f9a5c488b4973897e278b58895bf87cb240000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d1800000000000000000000000095729ea44326f8add8a9b1d987279dbdc1dd3dff"
  at: 26700000
  says: "application 0x2da17faf counts this verifier for messages from endpoint 30184"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x2da17faf782ae884faf7db2208bbc66b6e085c22"]
  is: "0x4e88e72bd81c7ea394cb410296d99987c3a242fe"
  at: 26700000
  says: "0x4e88e72b can change the verifiers of 0x2da17faf"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000557177aa5f5303ded2fa56b413631bab22a7387200000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df200000000000000000000000095729ea44326f8add8a9b1d987279dbdc1dd3dff000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  at: 26700000
  says: "application 0x557177aa counts this verifier for messages from endpoint 30184"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x557177aa5f5303ded2fa56b413631bab22a73872"]
  is: "0x1f09ec21d7fd0a21879b919bf0f9c46e6b85ca8b"
  at: 26700000
  says: "0x1f09ec21 can change the verifiers of 0x557177aa"
  for: [justification, action, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures uses ecrecover (MultiSig.sol:91, ECDSA.sol:139); quorum 1, unpaused, quorumChangeAdmin ungated (DVN.sol:132,154); live state stated"
  claims: "7d1c5990b801e9ccab709dc9fd6459e80dc2da7c69f791141bc138cdd0d933de"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "6b6f59c4d5c3113b918a38e5c93e866de4e908943a691eeaf34799611842334e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their three owners would each have to switch verifiers."
  claims: "a53e18d61e1fb82ea5a7f2d60ea11c74c7113ba838299d47f253ee8625ae50ef"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the team and History differ from main: the team is emptied, since LayerZero wrote the code and no source names who runs it; every check passes at the block"
  claims: "146f0ceedc10557c904f5568018eb2851702934df1a9c808677378718bb8d7b8"
related: []
---

## What happens

This DVN contract accepts a call only when a quorum of signatures recovers, via ECDSA, to addresses in its signer set. A quantum attacker who derives the signer keys from their public keys can forge that quorum and have the DVN verify fabricated cross-chain messages.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x95729ea44326f8add8a9b1d987279dbdc1dd3dff#code) recovers each 65-byte signature with ECDSA.tryRecover.
- [tryRecover](https://etherscan.io/address/0x95729ea44326f8add8a9b1d987279dbdc1dd3dff#code) calls ecrecover on the signed digest.
- [setSigner](https://etherscan.io/address/0x95729ea44326f8add8a9b1d987279dbdc1dd3dff#code) is onlySelf and sets signer addresses, so rotation stays within ECDSA keys.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (lines 81-99) requires signatures.length == quorum*65, hashes with the Ethereum signed-message prefix, then for each slice calls ECDSA.tryRecover (line 91), which uses ecrecover (ECDSA.sol line 139); it rejects errors (line 93), unordered or duplicate signers (line 94) and non-members (line 95). DVN.execute (line 171) needs ADMIN_ROLE and a valid quorum, and quorumChangeAdmin (line 132) has no role or pause guard: it grants ADMIN_ROLE on quorum signatures alone (line 154), so forged signer keys give admin and then arbitrary calls such as ReceiveUln302.verify for OApps requiring this DVN. setSigner (line 99) is onlySelf and only swaps ECDSA signer addresses.

State at the block: the signed path is live. quorum is 1 and signerSize is 1 (calls q1, q2), so one ECDSA key is the whole committee; the contract is not paused (call p1), and neither quorumChangeAdmin nor execute checks the pause flag. The constructor passed a zero role admin (line 60), so the DVN has no DEFAULT_ADMIN_ROLE holder; ADMIN_ROLE holders were not read, but they do not close the path, since quorumChangeAdmin needs none. There were no transactions to it in the 90 days to the block, so the path is unused but open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the contract held no ETH at the block (value.usd); tokens held at the block were not read, the explorer lists none now. Exits of the contract's own balance, all ADMIN_ROLE only and so reachable once a forged quorum grants ADMIN_ROLE: execute (arbitrary target.call, DVN.sol line 205), Worker.withdrawToken (native or any ERC20 to any address, Worker.sol line 127) and Worker.withdrawFee / DVN.withdrawFeeFromUlnV2 (fees held by a message lib, to any address). The risk here is forged verification of cross-chain messages, not funds held at this address. No proxy or upgrade path: the fix is a new DVN that OApps point their configs at.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 three applications with three owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.

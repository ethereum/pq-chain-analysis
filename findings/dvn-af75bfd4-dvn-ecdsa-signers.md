---
id: dvn-af75bfd4-dvn-ecdsa-signers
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
  address: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  name: DVN
  project: omni-x
  code: verified
  code_url: https://etherscan.io/address/0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724#code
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
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each quorum signature is recovered with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/MultiSig.sol
  line: 93
  has: if (error != ECDSA.RecoverError.NoError) return (false, Errors.SignatureError);
  says: A failed recovery rejects the signatures.
  for:
  - evidence-1
  - what
- id: c3
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the secp256k1 ecrecover precompile.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: Signer changes are onlySelf and set signer addresses.
  for:
  - action
  - evidence-3
  - justification
- id: c5
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/DVN.sol
  line: 205
  has: (bool success, bytes memory rtnData) = param.target.call(param.callData);
  says: execute makes any call the quorum signed, which can move assets the DVN holds
  for:
  - notes
- id: c6
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/Worker.sol
  line: 127
  has: function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: An ADMIN_ROLE holder can send any token or ETH held by the DVN to any address
  for:
  - notes
- id: q1
  call: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  fn: quorum()(uint64)
  is: 1
  says: The signature quorum is 1 at the block
  for:
  - notes
- id: q2
  call: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  fn: signerSize()(uint64)
  is: 1
  says: The signer set has 1 signer at the block
  for:
  - notes
- id: p1
  call: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  fn: paused()(bool)
  is: false
  says: The contract is not paused at the block
  for:
  - notes
- id: s1
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/DVN.sol
  line: 132
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: quorumChangeAdmin has no role or pause modifier
  for:
  - notes
- id: s2
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/DVN.sol
  line: 154
  has: _grantRole(ADMIN_ROLE, abi.decode(_param.callData, (address)));
  says: a valid quorum grants ADMIN_ROLE to any address
  for:
  - notes
- id: s3
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute is ADMIN_ROLE only and checks no pause flag
  for:
  - notes
- id: s4
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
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
  - '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000043a1421b40a6feab59850dde01d5662a336d93040000000000000000000000000000000000000000000000000000000000007595"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000af75bfd402f3d4ee84978179a6c87d16c4bd17240000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x43a1421b requires this verifier for messages from endpoint 30101"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x43a1421b40a6feab59850dde01d5662a336d9304"
  fn: "owner()(address)"
  is: "0x7a552b3b2d707a3be6a791e9b16e67941eb65740"
  at: 26700000
  says: "0x7a552b3b owns 0x43a1421b and can change its verifiers"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c2b5cde02598afaae4141dc34f744bf76cf689e3000000000000000000000000000000000000000000000000000000000000769f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000af75bfd402f3d4ee84978179a6c87d16c4bd17240000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xc2b5cde0 requires this verifier for messages from endpoint 30367"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xc2b5cde02598afaae4141dc34f744bf76cf689e3"]
  is: "0xdef2b20585490f4197c7aa58b9f94f49ee152136"
  at: 26700000
  says: "0xdef2b205 can change the verifiers of 0xc2b5cde0"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000002ed930413c744823c4c8677b594d7209f5fd8a91000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000000000000000000000000000000000000000002200000000000000000000000004584d612802a3a26b160e3f90341e6443ddb76a00000000000000000000000006559ee34d85a88317bf0bfe307444116c631b670000000000000000000000000ae4e6a9a8b01ee22c6a49af22b674a4e033a23d000000000000000000000000276e6b1138d2d49c0cda86658765d12ef84550c1000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae800000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000058dff8622759ea75910a08dba5d060579271dcd70000000000000000000000005fddd320a1e29bb466fa635661b125d51d976f920000000000000000000000006e70fcdc42d3d63748b7d8883399dcb16bbb5c8c000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df20000000000000000000000007e65bdd15c8db8995f80abf0d6593b57dc8be43700000000000000000000000087048402c32632b7c4d0a892d82bc1160e8b23930000000000000000000000008ddf05f9a5c488b4973897e278b58895bf87cb240000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d1800000000000000000000000092ef4381a03372985985e70fb15e9f081e2e8d1400000000000000000000000094aafe0a92a8300f0a2100a7f3de47d6845747a900000000000000000000000095729ea44326f8add8a9b1d987279dbdc1dd3dff000000000000000000000000972ed7bd3d42d9c0bea3632992ebf7e97186ea4a0000000000000000000000009f45834f0c8042e36935781b944443e906886a87000000000000000000000000a1bc1b9af01a0ec78883aa5dc7decdce897e1e76000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000af75bfd402f3d4ee84978179a6c87d16c4bd1724000000000000000000000000ce5b47fa5139fc5f3c8c5f4c278ad5f56a7b2016000000000000000000000000ce97511db880571a7c31821eb026ef12fcac892e000000000000000000000000d24972c11f91c1bb9eaee97ec96bb9c33cf7af24000000000000000000000000d42306df1a805d8053bc652ce0cd9f62bde80146000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc000000000000000000000000deb742e71d57603d8f769ce36f4353468007fc02000000000000000000000000e4193136b92ba91402313e95347c8e9fad8d27d0000000000000000000000000e552485d02edd3067fe7fcbd4dd56bb1d3a998d2000000000000000000000000f10ea2c0d43bc4973cfbcc94ebafc39d1d4af118"
  at: 26700000
  says: "application 0x2ed93041 counts this verifier for messages from endpoint 30110"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x2ed930413c744823c4c8677b594d7209f5fd8a91"]
  is: "0x56b0a1ec5932f6cf6662bf85f9099365faaf3ecd"
  at: 26700000
  says: "0x56b0a1ec can change the verifiers of 0x2ed93041"
  for: [justification, action, notes]
- id: operator
  ref: "https://github.com/Omni-X-NFT/omnix-multisender/blob/f9f12cf9586e1fe8ef6630dfe0ae524e6012b307/constants/deploymentAddresses.ts#L18"
  says: "Omni X's own repository lists this verifier as Omni X's"
  for: [project]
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
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures uses ecrecover (MultiSig.sol:91, ECDSA.sol:139); quorum 1, unpaused; quorumChangeAdmin ungated (DVN.sol:132,154); live state stated, tokens unread said"
  claims: "7fffde6182bfffd562ddc00ec8d8c9dbcf22547c2db7d0172d4d7981e1b367c2"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "42fcebb9ce83674bf060e1e17d574d1f344969ab6d9f765042d6c2a3ca1e9f5f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their three owners would each have to switch verifiers."
  claims: "62ac431bbbd0f1a23680ad3406b4bb15fa96c24fc1247e92549d0571b9a65338"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the team, its check and History differ from main: Omni X's repository (deploymentAddresses.ts:18, pinned) lists 0xaf75..1724 as OmniXDVNAddresses ethereum; every check passes at the block"
  claims: "5b724702912855fac5be4c87d5e2a38cc4f71695c79fac49d99d013e32f3b715"
related: []
---

## What happens

This DVN executes calls, such as verifying cross-chain messages, only when a quorum of signatures recovers by ECDSA to its signer set. A quantum attacker who recovers enough signer keys can forge a quorum and verify fabricated messages for OApps that require this DVN.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724#code) recovers each 65-byte signature with ECDSA.tryRecover.
- [tryRecover](https://etherscan.io/address/0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724#code) calls the ecrecover precompile (secp256k1).
- [setSigner](https://etherscan.io/address/0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724#code) is onlySelf and adds signer addresses, which are ECDSA keys.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (lines 81-99) requires signatures.length == quorum*65, computes the EIP-191 digest, and for each 65-byte slice calls ECDSA.tryRecover (line 91), which uses ecrecover (ECDSA.sol line 139). Signers must be ascending and in the signers mapping (lines 94-95). DVN.execute (line 171) needs ADMIN_ROLE plus a valid quorum, in practice to call ReceiveUln302.verify; once all of an OApp's required DVNs have verified, the payload can be committed and executed. quorumChangeAdmin (line 132) has no role or pause guard and grants ADMIN_ROLE on quorum signatures alone (line 154), so forged signer keys give admin and then arbitrary calls. setSigner (line 99) is onlySelf and rotates only to other ECDSA addresses.

State at the block: the signed path is live. quorum is 1 and signerSize is 1 (calls q1, q2), so one ECDSA key is the whole committee; the contract is not paused (call p1), and neither quorumChangeAdmin nor execute checks the pause flag. The constructor passed a zero role admin (line 60), so there is no DEFAULT_ADMIN_ROLE holder; ADMIN_ROLE holders were not read (the role is not enumerable), but they do not close the path, since quorumChangeAdmin needs none. Whether any OApp requires this DVN was not read. There were no transactions to it in the 90 days to the block, so the path is unused but open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Holdings: ETH balance was 0 at the block. Other tokens were not read, so the $0 value counts ETH and priced tokens only.
- Exits: execute (DVN.sol line 171, ADMIN_ROLE plus a signed quorum, lines 188 and 205) calls any target; withdrawToken (Worker.sol line 127, ADMIN_ROLE alone) sends any token or ETH to any address; withdrawFee and withdrawFeeFromUlnV2 move only fees accrued at message libraries.
- Ruled out: no pause or lock closes the signed path at the block (calls p1, q1, q2). No fund exit other than the ones listed was found in the source.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 three applications with three owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code.

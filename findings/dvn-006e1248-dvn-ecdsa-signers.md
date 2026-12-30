---
id: dvn-006e1248-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: 'Forged signatures help fake messages to one application; the owner can switch once a post-quantum one exists.'
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  name: DVN
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0x006e1248be5e40b4a4e7099397719df7ab872de7#code
  copies: 68
  family: '0xd0ea859fedd3f99f736b36d9dd4e2c59a9297182bb2a5c66cd627f537fa9e99b'
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
impact: funds-loss
action: "Have each application switch to a verifier that checks post-quantum signatures, as soon as one exists."
evidence_level: source
checks:
- id: c1
  source: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature is checked with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  file: contracts/uln/dvn/MultiSig.sol
  line: 106
  has: if (error != ECDSA.RecoverError.NoError) return (false, Errors.SignatureError);
  says: Any recovery error rejects; a valid forged signature passes.
  for:
  - what
- id: c3
  source: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses the ecrecover secp256k1 precompile.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: Signer rotation is self-only and sets addresses.
  for:
  - evidence-3
- id: x1
  source: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  file: contracts/uln/dvn/DVN.sol
  line: 210
  has: (bool success, bytes memory rtnData) = param.target.call(param.callData);
  says: execute makes an arbitrary call from the DVN
  for:
  - notes
- id: x2
  source: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  file: contracts/uln/dvn/DVN.sol
  line: 227
  has: function withdrawFeeFromUlnV2(address _lib, address payable _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: Admin can withdraw collected fees from a V2 library
  for:
  - notes
- id: x3
  source: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  file: contracts/uln/dvn/DVN.sol
  line: 193
  has: (bool sigsValid, ) = verifySignatures(hash, param.signatures);
  says: execute also requires a valid signer quorum on each instruction
  for:
  - notes
- id: x4
  source: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  file: contracts/uln/dvn/DVN.sol
  line: 137
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: The signer quorum alone can grant the admin role
  for:
  - notes
- id: x5
  source: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  file: contracts/Worker.sol
  line: 127
  has: function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: The admin can withdraw any token or ETH the DVN holds
  for:
  - notes
- id: x6
  source: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  file: contracts/Worker.sol
  line: 117
  has: function withdrawFee(address _lib, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: The admin can withdraw collected fees from a message library
  for:
  - notes
- id: q
  source: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Exactly a quorum of 65-byte signatures is required.
  for:
  - what
- id: in
  source: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Recovered signer must be in the committee.
  for:
  - evidence-1
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000431a47769f1d28fac74dd33bd631e7ecd6e29e3d0000000000000000000000000000000000000000000000000000000000007595"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000006e1248be5e40b4a4e7099397719df7ab872de70000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x431a4776 requires this verifier for messages from endpoint 30101"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x431a47769f1d28fac74dd33bd631e7ecd6e29e3d"]
  is: "0x39f86ecef62c5bce23428d6b7c7050d9ecb0e346"
  at: 26700000
  says: "0x39f86ece can change the verifiers of 0x431a4776"
  for: [justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000431a47769f1d28fac74dd33bd631e7ecd6e29e3d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x39f86ecef62c5bce23428d6b7c7050d9ecb0e346"
  is: "0x"
  at: 26700000
  says: "that account can set another verifier with one call"
  for: [justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000431a47769f1d28fac74dd33bd631e7ecd6e29e3d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  at: 26700000
  says: "the same call from another account is refused"
  for: [notes]
- id: declared-name
  source: '0x006e1248be5e40b4a4e7099397719df7ab872de7'
  file: contracts/uln/dvn/DVN.sol
  line: 22
  has: contract DVN is
  says: the source Etherscan matches to this bytecode declares DVN
  for:
  - name
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: quorumChangeAdmin (DVN.sol:137-160) grants ADMIN_ROLE on a verifySignatures quorum (ecrecover, MultiSig.sol:104); execute and withdrawals need that role; no pause guard applies; dormant stated."
  claims: "dbcb373356b33773482c1926048b64f92ad9c7a96d10d5d0555f5158865b6037"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "1b88f9675a2d272577dac74a2c6879c92c349e3511488bfe5305f894d8059424"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: the one owner can switch verifiers with one call."
  claims: "cae41062f5ef94618a098ceb9e0f77e5ac0bb3258c5de3ba518b590f3375cb99"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LayerZero DVN signature quorum by ecrecover; one application's owner can switch with one setConfig (checked, other refused) but only to an ECDSA verifier kind, so MEDIUM follows under the ruling."
  claims: "018199ed5ecfa777bbca3783612671555549e0011fd6c913d6b02ba45716bfe2"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at 26,700,000; the header-facts line names that block, the old-block activity sentences are gone, and MEDIUM follows (an application owner can switch; no post-quantum verifier yet)."
  claims: "2655444f40d056db7658ac2ea7d501551f5b3913ceed1fc974809304fc2ba084"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team emptied: only the project line and one History line differ from main, no check names a team, and every check re-ran ok at block 26,700,000."
  claims: "666f3d1fe446a0666079d672235cca22cc83ccc2b06f7b8aca466003573c5ead"
related: []
---

## What happens

This DVN verifies cross-chain messages for LayerZero OApps and acts only on a quorum of secp256k1 signatures from its signer set. A quantum attacker who recovers enough signer keys can sign fake packets that OApps relying on this DVN would accept.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x006e1248be5e40b4a4e7099397719df7ab872de7#code) recovers each 65-byte signature with ECDSA and checks it is in the signer set.
- [tryRecover](https://etherscan.io/address/0x006e1248be5e40b4a4e7099397719df7ab872de7#code) calls ecrecover, a secp256k1 check.
- [setSigner](https://etherscan.io/address/0x006e1248be5e40b4a4e7099397719df7ab872de7#code) rotates signers by address, so replacements are again ECDSA keys.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (lines 93-112) requires signatures.length == quorum*65 (line 94), applies the EIP-191 prefix (line 98), then for each slice calls ECDSA.tryRecover (line 104), which uses ecrecover (ECDSA.sol line 139); it requires ascending signers (line 107) and membership in signerSet (line 108). The DVN's execute path relies on this check before calling ReceiveUln302.verify for packets; once all required DVNs of an OApp verify, the payload can be committed and executed. setSigner (DVN.sol line 104) is onlySelf and only swaps addresses, i.e. other ECDSA keys.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Holdings: it holds 0 ETH at the block (eth_getBalance); the explorer lists no tokens for it now; other tokens were not read. A DVN is built to collect fees, not to hold deposits.
- Exits: withdrawToken (Worker.sol line 127, ADMIN_ROLE) sends any token or ETH the DVN itself holds, no quorum needed; withdrawFee (Worker.sol line 117, ADMIN_ROLE) and withdrawFeeFromUlnV2 (DVN.sol line 227, ADMIN_ROLE) similarly pull only collected fees from a message library, admin alone. execute (DVN.sol line 176) needs ADMIN_ROLE and also a quorum of signatures over each instruction (lines 190-195) before its arbitrary call (line 210). The admin role itself can be granted by the quorum alone through quorumChangeAdmin (line 137, signatures checked at line 150), so forged signer keys can reach every exit above by first replacing the admin. The path is not closed: no guard (pause, cap, end time) was found disabling it. The fix is a new DVN that OApps and defaults point to; the signer quorum and admin both act on the old one. OApp funds sit in the OApps, not here.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 one application with one owner name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.
- Etherscan shows the source only as a Similar Match, so `code` is bytecode.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. MEDIUM to LOW: one owner can do it with one setting.
- 2026-12-26: LOW to MEDIUM: no post-quantum verifier exists yet to switch to (the owner on LayerZero, 2026-12-26, #209).
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: team emptied: LayerZero wrote the code, and who runs it isn't shown.

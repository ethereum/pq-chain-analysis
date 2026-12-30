---
id: dvn-4066b6e7-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to three applications; their two owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  name: DVN
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e#code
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
  source: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature slice is checked with ECDSA.tryRecover
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c3
  source: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile (secp256k1)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: signers are changed only through self-call setSigner by address
  for:
  - evidence-3
- id: vs-len
  source: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: signatures must be exactly quorum 65-byte slices
  for:
  - evidence-1
  - what
- id: c-signer
  source: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: recovered signer must be in the committee
  for:
  - evidence-2
  - what
- id: x-withdraw
  source: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  file: contracts/Worker.sol
  line: 127
  has: function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: an ADMIN_ROLE holder can send out any token or ETH the DVN holds
  for:
  - notes
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000681e68b9e70882d461f3b65e1cfe09e1f251494d000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000020000000000000000000000004066b6e7bfd761b579902e7e8d03f4feb9b9536e000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x681e68b9 requires this verifier for messages from endpoint 30109"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x681e68b9e70882d461f3b65e1cfe09e1f251494d"]
  is: "0xa6724f792002d5677a7bc370986e1b580b8773e7"
  at: 26700000
  says: "0xa6724f79 can change the verifiers of 0x681e68b9"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ff1d88e33770d7d649d11e57931b70de88773425000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000020000000000000000000000004066b6e7bfd761b579902e7e8d03f4feb9b9536e000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xff1d88e3 requires this verifier for messages from endpoint 30109"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xff1d88e33770d7d649d11e57931b70de88773425"]
  is: "0x02f9d861446ffce632e7553f3eebf66e3c85667d"
  at: 26700000
  says: "0x02f9d861 can change the verifiers of 0xff1d88e3"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000302275e3dbaa05917516d7138f2f900a71dd623d000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000020000000000000000000000004066b6e7bfd761b579902e7e8d03f4feb9b9536e000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x302275e3 requires this verifier for messages from endpoint 30109"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x302275e3dbaa05917516d7138f2f900a71dd623d"]
  is: "0xa6724f792002d5677a7bc370986e1b580b8773e7"
  at: 26700000
  says: "0xa6724f79 can change the verifiers of 0x302275e3"
  for: [justification, action, notes]
- id: declared-name
  source: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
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
  note: "tools/verify_card.py, another model, from --prepare: MultiSig.sol:94-108 requires quorum*65 bytes of ecrecover signatures from committee members; DVN.sol:104 setSigner is onlySelf and rotates ECDSA addresses; no other path or duplicate found."
  claims: "fab0ccb7fbc799ab442aa2723c41e5edaa68d9170ae097875c3156d289537d83"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "218f040aa5afe70676f3af9efef19eaed3751d8a49bd1c7014791004bd880c35"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their two owners would each have to switch verifiers."
  claims: "4505598f1871cc368eb54598326308a388ef9e41f28446c6f64019969e25122e"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts hold at 26,700,000; three applications and their two owners are now each checked (uses-3, owner-3); MEDIUM stands: two owners must switch verifiers."
  claims: "d6f6c70a58a01997c286905b5b7e2fa52a9310dabef1f96ab77502f83d83715f"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team emptied: only the project line and one History line differ from main, no check names a team, and every check re-ran ok at block 26,700,000."
  claims: "bbb4c5a1f189ec8b650621a1aadcde9ab146dcda3e22e615ba75875393a2cf13"
related: []
---

## What happens

This DVN accepts a call only if a quorum of 65-byte ECDSA signatures recovers to addresses in its signer set. A quantum attacker who recovers enough signer keys can forge that quorum and have the DVN verify fabricated cross-chain messages for OApps that require it.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e#code) requires exactly quorum × 65 bytes of signatures.
- [verifySignatures](https://etherscan.io/address/0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e#code) recovers each signer with ECDSA and rejects any not in the committee.
- [setSigner](https://etherscan.io/address/0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e#code) swaps signers by address, so a rotation still uses ECDSA keys.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (MultiSig.sol lines 93-112) requires _signatures.length == quorum * 65 (line 94), prefixes the hash as an Ethereum signed message (line 98), then for each 65-byte slice calls ECDSA.tryRecover (line 104, ecrecover at ECDSA.sol line 139), demands ascending signer order (line 107) and committee membership via isSigner (line 108). DVN.execute uses this check before making the target call, in practice ReceiveUln302.verify; once all of an OApp's required DVNs verify, the payload can be committed to EndpointV2 and executed by lzReceive, releasing or minting funds. setSigner (DVN.sol line 104) is onlySelf and only rotates to other ECDSA addresses. At the block this DVN holds no priced asset (value.usd 0; the scaffold read ETH and priced tokens only, and one unpriced token was 1 HEX, dust); funds at risk sit in the OApps that require it. Its own tokens and ETH can be swept by an ADMIN_ROLE holder through withdrawToken (Worker.sol line 127); that is the operator's fee balance, not user deposits. The fix is a new post-quantum DVN that OApps point to.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: The DVN holds no material balance of its own at the block (ETH 0, 1 HEX read); no exit of user deposits exists in it.
- Ruled out: Not upgradeable; no proxy admin read.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 three applications with two owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. The checks show all three applications and their two owners. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.
- Etherscan shows the source only as a Similar Match, so `code` is bytecode.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.

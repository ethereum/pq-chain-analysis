---
id: dvn-6c70db9c-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: 'Forged signatures help fake messages to one application; the owner can switch once a post-quantum one exists.'
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  name: DVN
  project: wyoming-stable-token
  code: bytecode
  code_url: https://etherscan.io/address/0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a#code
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
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature is recovered with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c3
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses the secp256k1 ecrecover precompile.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: Signer changes are onlySelf, gated by the multisig.
  for:
  - action
  - evidence-3
  - justification
- id: v-len
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Exactly quorum 65-byte signatures are required.
  for:
  - what
- id: v-member
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Each recovered signer must be in the committee.
  for:
  - evidence-1
  - what
- id: x-exec
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: contracts/uln/dvn/DVN.sol
  line: 210
  has: param.target.call(param.callData)
  says: An ADMIN_ROLE caller can make the DVN call any target with any data.
  for:
  - justification
  - notes
- id: x-fee
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: contracts/uln/dvn/DVN.sol
  line: 227
  has: function withdrawFeeFromUlnV2(address _lib, address payable _to, uint256 _amount) external onlyRole(ADMIN_ROLE)
  says: Only collected fees leave through withdrawFeeFromUlnV2, admin-gated.
  for:
  - justification
  - notes
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000017f2bf4eeb0591c25ac52a1e6385a25f4f445130000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000006c70db9ce65fa37499c1f1a150a6440fc9c7273a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  at: 26700000
  says: "application 0x17f2bf4e requires this verifier for messages from endpoint 30106"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x17f2bf4eeb0591c25ac52a1e6385a25f4f445130"]
  is: "0xda769654d7c66375420ed67135a711521c3bb296"
  at: 26700000
  says: "0xda769654 can change the verifiers of 0x17f2bf4e"
  for: [justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000017f2bf4eeb0591c25ac52a1e6385a25f4f445130000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xda769654d7c66375420ed67135a711521c3bb296"
  is: "0x"
  at: 26700000
  says: "that account can set another verifier with one call"
  for: [justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000017f2bf4eeb0591c25ac52a1e6385a25f4f445130000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  at: 26700000
  says: "the same call from another account is refused"
  for: [notes]
- id: declared-name
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: contracts/uln/dvn/DVN.sol
  line: 22
  has: contract DVN is
  says: the source Etherscan matches to this bytecode declares DVN
  for:
  - name
  - notes
- id: operator
  ref: "https://github.com/wyostable/frontier-stable-token/blob/6b76f4e06a1938b13ada4e2052ce8a0cf4467abf/consts/wire.ts#L39"
  says: "the Wyoming stable token's own repository lists this verifier as Wyoming's"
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
  note: "tools/verify_card.py, another model, from --prepare: DVN.execute (DVN.sol:176-215) requires MultiSig.verifySignatures (MultiSig.sol:93-112), which ecrecovers each of quorum signatures and requires committee membership; setSigner is onlySelf (line 104)."
  claims: "c8ac1802158fa51d692dcd8b609ab917b21c8e86e297c3b9305b242f172da3bf"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "cec9edf414eb6e5dc30195a36c2e8c5a4120285996cbaafea0c1fac5acb20104"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: the one owner can switch verifiers with one call."
  claims: "f39d38fe2ae474a266b79a0f4ca1f492097e09fe031ba1aee1d6112e1072ea6a"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: one app, one owner, one setting (switch passes, other account refused) that can only name another DVN; none checks post-quantum signatures today"
  claims: "1ca8250d9b7944a212d6ee6275cb1c39c0d7473a82cadfd018dd4cf3b4e51b20"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Header-facts line now names 26,700,000; family hash, 68-copy list, as_of and 0 ETH hold there; all checks and header facts ok; MEDIUM follows (no PQ verifier to switch to yet, 2026-12-26 ruling)."
  claims: "18b85a1d76ce309337e40053f342d6a8d4b660ccc01adc6e335458b4406a3452"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: project wyoming-stable-token: wyostable/frontier-stable-token consts/wire.ts at 6b76f4e lists 0x6c70db9c under WYOMING for Ethereum (line 39); only team, check and History differ."
  claims: "c06d26910a9338dfdc898c9647d2dcbc82c7039dab201805d5c3d7e4b0fe5631"
related: []
---

## What happens

This DVN accepts a call only with a quorum of ECDSA signatures from its signer set. A quantum attacker who recovers enough signer keys can forge that quorum and have the DVN verify fabricated cross-chain messages for OApps that require it.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a#code) recovers each 65-byte signature with ECDSA and requires the signer to be in the committee.
- [tryRecover](https://etherscan.io/address/0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a#code) relies on the ecrecover precompile (secp256k1).
- [setSigner](https://etherscan.io/address/0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a#code) rotates signers through the same multisig, so replacements are again ECDSA addresses.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (lines 93-112) requires _signatures.length == quorum*65 (line 94). It takes the EIP-191 digest (line 98) and, for each slice, calls ECDSA.tryRecover (line 104), which uses ecrecover (ECDSA.sol line 139). It requires ascending signer order (line 107) and committee membership (line 108). Per kev's finding, DVN.execute checks this before calling ReceiveUln302.verify. Once all required DVNs have verified, the payload commits to EndpointV2 and the OApp's lzReceive releases funds. setSigner is onlySelf (DVN.sol line 104), so signer rotation goes through the same ECDSA quorum.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: Not upgradeable per registry record
- Holdings: no ETH at the block (eth_getBalance 0); the explorer lists no tokens now; no token balance was read. The DVN is not a pool of user deposits: it verifies messages, and OApp funds sit in OApps.
- Exits: execute (line 176, ADMIN_ROLE) can call any target with any data (line 210), so an admin could move anything the DVN held; withdrawFeeFromUlnV2 (line 227, ADMIN_ROLE) moves only collected fees. Neither releases OApp funds. The fix is a new DVN the OApps point their configs at.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 one application with one owner name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.
- Etherscan shows the source only as a Similar Match, so `code` is bytecode.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. MEDIUM to LOW: one owner can do it with one setting.
- 2026-12-26: LOW to MEDIUM: no post-quantum verifier exists yet to switch to (the owner on LayerZero, 2026-12-26, #209).
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code.

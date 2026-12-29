---
id: dvn-55483369-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged with two others, it releases $5.2 million; Mantle and a second owner would each have to switch."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x554833698ae0fb22ecc90b01222903fd62ca4b47'
  name: DVN
  project: mantle
  code: verified
  code_url: https://etherscan.io/address/0x554833698ae0fb22ecc90b01222903fd62ca4b47#code
  copies: 68
  family: '0xd0ea859fedd3f99f736b36d9dd4e2c59a9297182bb2a5c66cd627f537fa9e99b'
  upgradeable: 'no'
value:
  usd: 5215525
  whose: users
  basis: escrow
activity:
  txs_90d: 96
impact: funds-loss
action: "Deploy a verifier that checks post-quantum signatures, and ask the applications that use this one to switch to it."
evidence_level: executed
checks:
- id: c1
  source: '0x554833698ae0fb22ecc90b01222903fd62ca4b47'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifySignatures recovers each signer with ECDSA.tryRecover.
  for: [action, evidence-1, justification, what]
- id: c3
  source: '0x554833698ae0fb22ecc90b01222903fd62ca4b47'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the ecrecover precompile.
  for: [action, evidence-1, justification, what]
- id: c4
  source: '0x554833698ae0fb22ecc90b01222903fd62ca4b47'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is callable only by the DVN itself.
  for: [notes, justification]
- id: vs-len
  source: '0x554833698ae0fb22ecc90b01222903fd62ca4b47'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Signatures must number exactly quorum times 65 bytes.
  for: [what]
- id: is-signer
  source: '0x554833698ae0fb22ecc90b01222903fd62ca4b47'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Each recovered address must be in the signer committee.
  for: [evidence-1, what]
- id: exec-call
  source: '0x554833698ae0fb22ecc90b01222903fd62ca4b47'
  file: contracts/uln/dvn/DVN.sol
  line: 210
  has: param.target.call(param.callData);
  says: execute makes an arbitrary call from the DVN, restricted to ADMIN_ROLE holders.
  for: [notes]
- id: fee-withdraw
  source: '0x554833698ae0fb22ecc90b01222903fd62ca4b47'
  file: contracts/uln/dvn/DVN.sol
  line: 227
  has: function withdrawFeeFromUlnV2(address _lib, address payable _to, uint256 _amount) external onlyRole(ADMIN_ROLE)
  says: Admins can withdraw collected fees from a LayerZero V2 ULN library.
  for: [notes]
- id: "quorum"
  call: "0x554833698ae0fb22ecc90b01222903fd62ca4b47"
  fn: "quorum()(uint64)"
  is: 2
  says: "2 signatures are enough"
  for: [what, evidence-1, justification, notes]
- id: "size"
  call: "0x554833698ae0fb22ecc90b01222903fd62ca4b47"
  fn: "signerSize()(uint64)"
  is: 2
  says: "the signer list has 2 addresses"
  for: [what, notes]
- id: "config-4f24-30181"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004f24535e67ebbdb274a1a7aa3e33339e05f0e46d00000000000000000000000000000000000000000000000000000000000075e5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000554833698ae0fb22ecc90b01222903fd62ca4b47000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000bb9a16db6fba266960fa95840af6801fe9db82fc0000000000000000000000000000000000000000000000000000000000000000"
  says: "Mantle's mETH adapter, endpoint 30181: 3 verifiers required, this one among them; 0 of 0 optional"
  for: [what, justification, notes, whose, evidence-2]
- id: "held-4f24"
  call: "0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4f24535e67ebbdb274a1a7aa3e33339e05f0e46d"]
  is: 3026462299000000000000
  says: "Mantle's mETH adapter holds 3,026.46 mETH"
  for: [what, justification, notes, whose, evidence-2]
- id: "release-4f24"
  call: "0x4f24535e67ebbdb274a1a7aa3e33339e05f0e46d"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000075e50000000000000000000000004f24535e67ebbdb274a1a7aa3e33339e05f0e46d000000000000000000000000000000000000000000000000000000e8d4a51000070707070707070707070707070707070707070707070707070707070707070700000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000028000000000000000000000000111111111111111111111111111111111111111100000000b464265b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "one delivered message from endpoint 30181 pays its whole balance to an account it names"
  for: [what, justification, notes, whose, evidence-2]
- id: "delegate-4f24"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x4f24535e67ebbdb274a1a7aa3e33339e05f0e46d"]
  is: "0x849738999ba1f3d995d28bdb35efa2e47b4c8203"
  says: "the account that can change the settings of Mantle's mETH adapter"
  for: [justification, action, notes]
- id: "drop-4f24"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004f24535e67ebbdb274a1a7aa3e33339e05f0e46d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012c000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000bb9a16db6fba266960fa95840af6801fe9db82fc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x849738999ba1f3d995d28bdb35efa2e47b4c8203"
  is: "0x"
  says: "that account can set a configuration without this verifier"
  for: [justification, action, notes]
- id: "drop-other-4f24"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004f24535e67ebbdb274a1a7aa3e33339e05f0e46d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012c000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000bb9a16db6fba266960fa95840af6801fe9db82fc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  says: "the same call from another account is refused"
  for: [justification, action, notes]
- id: "config-tcook"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d923ac04ebc49b6956c70a911e7cb7fdedca13c400000000000000000000000000000000000000000000000000000000000075e5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000554833698ae0fb22ecc90b01222903fd62ca4b47000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the TCOOK adapter, endpoint 30181: this verifier is required"
  for: [justification, notes]
- id: "owner-tcook"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xd923ac04ebc49b6956c70a911e7cb7fdedca13c4"]
  is: "0xa90ffa2a35319fe802e7fc76c856ca4de5c2e8be"
  says: "the account that controls the settings of the TCOOK adapter"
  for: [justification, notes]
- id: "held-cook"
  call: "0x9f0c013016e8656bc256f948cd4b79ab25c7b94d"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc14459931cf666dccad582d63288aefb9f0bdca9"]
  is: 4066561352352224000000000000
  says: "the COOK adapter holds 4.07 billion COOK"
  for: [notes]
- id: "config-cook"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c14459931cf666dccad582d63288aefb9f0bdca900000000000000000000000000000000000000000000000000000000000075e5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000554833698ae0fb22ecc90b01222903fd62ca4b47000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the COOK adapter, endpoint 30181: this verifier is required"
  for: [justification, notes]
- id: "owner-cook"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xc14459931cf666dccad582d63288aefb9f0bdca9"]
  is: "0x849738999ba1f3d995d28bdb35efa2e47b4c8203"
  says: "the account that controls the settings of the COOK adapter"
  for: [justification, notes]
- id: operator
  ref: "https://github.com/mantlenetworkio/mantle-token-contracts/blob/7f9426121bd4edd94a87ac53b55ec4681fc0bb1d/scripts/foundry/oft.config.mainnet.toml#L73"
  says: "Mantle's own repository names this verifier as Mantle's"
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
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures (MultiSig.sol:104,108) uses ecrecover quorum; DVN.execute (DVN.sol:176-210) and quorumChangeAdmin (137-159) gate on it; setSigner is onlySelf (104); no pause or closing guard."
  claims: "30c31bc0f2731f81ac2daddd512795517603589af3c4d76878ebd11f74210ac7"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "f431c280b41dfe8877c309214b6066f93a23d07e96aa883bc9da33443033ba60"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: the applications that require it hold $5,215,525, read at the block, and a delivered message pays out. The settings and the switch by the owner re-ran at block 26,700,000."
  claims: "a3078e32b97717a52f8d9bfd5e05306a757d89a4324f16571e9bcc1a1bb36b27"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the team, its check and History differ from main: Mantle's token repository (oft.config.mainnet.toml:73, pinned) pairs 0x5548..4b47 with the name mantle; every check passes at the block"
  claims: "b4dcad54f84ff008a93f4e04f103f5d6558f9357ebecbbeabd1adc1d1b7dc92e"
related: []
---

## What happens

This LayerZero verifier approves a message when both of its ECDSA signers sign. Mantle's mETH adapter, which holds $5.2 million, requires it. A quantum attacker who forges it with two other verifiers can fake the messages that take these funds.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x554833698ae0fb22ecc90b01222903fd62ca4b47#code) recovers each signer with ECDSA; 2 signatures are enough.
- [Mantle's mETH adapter](https://etherscan.io/address/0x4f24535e67ebbdb274a1a7aa3e33339e05f0e46d) holds 3,026 mETH ($5.2 million) and pays it out on a message that this verifier and two others approve.

## Reviewer notes

### Mechanism

DVN.execute (ADMIN_ROLE, DVN.sol line 176) checks MultiSig.verifySignatures: exactly quorum x 65 bytes (line 94), each slice recovered with ECDSA.tryRecover (line 104), signers ascending and in the stored set (108). It then makes the signed call, in practice ReceiveUln302.verify. setSigner is onlySelf and takes an address, so new signers are ECDSA keys too. Quorum 2 of 2.

Forged together with it: LayerZero Labs (0x589dedbd) and the 2-of-2 verifier 0xbb9a16db.

Mantle's account 0x84973899 also requires it for tokens that tools/tokens.json has no price for, so value.usd leaves them out; its COOK adapter 0xc1445993 alone holds 4.07 billion COOK.

Rated MEDIUM (exposure rubric, step 3; #5229): Mantle's account and the owner of the TCOOK adapter (0xd923ac04, owner 0xa90ffa2a) would each have to switch.

### Checks

- State at block 26,700,000. Not a proxy; the verifier holds no ETH.
- Applications read: every one with its own LayerZero settings or a delivered message that holds $1,000 or more in priced tokens; settings of every connected chain.
- value.usd: what the one application that requires this verifier holds, at the prices of tools/tokens.json.
- txs_90d: distinct transactions in XATU traces, blocks 26,052,000 to 26,700,000.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: corrected for issue #5278: value from $0 held to what the applications that require it can release, with the verifiers forged with it. Rating unchanged.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code.

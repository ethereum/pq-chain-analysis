---
id: dvn-c9ca319f-dvn-ecdsa-signers
format: 2
title: BitGo LayerZero DVN accepts ECDSA signer quorums a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged with two others, it releases $37 million; the owner of the WBTC adapter and other users would have to switch."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  name: DVN
  project: layerzero
  code: verified
  code_url: https://etherscan.io/address/0xc9ca319f6da263910fd9b037ec3d817a814ef3d8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 37318528
  whose: users
  basis: escrow
activity:
  txs_90d: 4770
impact: funds-loss
action: "Deploy a verifier that checks post-quantum signatures, and ask the applications that use this one to switch to it."
evidence_level: executed
checks:
- id: c1
  source: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature is recovered with ECDSA.tryRecover.
  for: [action, evidence-1, justification, what]
- id: c3
  source: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses the ecrecover precompile (secp256k1).
  for: [justification, what]
- id: c4
  source: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: 'setSigner is onlySelf: signers rotate to other addresses via the same quorum.'
  for: [action, notes, justification]
- id: vs-len
  source: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Signature bytes must equal quorum times 65.
  for: [evidence-1, what]
- id: in-set
  source: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: A recovered signer must be in the signer set.
  for: [evidence-1, what]
- id: "quorum"
  call: "0xc9ca319f6da263910fd9b037ec3d817a814ef3d8"
  fn: "quorum()(uint64)"
  is: 3
  says: "3 signatures are enough"
  for: [what, evidence-1, justification, notes]
- id: "size"
  call: "0xc9ca319f6da263910fd9b037ec3d817a814ef3d8"
  fn: "signerSize()(uint64)"
  is: 3
  says: "the signer list has 3 addresses"
  for: [what, notes]
- id: "config-0555-30102"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000555e30da8f98308edb960aa94c0db47230d2b9c0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d80000000000000000000000000000000000000000000000000000000000000000"
  says: "the WBTC adapter, endpoint 30102: 3 verifiers required, this one among them; 0 of 0 optional"
  for: [what, justification, notes, whose, evidence-2]
- id: "held-0555"
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0555e30da8f98308edb960aa94c0db47230d2b9c"]
  is: 77413562043
  says: "the WBTC adapter holds 774.14 WBTC"
  for: [what, justification, notes, whose, evidence-2]
- id: "release-0555"
  call: "0x0555e30da8f98308edb960aa94c0db47230d2b9c"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000075960000000000000000000000000555e30da8f98308edb960aa94c0db47230d2b9c000000000000000000000000000000000000000000000000000000e8d4a51000070707070707070707070707070707070707070707070707070707070707070700000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000028000000000000000000000000111111111111111111111111111111111111111100000012063536bb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "one delivered message from endpoint 30102 pays its whole balance to an account it names"
  for: [what, justification, notes, whose, evidence-2]
- id: "delegate-0555"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x0555e30da8f98308edb960aa94c0db47230d2b9c"]
  is: "0x4250d9f2916a729b4f16b4b4856cc9f6b0aefb1f"
  says: "the account that can change the settings of the WBTC adapter"
  for: [justification, action, notes]
- id: "drop-0555"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000555e30da8f98308edb960aa94c0db47230d2b9c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4250d9f2916a729b4f16b4b4856cc9f6b0aefb1f"
  is: "0x"
  says: "that account can set a configuration without this verifier"
  for: [justification, action, notes]
- id: "drop-other-0555"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000555e30da8f98308edb960aa94c0db47230d2b9c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  says: "the same call from another account is refused"
  for: [justification, action, notes]
- id: "config-argt"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005eaa8760c3290eb78a2be5e33b6696be42e47dd9000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "the ARGt token, endpoint 30110: this verifier is required"
  for: [justification, notes]
- id: "owner-argt"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9"]
  is: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  says: "the account that controls the settings of the ARGt token"
  for: [justification, notes]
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
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "b0af6f696878fab66cfd1b4fde05a8d6ec985142230bac42beafe4f5b448ba25"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: the applications that require it hold $37,318,528, read at the block, and a delivered message pays out. The settings and the switch by the owner re-ran at block 26,700,000."
  claims: "51693141443c6d76ce4eca4eb9d00b75a70de131568c661d474bb14d37d3d2f1"
related: []
---

## What happens

This LayerZero verifier approves a message when all three of its ECDSA signers sign. The WBTC adapter, which holds $37 million, requires it. A quantum attacker who forges it with two other verifiers can fake the messages that take these funds.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xc9ca319f6da263910fd9b037ec3d817a814ef3d8#code) recovers each signer with ECDSA; 3 signatures are enough.
- [The WBTC adapter](https://etherscan.io/address/0x0555e30da8f98308edb960aa94c0db47230d2b9c) holds 774 WBTC and pays it out on a message that this verifier, LayerZero Labs and Twinstake approve.

## Reviewer notes

### Mechanism

DVN.execute (ADMIN_ROLE, DVN.sol line 176) checks MultiSig.verifySignatures: exactly quorum x 65 bytes (line 94), each slice recovered with ECDSA.tryRecover (line 104), signers ascending and in the stored set (108). It then makes the signed call, in practice ReceiveUln302.verify. setSigner is onlySelf and takes an address, so new signers are ECDSA keys too. Quorum 3 of 3.

Forged together with it: LayerZero Labs (0x589dedbd) and Twinstake (0xa59ba433), on every one of the adapter's 21 routes.

Rated MEDIUM (exposure rubric, step 3; #5229): the owner of the WBTC adapter (0x4250d9f2) and others would each have to switch. ARGt (0x5eaa8760, owner 0x1c1f3cd3), a token with no price, requires it too.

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

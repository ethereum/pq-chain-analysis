---
id: dvn-e2e558c8-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged with others, it helps release Stargate's pools; Stargate and other independent owners would have to switch."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0xe2e558c85e00b4d7529433c1cc78ab678cf62538'
  name:
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0xe2e558c85e00b4d7529433c1cc78ab678cf62538#code
  copies: 68
  family: '0xd0ea859fedd3f99f736b36d9dd4e2c59a9297182bb2a5c66cd627f537fa9e99b'
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 2242
impact: funds-loss
action: "Deploy a verifier that checks post-quantum signatures, and ask the applications that use this one to switch to it."
evidence_level: executed
checks:
- id: c1
  source: '0x5d93bb673d001498e515617ade09904d71929334'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature is recovered with ECDSA.tryRecover
  for: [action, evidence-1, justification, what]
- id: c2
  source: '0x5d93bb673d001498e515617ade09904d71929334'
  file: contracts/uln/dvn/MultiSig.sol
  line: 106
  has: if (error != ECDSA.RecoverError.NoError) return (false, Errors.SignatureError);
  says: Signature passes if ECDSA recovery succeeds
  for: [what]
- id: c3
  source: '0x5d93bb673d001498e515617ade09904d71929334'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses the ecrecover precompile
  for: [evidence-1, justification, what]
- id: c4
  source: '0x5d93bb673d001498e515617ade09904d71929334'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: Signers change only via self-call setSigner
  for: [notes]
- id: v108
  source: '0x5d93bb673d001498e515617ade09904d71929334'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Recovered signer must be in the committee set
  for: [evidence-1, what]
- id: "same-code"
  code: "0xe2e558c85e00b4d7529433c1cc78ab678cf62538"
  is: contract
  bytes: 20004
  says: "the verifier runs 20,004 bytes, the same length and hash as 0x5d93bb67, whose source is verified"
  for: [what, evidence-1, justification, notes]
- id: "quorum"
  call: "0xe2e558c85e00b4d7529433c1cc78ab678cf62538"
  fn: "quorum()(uint64)"
  is: 1
  says: "one signature is enough"
  for: [what, evidence-1, justification, notes]
- id: "size"
  call: "0xe2e558c85e00b4d7529433c1cc78ab678cf62538"
  fn: "signerSize()(uint64)"
  is: 1
  says: "the signer list has 1 address"
  for: [what, notes]
- id: "config-6d66-30362"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006d6620efa72948c5f68a3c8646d58c00d3f4a980000000000000000000000000000000000000000000000000000000000000769a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000040000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000e2e558c85e00b4d7529433c1cc78ab678cf62538000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c"
  says: "Stargate's TokenMessaging, endpoint 30362: this verifier is one of 4 optional ones, 2 needed"
  for: [what, notes, whose, evidence-2]
- id: "delegate-6d66"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x6d6620efa72948c5f68a3c8646d58c00d3f4a980"]
  is: "0xbe634b030feaab661300667eaf82510a3a025413"
  says: "the account that can change the settings of Stargate's TokenMessaging"
  for: [justification, action, notes]
- id: "drop-6d66"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006d6620efa72948c5f68a3c8646d58c00d3f4a980000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000769a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000030000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c"
  from: "0xbe634b030feaab661300667eaf82510a3a025413"
  is: "0x"
  says: "that account can set a configuration without this verifier"
  for: [justification, action, notes]
- id: "drop-other-6d66"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006d6620efa72948c5f68a3c8646d58c00d3f4a980000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000769a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000030000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  says: "the same call from another account is refused"
  for: [justification, action, notes]
- id: "config-wbera"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004571ce79888396dee7a9733fdc11c310924e6231000000000000000000000000000000000000000000000000000000000000769a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000040000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000db979d0a36af0525afa60fc265b1525505c55d79000000000000000000000000e2e558c85e00b4d7529433c1cc78ab678cf62538000000000000000000000000f4064220871e3b94ca6ab3b0cee8e29178bf47de0000000000000000000000000000000000000000000000000000000000000000"
  says: "the WBERA token, endpoint 30362: this verifier is required"
  for: [what, evidence-3, justification, notes]
- id: "owner-wbera"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x4571ce79888396dee7a9733fdc11c310924e6231"]
  is: "0xf273a56e4512545d6b70f243acc89c65f044580c"
  says: "the account that controls the settings of the WBERA token"
  for: [what, evidence-3, justification, notes]
- id: "supply-wbera"
  call: "0x4571ce79888396dee7a9733fdc11c310924e6231"
  fn: "totalSupply()(uint256)"
  is: 250000000000000000
  says: "0.25 WBERA exist on Ethereum"
  for: [evidence-3, notes]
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
  claims: "555bf9f9dd6609a0be979e0a31b3e544c5d913dee3d29b47955d256602c063f8"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: Stargate counts it as one of four optional verifiers from Berachain; only WBERA requires it. The settings and the switch by the owner re-ran at block 26,700,000."
  claims: "412e18b8bfcc20e9345a958313d9f8e318e0da2571299af828f219ab041760a5"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team emptied: only the project line and one History line differ from main, no check names a team, and every check re-ran ok at block 26,700,000."
  claims: "7f93257dc156395bda3cbf5d50ce1a1f523beded9c3a0f960c4d1b174081ba18"
related: []
---

## What happens

This LayerZero verifier approves a message on one ECDSA signature. Stargate lists it as an optional verifier for messages from Berachain, and the WBERA token requires it. A quantum attacker who forges it with the other verifiers those need can fake messages from Berachain.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x5d93bb673d001498e515617ade09904d71929334#code) recovers each signer with ECDSA; one signature is enough.
- [Stargate](https://etherscan.io/address/0x6d6620efa72948c5f68a3c8646d58c00d3f4a980), whose pools hold $45 million, lists it as an optional verifier for messages from Berachain.
- [The WBERA token](https://etherscan.io/address/0x4571ce79888396dee7a9733fdc11c310924e6231) on Ethereum requires it, with three others, to mint; its supply is 0.25 WBERA.

## Reviewer notes

### Mechanism

DVN.execute (ADMIN_ROLE, DVN.sol line 176) checks MultiSig.verifySignatures: exactly quorum x 65 bytes (line 94), each slice recovered with ECDSA.tryRecover (line 104), signers ascending and in the stored set (108). It then makes the signed call, in practice ReceiveUln302.verify. setSigner is onlySelf and takes an address, so new signers are ECDSA keys too. Quorum 1 of 1.

Stargate's route from Berachain (endpoint 30362) needs LayerZero Labs (0x589dedbd) and two of four optional verifiers: this one, the USDT0 verifier, Twinstake and Canary Sponsored. The money can also be taken without this one, so value.usd doesn't count it.

The WBERA token (0x4571ce79, owner 0xf273a56e) is the only application found that requires it.

Rated MEDIUM (exposure rubric, step 3; #5229): Stargate's owner (0xbe634b03) and the owner of WBERA would each have to switch.

### Checks

- State at block 26,700,000. Not a proxy; the verifier holds no ETH.
- Source: verified only at 0x5d93bb67 (Etherscan Similar Match). Both runtimes have the same keccak256, 0xd0ea859f..., read at the block, so the source checks read that address.
- Applications read: every one with its own LayerZero settings or a delivered message that holds $1,000 or more in priced tokens; settings of every connected chain.
- value.usd is 0: no application that requires this verifier holds a priced token. Money behind an optional verifier isn't counted (#5267).
- txs_90d: distinct transactions in XATU traces, blocks 26,052,000 to 26,700,000.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: corrected for issue #5278: value from $0 held to what the applications that require it can release, with the verifiers forged with it. Rating unchanged.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.

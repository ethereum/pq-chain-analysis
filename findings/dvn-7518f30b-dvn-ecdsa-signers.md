---
id: dvn-7518f30b-dvn-ecdsa-signers
format: 2
title: Superform's LayerZero DVN trusts ECDSA signers a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to four applications; their four owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7518f30bd5867b5fa86702556245dead173afe46'
  name: DVN
  project: superform
  code: verified
  code_url: https://etherscan.io/address/0x7518f30bd5867b5fa86702556245dead173afe46#code
  copies: 11
  family: '0x7f3322c27435e1b60bd551276e6e8b868108344fe29a8a5427057f822c203f9a'
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 159
impact: funds-loss
action: "Have each application switch to a verifier that checks post-quantum signatures, as soon as one exists."
evidence_level: source
checks:
- id: c1
  source: '0x7518f30bd5867b5fa86702556245dead173afe46'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifySignatures recovers each signature with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x7518f30bd5867b5fa86702556245dead173afe46'
  file: contracts/uln/dvn/MultiSig.sol
  line: 93
  has: if (error != ECDSA.RecoverError.NoError) return (false, Errors.SignatureError);
  says: A recovery error rejects the signature set.
  for:
  - what
- id: c3
  source: '0x7518f30bd5867b5fa86702556245dead173afe46'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the ecrecover precompile.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x7518f30bd5867b5fa86702556245dead173afe46'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is restricted to the contract itself.
  for:
  - evidence-3
  - justification
- id: q1
  source: '0x7518f30bd5867b5fa86702556245dead173afe46'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 82
  says: Signature count must equal the quorum.
  for:
  - what
- id: q2
  source: '0x7518f30bd5867b5fa86702556245dead173afe46'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!signers[currentSigner]) return (false, Errors.SignerNotInCommittee);
  line: 95
  says: Each recovered address must be an active signer.
  for:
  - evidence-1
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7518f30bd5867b5fa86702556245dead173afe46'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000002a14460fee6f73b408c6acf627190614dac97df00000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000007518f30bd5867b5fa86702556245dead173afe460000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x2a14460f requires this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x2a14460fee6f73b408c6acf627190614dac97df0"]
  is: "0xd26b38a64c812403fd3f87717624c80852cd6d61"
  at: 26700000
  says: "0xd26b38a6 can change the verifiers of 0x2a14460f"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000722ff7c0665f4b1823c9c4cfcdf73a43de5865bd0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000007518f30bd5867b5fa86702556245dead173afe46000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x722ff7c0 requires this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x722ff7c0665f4b1823c9c4cfcdf73a43de5865bd"]
  is: "0x89226a5fd572f380991bb17c20c96ba91f98ad2e"
  at: 26700000
  says: "0x89226a5f can change the verifiers of 0x722ff7c0"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e6230c71535eed57059f821965aab38a01497bef00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000007518f30bd5867b5fa86702556245dead173afe460000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xe6230c71 requires this verifier for messages from endpoint 30184"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xe6230c71535eed57059f821965aab38a01497bef"]
  is: "0x6e3dadcaf328ebb58753e89a3e589f5c5e988df8"
  at: 26700000
  says: "0x6e3dadca can change the verifiers of 0xe6230c71"
  for: [justification, action, notes]
- id: operator
  ref: "https://github.com/superform-xyz/v2-periphery/blob/078a99343e454d1964299dc9fbc46b4eb937399d/script/UpdateDVNsETHBase.s.sol#L26"
  says: "Superform's own repository names this verifier as Superform's"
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
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "f92da731cde638873229b08c031e30d2d1b2eadbd04cfbc8151b3bcebf5ffa89"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their four owners would each have to switch verifiers."
  claims: "860456d7ef50e248a6942fc539aa301c8259c2f7aedcdc9cbdabbc6010b3c3d4"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the team, its check and History differ from main: Superform's repository (UpdateDVNsETHBase.s.sol:26, pinned) names 0x7518..fe46 DVN_SUPERFORM; every check passes at the block"
  claims: "567b50d317e4dc9c9ba8aa677cb455cd1fa3baebd9c23343b0f2b9c47f7b9f14"
related: []
---

## What happens

This DVN executes calls such as message verification only when a quorum of signatures from its signer set recovers via ECDSA. A quantum attacker who derives the signer keys could forge that quorum and verify fake cross-chain messages for OApps that require this DVN.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x7518f30bd5867b5fa86702556245dead173afe46#code) recovers each 65-byte signature with ECDSA.tryRecover and checks it against the signer set.
- [tryRecover](https://etherscan.io/address/0x7518f30bd5867b5fa86702556245dead173afe46#code) relies on the ecrecover precompile (secp256k1).
- [setSigner](https://etherscan.io/address/0x7518f30bd5867b5fa86702556245dead173afe46#code) is callable only by the contract itself and rotates to other ECDSA signer addresses.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (lines 81-99) requires _signatures.length == quorum*65 (line 82), prefixes the hash with the Ethereum signed-message header (line 86), then for each 65-byte slice calls ECDSA.tryRecover (line 91), which calls ecrecover (ECDSA.sol line 139); it requires no error (line 93), strictly ascending signers (line 94) and membership in signers (line 95). DVN.execute uses this check before making the call, in practice ReceiveUln302.verify; once all of an OApp's required DVNs verify, the payload can be committed to EndpointV2 and executed by lzReceive. setSigner (DVN.sol line 99) is onlySelf, so signers rotate only to other ECDSA addresses. Kev's census reads this Superform DVN's quorum as 1 of 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The DVN holds no funds itself; funds at risk sit in OApps that require it.
- Ruled out: No proxy: the code is not upgradeable.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 four applications with four owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. The checks show 0xd26b38a6, 0x89226a5f, 0x6e3dadca. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code.

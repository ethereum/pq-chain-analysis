---
id: dvn-f34d1b07-dvn-ecdsa-signers
format: 2
title: LayerZero DVN trusts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to two applications; their two owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  name: DVN
  project:
  code: verified
  code_url: https://etherscan.io/address/0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb#code
  copies: 11
  family: '0x7f3322c27435e1b60bd551276e6e8b868108344fe29a8a5427057f822c203f9a'
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 89
impact: funds-loss
action: "Have each application switch to a verifier that checks post-quantum signatures, as soon as one exists."
evidence_level: source
checks:
- id: c1
  source: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature slice is recovered with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  file: contracts/uln/dvn/MultiSig.sol
  line: 93
  has: if (error != ECDSA.RecoverError.NoError) return (false, Errors.SignatureError);
  says: A recovery error rejects the signature set.
  for:
  - what
- id: c3
  source: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the ecrecover precompile (secp256k1).
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: Signers are changed only via onlySelf setSigner with an address.
  for:
  - evidence-3
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000099c9a1f29822cfb01512db5ab4981cd0487c2c40000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000f34d1b07c64c4f4d492ae3ddd0aab0658a2975eb000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x099c9a1f requires this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x099c9a1f29822cfb01512db5ab4981cd0487c2c4"]
  is: "0x43997c583ed206770754aa63cc4ef0d326720862"
  at: 26700000
  says: "0x43997c58 can change the verifiers of 0x099c9a1f"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000949530ee2024680ce2630683563b106b8bff0b010000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000f34d1b07c64c4f4d492ae3ddd0aab0658a2975eb000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x949530ee requires this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x949530ee2024680ce2630683563b106b8bff0b01"]
  is: "0x2b17547bff41a0f0530fbfd96b01d485fd655b7b"
  at: 26700000
  says: "0x2b17547b can change the verifiers of 0x949530ee"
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
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "5c65c2f5cf79dd1465a5e1e9dac8696bac47662551d5749d8bfeeae7ca971046"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their two owners would each have to switch verifiers."
  claims: "b81e006f9b432f82973e26a98f40f465db1e851ec775940f6a6f9333ebe22935"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the team and History differ from main: the team is emptied, since LayerZero wrote the code and no source names who runs it; every check passes at the block"
  claims: "48f8651a586006e288f7a905a89b37a8f1676a27f9c8c666a4830e85973f7ca3"
related: []
---

## What happens

This DVN acts only when a quorum of 65-byte signatures each recover via ECDSA to an active signer. A quantum attacker who derives the signer keys from public keys forges that quorum and has the DVN verify fabricated cross-chain messages. Signers can be rotated, but only to other ECDSA addresses.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb#code) recovers each signer with ECDSA.tryRecover.
- [tryRecover](https://etherscan.io/address/0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb#code) calls ecrecover on the secp256k1 signature.
- [setSigner](https://etherscan.io/address/0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb#code) changes signer addresses, which remain ECDSA keys.

## Reviewer notes

### Mechanism

DVN.execute hashes the target calls and checks MultiSig.verifySignatures(hash, signatures): length must equal quorum*65 (line 82), the hash is EIP-191 wrapped (line 86), each 65-byte slice goes through ECDSA.tryRecover (line 91), which calls ecrecover (ECDSA.sol line 139); errors fail (line 93), signers must ascend (line 94) and be active in signers (line 95). Once verified, the DVN's call (in practice ReceiveUln302.verify) is made, so forged signer keys let an attacker verify fabricated packets for any OApp requiring this DVN. setSigner (DVN.sol line 99) is onlySelf and only swaps ECDSA addresses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The DVN holds about $0 itself; funds at stake sit in the OApps that require it.
- Ruled out: No proxy or upgrade path read for this contract.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 two applications with two owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.

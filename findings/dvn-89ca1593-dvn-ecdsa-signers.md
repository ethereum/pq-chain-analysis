---
id: dvn-89ca1593-dvn-ecdsa-signers
format: 2
title: WBTC Canary LayerZero DVN trusts ECDSA signers a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to four applications; their two owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x89ca15937e1033af26fe4c5e976216e8c8179408'
  name: DVN
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0x89ca15937e1033af26fe4c5e976216e8c8179408#code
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
  source: '0x89ca15937e1033af26fe4c5e976216e8c8179408'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature slice is checked with ECDSA.tryRecover.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c3
  source: '0x89ca15937e1033af26fe4c5e976216e8c8179408'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x89ca15937e1033af26fe4c5e976216e8c8179408'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner can be called only by the contract itself.
  for:
  - action
  - evidence-3
  - justification
- id: v94
  source: '0x89ca15937e1033af26fe4c5e976216e8c8179408'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Signature bytes must equal quorum times 65.
  for:
  - evidence-1
  - what
- id: v108
  source: '0x89ca15937e1033af26fe4c5e976216e8c8179408'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: The recovered address must be in the signer set.
  for:
  - evidence-2
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89ca15937e1033af26fe4c5e976216e8c8179408'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e39d600fabda6c82dab02dea27c05223baac3baa0000000000000000000000000000000000000000000000000000000000007595"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000089ca15937e1033af26fe4c5e976216e8c81794080000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xe39d600f requires this verifier for messages from endpoint 30101"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xe39d600fabda6c82dab02dea27c05223baac3baa"]
  is: "0x39f86ecef62c5bce23428d6b7c7050d9ecb0e346"
  at: 26700000
  says: "0x39f86ece can change the verifiers of 0xe39d600f"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000073f1590eb02f2d1d2c876c4f3a61b80d7e1ff2f0000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000089ca15937e1033af26fe4c5e976216e8c8179408000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  at: 26700000
  says: "application 0x73f1590e counts this verifier for messages from endpoint 30110"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x73f1590eb02f2d1d2c876c4f3a61b80d7e1ff2f0"]
  is: "0x7d43d4fe8275552e9efb8361a4c6d17eb4c9ef03"
  at: 26700000
  says: "0x7d43d4fe can change the verifiers of 0x73f1590e"
  for: [justification, action, notes]
- id: declared-name
  source: '0x89ca15937e1033af26fe4c5e976216e8c8179408'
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
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "9f286fe1b03789ab4e9c4ce8beede3ed36e61b2f1103ccfe70d0657dbaca8f01"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their two owners would each have to switch verifiers."
  claims: "3ecab1ef1570f4e34d18af87dca94a898605b8cceadfc5de892f8330a0702413"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Header facts line now names 26,700,000; all 11 checks and header facts re-ran ok at that block. MEDIUM follows (four applications, two owners); only the dated History line names the old block."
  claims: "9a5901aa6ffc7ac866b5b442579c584f0346fe2772ece973d4b224a5fbefbf50"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team emptied: only the project line and one History line differ from main, no check names a team, and every check re-ran ok at block 26,700,000."
  claims: "c662402082be32f749960b67a58ab609c6c158c78fec7df7e3d12d3291192ef0"
related: []
---

## What happens

This LayerZero DVN accepts a call only with a quorum of secp256k1 signatures from its signer set, checked by ECDSA recovery. A quantum attacker who recovers the signer keys can forge that quorum and verify fabricated cross-chain packets for OApps that require this DVN.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x89ca15937e1033af26fe4c5e976216e8c8179408#code) requires exactly quorum × 65 bytes of signatures.
- [verifySignatures](https://etherscan.io/address/0x89ca15937e1033af26fe4c5e976216e8c8179408#code) recovers each signer with ECDSA and rejects addresses outside the committee.
- [setSigner](https://etherscan.io/address/0x89ca15937e1033af26fe4c5e976216e8c8179408#code) is onlySelf, so signers rotate only to other ECDSA-checked addresses.

## Reviewer notes

### Mechanism

DVN.execute (ADMIN_ROLE) hashes each target call and calls MultiSig.verifySignatures(hash, signatures). Line 94 requires signatures.length == quorum*65; line 98 wraps the hash as an Ethereum signed message; lines 101-110 loop over 65-byte slices, call ECDSA.tryRecover (line 104, reaching ecrecover at ECDSA.sol line 139), require ascending signer order (107) and committee membership (108). The call made is in practice ReceiveUln302.verify; once all required DVNs of an OApp verify, the payload can be committed to EndpointV2 and executed by lzReceive. quorumChangeAdmin grants ADMIN_ROLE on quorum signatures alone. setSigner (DVN.sol line 104) is onlySelf, so signer rotation stays within ECDSA.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: The DVN itself holds no funds; the funds sit in the OApps that require it.
- Ruled out: Not upgradeable: no proxy or upgrade function.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 four applications with two owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.
- Etherscan shows the source only as a Similar Match, so `code` is bytecode.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.

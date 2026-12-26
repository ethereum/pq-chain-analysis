---
id: dvn-c9ec2e72-dvn-ecdsa-signers
format: 2
title: "LayerZero DVN accepts a two-key ECDSA quorum a quantum attacker could forge"
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to four applications; their four owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc9ec2e72e8265868beccee5c8696c981898eedf0"
  name: "DVN"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc9ec2e72e8265868beccee5c8696c981898eedf0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have each application switch to a verifier that checks post-quantum signatures, as soon as one exists."
evidence_level: source
checks:
- id: "recover"
  source: "0xc9ec2e72e8265868beccee5c8696c981898eedf0"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "each signature is recovered with ECDSA"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "in"
  source: "0xc9ec2e72e8265868beccee5c8696c981898eedf0"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 108
  has: "if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);"
  says: "the signer must be in the committee"
  for:
  - what
  - evidence-1
- id: "q"
  source: "0xc9ec2e72e8265868beccee5c8696c981898eedf0"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 94
  has: "if (_signatures.length != uint256(quorum) * 65) {"
  says: "exactly a quorum of signatures is needed"
  for:
  - what
  - evidence-1
- id: "quorum"
  call: "0xc9ec2e72e8265868beccee5c8696c981898eedf0"
  fn: "quorum()(uint64)"
  is: 2
  says: "two signatures are needed"
  for:
  - what
  - evidence-1
  - justification
- id: "size"
  call: "0xc9ec2e72e8265868beccee5c8696c981898eedf0"
  fn: "signerSize()(uint256)"
  is: 2
  says: "it has two signers"
  for:
  - what
  - evidence-1
- id: "exec"
  source: "0xc9ec2e72e8265868beccee5c8696c981898eedf0"
  file: "contracts/uln/dvn/DVN.sol"
  line: 193
  has: "(bool sigsValid, ) = verifySignatures(hash, param.signatures);"
  says: "execute checks the quorum on each instruction"
  for:
  - what
  - notes
- id: "callout"
  source: "0xc9ec2e72e8265868beccee5c8696c981898eedf0"
  file: "contracts/uln/dvn/DVN.sol"
  line: 210
  has: "(bool success, bytes memory rtnData) = param.target.call(param.callData);"
  says: "then makes the call from the DVN"
  for:
  - what
  - notes
- id: "admin"
  source: "0xc9ec2e72e8265868beccee5c8696c981898eedf0"
  file: "contracts/uln/dvn/DVN.sol"
  line: 137
  has: "function quorumChangeAdmin(ExecuteParam calldata _param) external {"
  says: "the quorum alone can make an admin"
  for:
  - notes
- id: "rotate"
  source: "0xc9ec2e72e8265868beccee5c8696c981898eedf0"
  file: "contracts/uln/dvn/DVN.sol"
  line: 104
  has: "function setSigner(address _signer, bool _active) external onlySelf {"
  says: "signers change only by a call the DVN makes itself"
  for:
  - evidence-3
  - action
- id: "real-tx"
  tx: "0x699270a59f208f5a8552716f5e9daf4938423c9c1ea651fd3015d905162707cb"
  to: "0xc9ec2e72e8265868beccee5c8696c981898eedf0"
  ok: true
  says: "the DVN ran a verification in block 26,689,976"
  for:
  - evidence-2
- id: "whose"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc9ec2e72e8265868beccee5c8696c981898eedf0"]
  is: 0
  says: "the DVN holds no ETH at the block, so the money at stake is in the apps whose messages its quorum verifies"
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ec0e2abbf89b2ead30cf396d1e33cc2cf236ecc80000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000c9ec2e72e8265868beccee5c8696c981898eedf00000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xec0e2abb requires this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xec0e2abbf89b2ead30cf396d1e33cc2cf236ecc8"]
  is: "0xec0e2abbf89b2ead30cf396d1e33cc2cf236ecc8"
  at: 26700000
  says: "0xec0e2abb can change the verifiers of 0xec0e2abb"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006985884c4392d348587b19cb9eaaf157f13271cd0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000c9ec2e72e8265868beccee5c8696c981898eedf0000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x6985884c requires this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x6985884c4392d348587b19cb9eaaf157f13271cd"]
  is: "0xf2c6ebc0aad6e8024a2bd2623f97fea5d0ca8ef8"
  at: 26700000
  says: "0xf2c6ebc0 can change the verifiers of 0x6985884c"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ec0bfbc759810fa1b45cb8b49c759382dc32a91400000000000000000000000000000000000000000000000000000000000080ea"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000c9ec2e72e8265868beccee5c8696c981898eedf00000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xec0bfbc7 requires this verifier for messages from endpoint 33002"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xec0bfbc759810fa1b45cb8b49c759382dc32a914"]
  is: "0xec0bfbc759810fa1b45cb8b49c759382dc32a914"
  at: 26700000
  says: "0xec0bfbc7 can change the verifiers of 0xec0bfbc7"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9ad-bfb9-7300-b785-1e6b6dd40c1b, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, in and q lines with quorum 2 and signerSize 2 settle the quorum; rotate shows setSigner only through a call the DVN makes itself; real-tx shows it in use"
  claims: "5b04fa9300ac73dd10eeed47945ecb209d48c85b98e7c661ee9f76257f9aeac8"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their four owners would each have to switch verifiers."
  claims: "060df0514d1ded9b45becd7f709189ec4740a4c92c71e78d4d5d3f3e1880c011"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks and the header facts re-ran ok at the card's block. The text changed since its last outside confirmation names the applications' owners as the fix, each backed by its own uses and owner checks: four application owners. No LayerZero verifier checks post-quantum signatures today, so each owner switching needs a new verifier first; MEDIUM holds (several owners, a new deployment)."
  claims: "060df0514d1ded9b45becd7f709189ec4740a4c92c71e78d4d5d3f3e1880c011"
related: []
---

## What happens

This LayerZero verifier (DVN) confirms cross-chain messages when its two signers sign with ECDSA. A quantum attacker who derives both keys can make it confirm messages nobody sent. Apps that trust it could then release or mint tokens on a fake message.

## Evidence

- [MultiSig](https://etherscan.io/address/0xc9ec2e72e8265868beccee5c8696c981898eedf0#code) recovers each signature with ECDSA and needs both of its two signers.
- [The DVN verified a packet](https://etherscan.io/tx/0x699270a59f208f5a8552716f5e9daf4938423c9c1ea651fd3015d905162707cb) for LayerZero's receive library in block 26,689,976.
- [setSigner](https://etherscan.io/address/0xc9ec2e72e8265868beccee5c8696c981898eedf0#code) can replace a signer, only by a call the signers themselves approve; the scheme is fixed in the code.

## Reviewer notes

### Mechanism

execute (DVN.sol 186-215) checks a quorum of signatures over each instruction with verifySignatures (MultiSig.sol 90-115, ECDSA.tryRecover) and makes the call from the DVN, here ReceiveUln302.verify. quorumChangeAdmin lets the quorum alone make any account an admin, so an attacker with both keys needs no admin key. Only ADMIN_ROLE sends execute. The DVN is not a proxy. Rated MEDIUM (exposure rubric, step 3): apps must point to a new DVN. The DVN holds nothing; the money at stake is in the apps that require it.

### Checks

- eth_getCode at block 26,700,000: 20,004 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xc9ec2e72e8265868beccee5c8696c981898eedf0: verified, name DVN
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 path: signers are compared with the recovered address only.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 four applications with four owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. The checks show 0xec0e2abb, 0xf2c6ebc0, 0xec0bfbc7. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.

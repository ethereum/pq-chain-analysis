---
id: dvn-8bd47cbd-dvn-ecdsa-signers
format: 2
title: 'LayerZero DVN verifies packets on one ECDSA key a quantum attacker could forge'
status: confirmed
severity: MEDIUM
justification: 'A forged ECDSA signature verifies fake packets. MEDIUM: the operator deploys a post-quantum DVN, no protocol change'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8bd47cbd47980cc6f3f8451fa7586548014b10db"
  name: "DVN"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8bd47cbd47980cc6f3f8451fa7586548014b10db#code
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
action: 'Deploy a DVN that verifies post-quantum signatures and have the OApps that use this one point at it.'
evidence_level: source
checks:
- id: recover
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: '(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);'
  says: each signature slice is checked with ECDSA.tryRecover
  for:
  - what
  - evidence-1
  - justification
  - action
- id: length
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: 'if (_signatures.length != uint256(quorum) * 65) {'
  says: the signatures must be exactly quorum 65-byte signatures
  for:
  - evidence-1
- id: committee
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/MultiSig.sol
  line: 108
  has: 'if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);'
  says: a recovered signer must be in the committee
  for:
  - what
- id: ecrecover
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: 'address signer = ecrecover(hash, v, r, s);'
  says: recovery uses the ecrecover precompile (secp256k1)
  for:
  - what
  - evidence-2
  - justification
- id: quorum-admin
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/DVN.sol
  line: 137
  has: 'function quorumChangeAdmin(ExecuteParam calldata _param) external {'
  says: anyone may call quorumChangeAdmin
  for:
  - evidence-3
  - notes
- id: grant-admin
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/DVN.sol
  line: 159
  has: '_grantRole(ADMIN_ROLE, abi.decode(_param.callData, (address)));'
  says: a signed quorumChangeAdmin grants the admin role to the address it names
  for:
  - evidence-3
  - notes
- id: execute-gate
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/DVN.sol
  line: 176
  has: 'function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {'
  says: execute is open to admins only
  for:
  - notes
- id: set-signer
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: 'function setSigner(address _signer, bool _active) external onlySelf {'
  says: signer changes are onlySelf and take an address
  for:
  - action
  - justification
- id: quorum
  call: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  fn: quorum()(uint64)
  is: 1
  says: one signature is enough
  for:
  - what
  - notes
- id: signer-size
  call: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  fn: signerSize()(uint64)
  is: 1
  says: the committee has one signer
  for:
  - what
  - notes
- id: signer-list
  call: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  fn: getSigners()(address[])
  is:
  - '0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a'
  says: the signer set is one address
  for:
  - what
  - notes
- id: live-execute
  tx: '0x2d1f8e09590af6c049ce08206d2adefca3449df616823a1c4f48438b91cb6f7c'
  to: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  ok: true
  says: an execute call carrying the signer's signature succeeded recently
  for:
  - notes
- {"id": "receive-lib", "call": "0x1a44076050125825900e736c501f859c50fe728c", "fn": "getReceiveLibrary(address,uint32)(address,bool)", "args": ["0x58538e6a46e07434d7e7375bc268d3cb839c0133", 30367], "is": ["0xc02ab410f0734efa3f14628780e6e695156024c2", false], "says": "the receive library for that OApp and eid is ReceiveUln302 0xc02ab410", "for": ["what", "notes"]}
- {"id": "uln-config", "call": "0xc02ab410f0734efa3f14628780e6e695156024c2", "data": "0x43ea4fa900000000000000000000000058538e6a46e07434d7e7375bc268d3cb839c0133000000000000000000000000000000000000000000000000000000000000769f", "is": "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008bd47cbd47980cc6f3f8451fa7586548014b10db0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000394fe81886baf6e2d5bee37ffa24b07133c320c6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5", "says": "ReceiveUln302 getUlnConfig for 0x58538e6a and eid 30367 lists this DVN as required", "for": ["what", "notes"]}
- {"id": "same-signer", "call": "0xf9d2c0915cac4c75b7ae359089333c8ac258e12c", "fn": "isSigner(address)(bool)", "args": ["0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a"], "is": true, "says": "the same key signs for DVN 0xf9d2c091", "for": ["notes"]}
- {"id": "admin-role", "call": "0x8bd47cbd47980cc6f3f8451fa7586548014b10db", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0xb52fa54fc261398058c3ac7b8dd442d7d8b9f0b6"], "is": true, "says": "the deployer 0xb52fa54f holds ADMIN_ROLE", "for": ["notes"]}
- id: withdraw-token
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/Worker.sol
  line: 127
  has: 'function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {'
  says: admins can withdraw any token or native ETH from the DVN
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiSig.sol:94-108 recovers signers with ECDSA.tryRecover/ecrecover; the quorum and committee are 1 key, and ENAOFTAdapter's config for eid 30367 requires this DVN"
  claims: "a20891a5ad1c1c65e84fac6c4fce75312c9b30250ba2d05cb30b599354393279"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: quorum()=1, signerSize()=1, ecrecover path and open quorumChangeAdmin verified; live-execute tx at block 26,585,815 and ReceiveUln302 config requiring this DVN settle liveness."
  claims: "443966e3bc2cce02abab643b02dfd1c8483f4eb557add04f5f68b3e4da6e5ea1"
related: []
---

## What happens

This DVN marks a LayerZero packet verified when a quorum of its signers signs it with secp256k1 keys, checked with ecrecover. Its quorum is one key. A quantum attacker who recovers that key can make it verify fabricated packets, which count for the OApps that require this DVN.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x8bd47cbd47980cc6f3f8451fa7586548014b10db#code) requires quorum × 65 bytes and runs ECDSA.tryRecover on each slice.
- [tryRecover](https://etherscan.io/address/0x8bd47cbd47980cc6f3f8451fa7586548014b10db#code) gets the signer from ecrecover, a secp256k1 check.
- [quorumChangeAdmin](https://etherscan.io/address/0x8bd47cbd47980cc6f3f8451fa7586548014b10db#code) grants the admin role to anyone holding a quorum signature.

## Reviewer notes

### Mechanism

Anyone may call quorumChangeAdmin (DVN.sol line 137); it checks expiration, target, vid, the quorum signatures and usedHashes, then grants ADMIN_ROLE to the address in callData (line 159). An admin calls execute (line 176), which checks the same signatures per instruction and calls the target, in practice ReceiveUln302.verify. verifySignatures (MultiSig.sol lines 94-108) requires quorum x 65 bytes and runs ECDSA.tryRecover, i.e. ecrecover, on each slice. At block 26,588,000 the quorum is 1 of 1 with signer 0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a. The DVN 0xf9d2c091 has the same single signer, so one recovered key verifies through both. So one secp256k1 key both makes an attacker admin and verifies any packet as this DVN; it commits once the other DVNs of the OApp verify it too. setSigner and setQuorum are onlySelf and take addresses, so the operator can rotate keys but stays on ECDSA. For eid 30367 the ENAOFTAdapter 0x58538e6a requires this DVN and 0x589dedbd, plus 2 of 3 optional DVNs. Rated MEDIUM like the other MultiSig DVN cards: the operator can deploy a post-quantum DVN and the OApp owners can switch to it, with no protocol change.

### Checks

- eth_getCode at block 26,588,000: 20,004 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x8bd47cbd47980cc6f3f8451fa7586548014b10db: verified, name DVN
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from the receive configs of the OFT adapters filed for issue #402 (ReceiveUln302 0xc02ab410, block 26,588,000).
- quorum() = 1 and signerSize() = 1 at block 26,588,000; the signer is 0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a.
- execute (selector 0xb143044b) is live: XATU traces show it called in blocks 26,258,000 to 26,588,000; example 0x2d1f8e09590af6c049ce08206d2adefca3449df616823a1c4f48438b91cb6f7c.
- The signer's nonce is 0, but every execute carries its signature, from which its public key follows.
- Ruled out: no proxy. The DVN held 0 ETH at block 26,588,000 and the explorer lists no tokens for it; other tokens were not read one by one. Admins can move any ETH or token out with withdrawToken (Worker.sol line 127); the users' funds sit in the OApps that require it, and the fix is a new DVN the OApps point at.

- Second reading: 0x58538e6a receives eid 30367 through ReceiveUln302 0xc02ab410, whose config requires this DVN; the deployer 0xb52fa54f holds ADMIN_ROLE; nothing read names the team.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #403; proposed MEDIUM.
- 2026-12-09: second reading: ECDSA verify path, quorum 1 of 1, admin path, shared signer with 0xf9d2c091, config of 0x58538e6a; rated MEDIUM at step 3 (only ECDSA keys rotate; OApps must move DVN).

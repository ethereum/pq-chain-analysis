---
id: dvn-9f45834f-dvn-ecdsa-signers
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
  address: "0x9f45834f0c8042e36935781b944443e906886a87"
  name: "DVN"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9f45834f0c8042e36935781b944443e906886a87#code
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
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: '(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);'
  says: each signature slice is checked with ECDSA.tryRecover
  for:
  - what
  - evidence-1
  - justification
  - action
- id: length
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/MultiSig.sol
  line: 82
  has: 'if (_signatures.length != uint256(quorum) * 65) {'
  says: the signatures must be exactly quorum 65-byte signatures
  for:
  - evidence-1
- id: committee
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/MultiSig.sol
  line: 95
  has: 'if (!signers[currentSigner]) return (false, Errors.SignerNotInCommittee);'
  says: a recovered signer must be in the committee
  for:
  - what
- id: ecrecover
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: 'address signer = ecrecover(hash, v, r, s);'
  says: recovery uses the ecrecover precompile (secp256k1)
  for:
  - what
  - evidence-2
  - justification
- id: quorum-admin
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/DVN.sol
  line: 132
  has: 'function quorumChangeAdmin(ExecuteParam calldata _param) external {'
  says: anyone may call quorumChangeAdmin
  for:
  - evidence-3
  - notes
- id: grant-admin
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/DVN.sol
  line: 154
  has: '_grantRole(ADMIN_ROLE, abi.decode(_param.callData, (address)));'
  says: a signed quorumChangeAdmin grants the admin role to the address it names
  for:
  - evidence-3
  - notes
- id: execute-gate
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: 'function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {'
  says: execute is open to admins only
  for:
  - notes
- id: withdraw-token
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/Worker.sol
  line: 127
  has: 'function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {'
  says: an admin can withdraw native or any token balance
  for:
  - notes
- id: set-signer
  source: '0x9f45834f0c8042e36935781b944443e906886a87'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: 'function setSigner(address _signer, bool _active) external onlySelf {'
  says: signer changes are onlySelf and take an address
  for:
  - action
  - justification
- id: quorum
  call: '0x9f45834f0c8042e36935781b944443e906886a87'
  fn: quorum()(uint64)
  is: 1
  says: one signature is enough
  for:
  - what
  - notes
- id: signer-size
  call: '0x9f45834f0c8042e36935781b944443e906886a87'
  fn: signerSize()(uint64)
  is: 1
  says: the committee has one signer
  for:
  - what
  - notes
- id: signer-set
  call: '0x9f45834f0c8042e36935781b944443e906886a87'
  fn: signers(address)(bool)
  args: ['0x5fbeaf1cacb6af4d8757660801e9e8976e1f7e2d']
  is: true
  says: the address named at deployment is still a signer
  for:
  - what
  - notes
- id: signer-used
  nonce: '0x5fbeaf1cacb6af4d8757660801e9e8976e1f7e2d'
  min: 1
  says: the signer has sent transactions, so its public key is on chain
  for:
  - notes
- id: adapter-config
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000002699e194dfdb0d560928d6a41ed229ee0ac0b0cf000000000000000000000000000000000000000000000000000000000000765e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e300000000000000000000000009f45834f0c8042e36935781b944443e906886a87000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  says: ReceiveUln302 getUlnConfig for adapter 0x2699e194 and eid 30302 lists this DVN among 4 optional DVNs with a threshold of 2
  for:
  - what
  - notes
- {"id": "receive-lib", "call": "0x1a44076050125825900e736c501f859c50fe728c", "fn": "getReceiveLibrary(address,uint32)(address,bool)", "args": ["0x2699e194dfdb0d560928d6a41ed229ee0ac0b0cf", 30302], "is": ["0xc02ab410f0734efa3f14628780e6e695156024c2", false], "says": "the receive library for that OApp and eid is ReceiveUln302 0xc02ab410", "for": ["what", "notes"]}
- {"id": "admin-role", "call": "0x9f45834f0c8042e36935781b944443e906886a87", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0xb52fa54fc261398058c3ac7b8dd442d7d8b9f0b6"], "is": true, "says": "the deployer 0xb52fa54f holds ADMIN_ROLE", "for": ["notes"]}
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
  note: "tools/verify_card.py, another model, from --prepare: MultiSig.sol:82-95 uses ecrecover with a 1-of-1 quorum (signer 0x5fbeaf1c); adapter 0x2699e194 lists this DVN among its optional DVNs for eid 30302"
  claims: "af8b53dcf9f71b691b07135c74a36a816d02359679808be3731a1abf4989b1f6"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiSig.sol:82-95 ecrecover quorum 1-of-1 and quorumChangeAdmin (DVN.sol:132-154) match the node reads; no whenNotPaused guard in source; no-execute activity stated in notes."
  claims: "f78ed63da1c9a0d79ecd964226b5e1d1e334924b47676441c749b8c4cb440e1d"
related: []
---

## What happens

This DVN marks a LayerZero packet verified when a quorum of its signers signs it with secp256k1 keys, checked with ecrecover. Its quorum is one key. A quantum attacker who recovers that key can make it verify fabricated packets, which count for the OApps that list this DVN.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x9f45834f0c8042e36935781b944443e906886a87#code) requires quorum × 65 bytes and runs ECDSA.tryRecover on each slice.
- [tryRecover](https://etherscan.io/address/0x9f45834f0c8042e36935781b944443e906886a87#code) gets the signer from ecrecover, a secp256k1 check.
- [quorumChangeAdmin](https://etherscan.io/address/0x9f45834f0c8042e36935781b944443e906886a87#code) grants the admin role to anyone holding a quorum signature.

## Reviewer notes

### Mechanism

Anyone may call quorumChangeAdmin (DVN.sol line 132); it checks expiration, target, vid, the quorum signatures and usedHashes, then grants ADMIN_ROLE to the address in callData (line 154). An admin calls execute (line 171), which checks the same signatures per instruction and calls the target, in practice ReceiveUln302.verify. verifySignatures (MultiSig.sol lines 82-95) requires quorum x 65 bytes and runs ECDSA.tryRecover, i.e. ecrecover, on each slice. At block 26,588,000 the quorum is 1 of 1 with signer 0x5fbeaf1cacb6af4d8757660801e9e8976e1f7e2d. So one secp256k1 key both makes an attacker admin and verifies any packet as this DVN; it commits once the other DVNs of the OApp verify it too. setSigner and setQuorum are onlySelf and take addresses, so the operator can rotate keys but stays on ECDSA. The adapter configs show the OFT adapter 0x2699e194 (as an optional DVN for eid 30302) lists this DVN. Rated MEDIUM like the other MultiSig DVN cards: the operator can deploy a post-quantum DVN and the OApp owners can switch to it, with no protocol change.

### Checks

- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- Found from the receive configs of the OFT adapters filed for issue #402 (ReceiveUln302 0xc02ab410, block 26,588,000).
- quorum() = 1 and signerSize() = 1 at block 26,588,000; the signer is 0x5fbeaf1cacb6af4d8757660801e9e8976e1f7e2d.
- Signer read from the constructor arguments of deployment tx 0x0a1cad1f8f2b070546c77082846dd16f1956afdfedc50ef5e3bb1af7853aa80c (block 19,115,341) and confirmed by signers(address) at the block; the signer's nonce is 5.
- XATU traces from block 19,115,000 to 26,600,000 show no execute call to this DVN; it receives assignJob calls (335 in blocks 24,500,000 to 26,600,000), so OApps still configure it.
- Ruled out: no proxy. The DVN is a verifier, not a deposit pool: it holds only fees paid to it. Other tokens were not read. An ADMIN_ROLE holder can move native or token balances out with Worker.withdrawToken (Worker.sol line 127) and fees with withdrawFee and withdrawFeeFromUlnV2; those are not the signed path, and the fix is still a new DVN that OApps point at.
- getUlnConfig(0x2699e194, 30302) on ReceiveUln302: 2 required DVNs (0x589dedbd, 0xa59ba433), 4 optional (0x38027580, 0x3a4636e9, this DVN, 0xa4fe5a5b), threshold 2. A forged verification from this DVN counts toward the threshold.

- Second reading: 0x2699e194 receives eid 30302 through ReceiveUln302 0xc02ab410; the deployer 0xb52fa54f holds ADMIN_ROLE; nothing read names the team.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #403; proposed MEDIUM.
- 2026-12-09: second reading: ECDSA verify path, quorum 1 of 1 and its signer, admin path, config of 0x2699e194; rated MEDIUM at step 3 (only ECDSA keys rotate; OApps must move DVN).

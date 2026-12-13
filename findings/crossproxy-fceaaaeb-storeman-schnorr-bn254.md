---
id: crossproxy-fceaaaeb-storeman-schnorr-bn254
format: 2
title: Wanchain bridge releases funds on a BN254 group key weaker than Ethereum's
status: confirmed
severity: MEDIUM
justification: A forged storeman signature releases what the bridge holds; the fix is a new verifier and new group keys.
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xfceaaaeb8d564a9d0e71ef36f027b9d162bc334e"
  name: "CrossProxy"
  project: wanchain
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x86ec03f7bafab24f69ebc456cc429b6f389ea4e4#code
  proxy_of: "0x86ec03f7bafab24f69ebc456cc429b6f389ea4e4"
  copies: 1
  family:
  upgradeable: 'yes'
  admin: "0xa1223a59a55eaad135bce9f513181c388072cc71"
value:
  usd: 372418
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Register a post-quantum threshold verifier in SignatureVerifier and move storeman groups to it.
evidence_level: bytecode
checks:
- id: project
  source: '0xfceaaaeb8d564a9d0e71ef36f027b9d162bc334e'
  file: CrossProxy.sol
  line: 5
  has: Copyright 2019 Wanchain Foundation.
  says: the verified proxy source is Wanchain's
  for:
  - project
- id: impl
  call: '0xfceaaaeb8d564a9d0e71ef36f027b9d162bc334e'
  fn: implementation()(address)
  is: '0x86ec03f7bafab24f69ebc456cc429b6f389ea4e4'
  says: the proxy runs implementation 0x86ec03f7
  for:
  - proxy_of
  - upgradeable
- id: upgrade
  source: '0xfceaaaeb8d564a9d0e71ef36f027b9d162bc334e'
  file: CrossProxy.sol
  line: 1312
  has: function upgradeTo(address impl) public onlyOwner {
  says: the owner can replace the implementation
  for:
  - upgradeable
  - admin
  - action
  - notes
- id: owner
  call: '0xfceaaaeb8d564a9d0e71ef36f027b9d162bc334e'
  fn: owner()(address)
  is: '0xa1223a59a55eaad135bce9f513181c388072cc71'
  says: the proxy's owner is 0xa1223a59
  for:
  - admin
  - notes
- id: sel-release
  selector: '0x86ec03f7bafab24f69ebc456cc429b6f389ea4e4'
  fn: smgRelease(bytes32,bytes32,uint256,uint256,uint256,address,address,bytes,bytes32)
  says: the deployed implementation has smgRelease, which pays out a cross-chain release
  for:
  - what
  - evidence-1
- id: sel-verify
  selector: '0x86ec03f7bafab24f69ebc456cc429b6f389ea4e4'
  fn: verify(uint256,bytes32,bytes32,bytes32,bytes32,bytes32,bytes32)
  says: the implementation calls the signature verifier's verify
  for:
  - what
  - evidence-1
- id: sel-partners
  selector: '0x86ec03f7bafab24f69ebc456cc429b6f389ea4e4'
  fn: getPartners()
  says: the implementation exposes the contracts it trusts
  for:
  - evidence-2
- id: partners
  call: '0xfceaaaeb8d564a9d0e71ef36f027b9d162bc334e'
  data: '0x73e29b0d'
  is: '0x000000000000000000000000bab93311de250b5b422c705129b3617b3cb6e9e1000000000000000000000000bb38d10033b26f3836a8c1e41788206868b9f22800000000000000000000000034d7ece3a2846dc90a763f42f46898f94bfcbabd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000009276ee38a5250e2f7fbe00a12ec17d09b5d28f3d'
  says: the fifth contract it trusts, its signature verifier, is 0x9276ee38
  for:
  - what
  - evidence-2
- id: tx-release
  tx: '0xd2a65ed6b57d33a1bb53573f0a4c8b2237a5897baf9cfd7a5292de54cea77957'
  to: '0xfceaaaeb8d564a9d0e71ef36f027b9d162bc334e'
  ok: true
  says: a real smgRelease to this proxy succeeded
  for:
  - what
  - evidence-1
- id: ref-release
  source: '0x8ab180010982e0ca89af8b9a44b2f572e90b2105'
  file: CrossDelegateV4.sol
  line: 205
  has: function smgRelease(bytes32 uniqueID, bytes32 smgID, uint tokenPairID, uint value, uint fee, address tokenAccount,
    address userAccount, bytes calldata r, bytes32 s)
  says: 'Wanchain''s published build of the implementation: smgRelease'
  for:
  - notes
- id: ref-sig
  source: '0x8ab180010982e0ca89af8b9a44b2f572e90b2105'
  file: CrossDelegateV4.sol
  line: 227
  has: verifySignature(curveID, mHash, PK, r, s);
  says: smgRelease checks the storeman group's signature before it pays
  for:
  - notes
- id: ref-verify
  source: '0x8ab180010982e0ca89af8b9a44b2f572e90b2105'
  file: CrossDelegateV4.sol
  line: 464
  has: require(storageData.sigVerifier.verify(curveID, s, PKx, PKy, Rx, Ry, message), "Signature verification failed");
  says: through sigVerifier.verify
  for:
  - notes
- id: curve1
  call: '0x9276ee38a5250e2f7fbe00a12ec17d09b5d28f3d'
  fn: verifierMap(uint256)(address)
  args:
  - '1'
  is: '0x84271540f80e8879826c377ebc496dfae270321a'
  says: curve 1 is checked by the BN254 Schnorr verifier 0x84271540
  for:
  - what
  - evidence-2
  - justification
- id: curve0
  call: '0x9276ee38a5250e2f7fbe00a12ec17d09b5d28f3d'
  fn: verifierMap(uint256)(address)
  args:
  - '0'
  is: '0x0000000000000000000000000000000000000000'
  says: no verifier is registered for curve 0
  for:
  - notes
- id: dispatch
  source: '0x9276ee38a5250e2f7fbe00a12ec17d09b5d28f3d'
  file: SignatureVerifier.sol
  line: 208
  has: IBaseSignVerifier verifier = IBaseSignVerifier(verifierMap[curveId]);
  says: SignatureVerifier hands each check to the verifier registered for its curve
  for:
  - evidence-2
  - notes
- id: register
  source: '0x9276ee38a5250e2f7fbe00a12ec17d09b5d28f3d'
  file: SignatureVerifier.sol
  line: 212
  has: function register(uint256 curveId, address verifierAddress) external onlyOwner {
  says: its owner can register a new verifier for a curve
  for:
  - action
  - justification
  - notes
- id: sv-owner
  call: '0x9276ee38a5250e2f7fbe00a12ec17d09b5d28f3d'
  fn: owner()(address)
  is: '0xa1223a59a55eaad135bce9f513181c388072cc71'
  says: SignatureVerifier has the same owner, 0xa1223a59
  for:
  - action
  - notes
- id: bn-ops
  bytecode: '0x84271540f80e8879826c377ebc496dfae270321a'
  has: 60075afa
  says: the Schnorr verifier multiplies points with the ecMul precompile
  for:
  - what
  - justification
  - notes
- id: bn-nopair
  bytecode: '0x84271540f80e8879826c377ebc496dfae270321a'
  has: 60085afa
  absent: true
  says: and never calls the pairing precompile
  for:
  - notes
- id: gov-foundation
  call: '0xa1223a59a55eaad135bce9f513181c388072cc71'
  fn: foundation()(address)
  is: '0x4ced9c0ea79ee6181600777d5b6bade7f3d301bf'
  says: the owner contract's foundation is 0x4ced9c0e
  for:
  - notes
- id: gov-propose
  source: '0xa1223a59a55eaad135bce9f513181c388072cc71'
  file: GroupApprove.sol
  line: 108
  has: ') external onlyFoundation {'
  says: only the foundation proposes a call
  for:
  - notes
  - action
- id: gov-approve
  source: '0xa1223a59a55eaad135bce9f513181c388072cc71'
  file: GroupApprove.sol
  line: 124
  has: ') external onlySmg(proposalId, smgID, r, s) {'
  says: a storeman group's signature approves and executes it
  for:
  - notes
  - action
- id: gov-verify
  source: '0xa1223a59a55eaad135bce9f513181c388072cc71'
  file: GroupApprove.sol
  line: 204
  has: 'if (!IMPC(signatureVerifier).verify(curveID, sig.s, PKx, PKy, Rx, Ry, sig.sigHash)) {'
  says: through the same signature verifier
  for:
  - notes
- id: gov-halt
  source: '0xa1223a59a55eaad135bce9f513181c388072cc71'
  file: GroupApprove.sol
  line: 135
  has: 'function halt(address _to, bool _halt) external onlyFoundation {'
  says: the foundation alone can halt the bridge
  for:
  - notes
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: smgRelease verifies via SignatureVerifier (CrossDelegateV4.sol:227,464); ready group Aries_073 uses curve 1, whose verifier 0x84271540 calls only ecAdd/ecMul on BN254, no pairing"
  claims: "bd55ac03452e9017911ed929c98172beb44fdfd0798d2c326dba2ad9dfa835f7"
related:
- bn128schnorrverifier-84271540-storeman-schnorr-bn254
---

## What happens

This is Wanchain's bridge on Ethereum. It holds what users bridge out and releases it on a storeman group's Schnorr signature, checked on BN254. Whoever computes a group's secret from its public key, a BN254 discrete logarithm easier than breaking an Ethereum key, can sign releases of what it holds.

## Evidence

- The [bridge](https://etherscan.io/tx/0xd2a65ed6b57d33a1bb53573f0a4c8b2237a5897baf9cfd7a5292de54cea77957) pays releases through smgRelease, whose [implementation](https://etherscan.io/address/0x86ec03f7bafab24f69ebc456cc429b6f389ea4e4#code) calls a signature verifier.
- Its [signature verifier](https://etherscan.io/address/0x9276ee38a5250e2f7fbe00a12ec17d09b5d28f3d#code) sends curve 1 to the [BN254 Schnorr verifier](https://etherscan.io/address/0x84271540f80e8879826c377ebc496dfae270321a#code).

## Reviewer notes

### Mechanism

CrossProxy delegates to an unverified implementation that carries the smgRelease, getPartners and verify selectors. Wanchain's published CrossDelegateV4 shows the path: smgRelease looks up the storeman group's curve and public key, calls verifySignature, which calls sigVerifier.verify, then pays the user. getPartners names SignatureVerifier 0x9276ee38 as the verifier; it hands curve 1 to the BN254 Schnorr verifier, and curve 0 has none registered. The verifier 0x84271540 computes only ecAdd and ecMul, no pairing, so a forgery is one BN254 discrete logarithm (PQ-31). The owner 0xa1223a59, of both proxy and SignatureVerifier, is Wanchain's GroupApprove: foundation 0x4ced9c0e proposes a call, and a storeman group's signature, checked by the same verifier, approves and runs it; the foundation alone can halt the bridge. Through it the bridge can be upgraded or a new verifier registered, and the storeman groups must move to new keys: several parties act, so MEDIUM.

### Checks

- eth_getCode at block 26,600,000: 2,179 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,600,000: 0xa1223a59a55eaad135bce9f513181c388072cc71
- Sourcify/Blockscout for 0xfceaaaeb8d564a9d0e71ef36f027b9d162bc334e: verified, name CrossProxy
- value at block 26,600,000: 13.96 ETH + 12 priced tokens = $372,418
- The implementation is not verified: the release path is read from its selectors and from the published CrossDelegateV4 build, which is not the deployed code.
- Owner 0xa1223a59 read from its verified GroupApprove source; how storeman group keys are elected was not read.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: checked by parithosh:01a25a43-beea: pattern PQ-5 to PQ-31, since the verifier computes no pairing (category classical-exposure); owner read as GroupApprove; MEDIUM kept (step 2: the foundation and a storeman group act).

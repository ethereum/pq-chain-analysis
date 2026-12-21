---
id: tbtcreverseclaimguard-1519881b-rotate-signer-before-migrating
format: 2
title: tBTC reverse claim guard stops if Wormhole guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: The guard's operator submits guardian signatures it cannot make vouch; the bridge and verifier are fixed.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x1519881b68f8a023ce05d291e2310ca489ea3248'
  name: TbtcReverseClaimGuard
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x1519881b68f8a023ce05d291e2310ca489ea3248#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep guardian accounts on ECDSA keys; the guard's bridge and verifier are constants and cannot be changed.
evidence_level: source
sources:
- who: skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2928c-d8d3-756a-8dd2-ccfc38726bc7, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimWithProof runs only for the guard's own operator (TbtcReverseClaimGuard.sol:190), not a guardian; the bridge and core are constants; paused() false"
  claims: "1147c381f5529b4721573df1e1e69df38189e92dbd62ea95d988c5450168d80e"
related: []
unfixed: third-party
checks:
- id: bridge
  source: '0x1519881b68f8a023ce05d291e2310ca489ea3248'
  file: contracts/TbtcReverseClaimGuard.sol
  line: 120
  has: address public constant ETH_BRIDGE = 0x3ee18B2214AFF97000D974cf647E7C347E8fa585;
  says: the guard uses the constant tBTC bridge
  for:
  - what
  - evidence-1
  - justification
  - action
- id: verify
  source: '0x1519881b68f8a023ce05d291e2310ca489ea3248'
  file: contracts/TbtcReverseClaimGuard.sol
  line: 318
  has: (IProofCore.VM memory proof, bool valid,) = core.parseAndVerifyVM(proofVaa);
  says: the claim requires a valid Wormhole credit proof
  for:
  - what
  - evidence-1
- id: complete
  source: '0x1519881b68f8a023ce05d291e2310ca489ea3248'
  file: contracts/TbtcReverseClaimGuard.sol
  line: 308
  has: callSafe(ETH_BRIDGE, 0, abi.encodeCall(IEthereumBridge.completeTransfer, (vaa)));
  says: the guard completes the tBTC transfer through the constant bridge
  for:
  - what
  - evidence-2
- id: safe
  call: '0x1519881b68f8a023ce05d291e2310ca489ea3248'
  fn: safe()(address)
  is: '0x54cde68ab4dafff2c1acf8dd047b751fa771e658'
  says: the Safe that holds the tBTC
  for:
  - what
  - evidence-2
- id: tbtc
  call: '0x1519881b68f8a023ce05d291e2310ca489ea3248'
  fn: tbtc()(address)
  is: '0x18084fba666a33d37592fa2633fd49a74dd93a88'
  says: the guarded token is tBTC
  for:
  - what
  - evidence-2
- id: paused
  call: '0x1519881b68f8a023ce05d291e2310ca489ea3248'
  fn: paused()(bool)
  is: false
  says: the guard is active at the block
  for:
  - what
- id: balance
  call: '0x18084fba666a33d37592fa2633fd49a74dd93a88'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54cde68ab4dafff2c1acf8dd047b751fa771e658'
  is: '0'
  says: the Safe holds no tBTC at the block
  for:
  - evidence-2
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover
  for:
  - what
  - justification
  - evidence-1
  - evidence-3
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: 19 guardians need 13 signatures
  for:
  - what
  - justification
  - evidence-1
  - evidence-3
- id: operator-gate
  source: '0x1519881b68f8a023ce05d291e2310ca489ea3248'
  file: contracts/TbtcReverseClaimGuard.sol
  line: 190
  has: if (msg.sender != operator || paused || locked) revert Unauthorized();
  says: claimWithProof runs only for the guard's operator
  for:
  - what
  - justification
- id: operator
  call: '0x1519881b68f8a023ce05d291e2310ca489ea3248'
  fn: operator()(address)
  is: '0x5e4576df6c7a083f3afdda84c11f97c1c568c562'
  says: the guard's operator, which submits the claim
  for:
  - what
  - justification
---

## What happens

This guard completes a tBTC transfer from its Safe only after the Wormhole core verifies a Base credit proof. Its own operator submits the guardians' signatures and cannot make them vouch, so a guardian with real code stops the claim. The bridge and verifier are constants.

## Evidence

- [verifySourceProof](https://etherscan.io/address/0x1519881b68f8a023ce05d291e2310ca489ea3248#code) requires a valid Wormhole credit proof, then completes the transfer through the constant bridge.
- The guard is active; its [Safe](https://etherscan.io/address/0x54cde68ab4dafff2c1acf8dd047b751fa771e658) holds no tBTC now, but the guard releases tBTC when a claim completes.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 guardians form a quorum.

## Reviewer notes

### Mechanism

claimWithProof calls verifySourceProof, which reads the Wormhole core from the constant ETH_BRIDGE and requires a valid VAA from the trusted Base module. It then calls completeTransfer on the constant bridge, which releases tBTC to the Safe. ETH_BRIDGE and BASE_TOKEN_BRIDGE are constants and the guard is not upgradeable, so no verifier can be set. Under EIP-8151 a guardian with real code stops counting, so the claim reverts.

### Checks

- verifySourceProof: parseAndVerifyVM at contracts/TbtcReverseClaimGuard.sol line 318; completeTransfer at line 308.
- ETH_BRIDGE is a constant at line 120; the guard has no upgrade path.
- safe() = 0x54cde68ab4dafff2c1acf8dd047b751fa771e658; tbtc() = 0x18084fba666a33d37592fa2633fd49a74dd93a88; paused() = false; Safe tBTC balance 0 at block 26,660,000.
- Wormhole core source: ecrecover at Messages.sol line 93; quorum(19) = 13.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: corrected on task #3951: the guard's operator, not any relayer, submits the claim.

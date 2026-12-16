---
id: vrfcoordinator-f0d54349-vrf-word-foreseen
format: 2
title: Chainlink's VRF v1 coordinator verifies oracle randomness over secp256k1
status: confirmed
severity: MEDIUM
justification: ECVRF proofs rest on secp256k1 keys; the fix is a post-quantum VRF coordinator consumers move to
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-14
block: 26630000
contract:
  address: "0xf0d54349addcf704f77ae15b96510dea15cb7952"
  name: "VRFCoordinator"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf0d54349addcf704f77ae15b96510dea15cb7952#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 153
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move v1 consumers to a coordinator that verifies a post-quantum VRF; no key can be deregistered
evidence_level: source
checks:
- id: fulfill
  source: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  file: VRFCoordinator.sol
  line: 1047
  has: "function fulfillRandomnessRequest(bytes memory _proof) public"
  says: the fulfillment takes any caller's proof, no oracle-only guard
  for:
  - what
  - evidence-1
  - justification
- id: ecrecover
  source: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  file: VRFCoordinator.sol
  line: 406
  has: "address actual = ecrecover(bytes32(0), v, bytes32(x), scalarTimesX);"
  says: the VRF proof check verifies secp256k1 scalar multiplication with ecrecover
  for:
  - what
  - evidence-2
  - justification
- id: register
  source: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  file: VRFCoordinator.sol
  line: 950
  has: "function registerProvingKey("
  says: registration commits the calling oracle to serve randomness; no owner gate
  for:
  - what
  - evidence-3
- id: no-deregister
  selector: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  fn: deregisterProvingKey(uint256[2])
  absent: true
  says: the deregistration selector the v2 and v2.5 coordinators use appears nowhere in the v1 code
  for:
  - action
- id: key1
  call: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  fn: serviceAgreements(bytes32)(address,uint96,bytes32)
  args:
  - '0x51fc8cade8d504191f5c5a7371aa02245dea19b0080a1f2d841c7eae0a0f57ae'
  is:
  - '0xeb6ebaa55fa3d431f0046e2101ea1dd26d9658ff'
  - '100000000000000000'
  - '0x6564353233346331633366393433383139373562666164656366356535306562'
  says: the first registered key serves for oracle 0xeb6ebaa5 at a 0.1 LINK fee
  for:
  - what
- id: key2
  call: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  fn: serviceAgreements(bytes32)(address,uint96,bytes32)
  args:
  - '0xaa77729d3466ca35ae8d28b3bbac7cc36a5031efdc430821c02bc31a238af445'
  is:
  - '0xeb6ebaa55fa3d431f0046e2101ea1dd26d9658ff'
  - '2000000000000000000'
  - '0x3138633066646636633836333462643339343138363662626535633136303131'
  says: the second registered key serves for the same oracle at a 2 LINK fee, the one Art Gobblers' provider uses
  for:
  - what
- id: key3
  call: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  fn: serviceAgreements(bytes32)(address,uint96,bytes32)
  args:
  - '0x3ff2bd662c486259b82cb1ff10eb817fd35c0a5ed1a9e5d24fbe23046c4425f2'
  is:
  - '0xffffffffffffffffffffffffffffffffffffffff'
  - '0'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a placeholder agreement for the all-ff address at a zero fee is registered and cannot be removed
  for:
  - what
- id: key4
  call: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  fn: serviceAgreements(bytes32)(address,uint96,bytes32)
  args:
  - '0xdf1efb144ca262549a1a812b8f52334e1535b205cdd0cc2d4ddc0ee9a31ebd10'
  is:
  - '0x1e4bc69c0fe2c8063a12be986564b95c09d5987e'
  - '2000000000000000000'
  - '0x3663336335643364303831323463303639366330343663333031343130643764'
  says: the fourth registered key serves for oracle 0x1e4bc69c at a 2 LINK fee
  for:
  - what
- id: last-request
  logs: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  topic: '0x56bd374744a66d531874338def36c906e3a6cf31176eb1e9afd9f1de69725d51'
  from: 25939930
  to: 26630000
  min: 1
  says: v1 requests had not stopped, one landed within the 96 days to the block, in the first window
  for:
  - what
- id: team
  source: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  file: VRFCoordinator.sol
  line: 946
  has: "the Chainlink node with the proving key and job"
  says: the verified source names Chainlink's node as the serving party
  for:
  - project
- id: whose
  source: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  file: VRFCoordinator.sol
  line: 1053
  has: "withdrawableTokens[oadd] = withdrawableTokens[oadd].add("
  says: request fees accrue to the serving oracle inside the contract, beside refundable requester fees
  for:
  - whose
sources:
- who: "skylenet:T-01a27777-2771-7316-8485-a7b96d02c1e2"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: fulfillRandomnessRequest is public with no oracle-only guard, the proof's scalar multiplication is checked through ecrecover, four service agreements are read with two live oracles and one placeholder, the v2 deregistration selector is absent and the verified source defines no other way to remove a key, and a request was served within the 96 days to the block, so the signed path is live. The word is a function of key and request, so a recovered key predicts, not chooses. MEDIUM fits the rubric: the fix is a post-quantum coordinator that consumers move to. Header facts re-read clean."
  claims: "e6a37a9445c2f45cc56479e1f9bce997d90e1ba437c953ea1b043ef90a2f1551"
related: [vrfcoordinatorv2-271682de-vrf-secp256k1, vrfcoordinatorv2-5-d7f86b4b-vrf-secp256k1]
---

## What happens

The v1 coordinator accepts a random value only with an ECVRF proof on secp256k1, checked with ecrecover-based curve arithmetic, and its four registered keys have no deregistration path. A quantum attacker who recovers a key computes pending requests' words before the oracle fulfils them.

## Evidence

- fulfillRandomnessRequest takes any caller's proof and pays the oracle from request fees. [VRFCoordinator.sol](https://etherscan.io/address/0xf0d54349addcf704f77ae15b96510dea15cb7952#code).
- ecmulVerify checks the proof's scalar multiplication with ecrecover. [VRFCoordinator.sol](https://etherscan.io/address/0xf0d54349addcf704f77ae15b96510dea15cb7952#code).
- registerProvingKey lets any caller commit a key; the source defines no way to remove one. [VRFCoordinator.sol](https://etherscan.io/address/0xf0d54349addcf704f77ae15b96510dea15cb7952#code).

## Reviewer notes

### Mechanism

onTokenTransfer decodes (keyHash, seed) from the LINK payment and randomnessRequest stores the callback; the seed is consumer-supplied and preSeed mixes it with the key hash, sender and nonce. fulfillRandomnessRequest (line 1047) has no caller check: getRandomnessFromProof requires the registered key, the request's stored seedAndBlockNum and the VRF proof, which ecmulVerify (line 395) and verifyLinearCombinationWithGenerator (line 520) check through ecrecover (lines 406, 534). The four service agreements were read at the block: two live oracles (0xeb6ebaa5 at 0.1 and 2 LINK, 0x1e4bc69c at 2 LINK) and one placeholder for the all-ff address at zero fee. Ruled out: choosing an arbitrary word for a pending request (the output is a function of the key and the request's block hash) and redirecting the held LINK (only withdrawableTokens accounting and requester refunds move it).

### Checks

- eth_getCode at block 26,630,000: 7,620 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,630,000: no answer
- Sourcify/Blockscout/Routescan for 0xf0d54349addcf704f77ae15b96510dea15cb7952: verified, name VRFCoordinator
- value at block 26,630,000: 0.00 ETH + 1 priced token = $153

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.
- 2026-12-15: confirmed; the operator question closed - the finding does not rest on who holds the keys: registration commits a key to serve, a request was served within the 96 days to the block, and the source names Chainlink's node as the serving party.

---
id: pantherpoolv1-d56a3b10-shielded-pool
format: 2
title: Panther shielded pool accepts BN254 proofs a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: "A forged onboarding proof corrupts the forest root the vault pool trusts; its owner Safe can cut a new facet."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 248
  last:
impact: funds-loss
action: "Have the owner Safe cut in a ForestTree facet whose onboarding circuit checks a post-quantum proof."
evidence_level: bytecode
checks:
- id: onboard
  source: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  file: contracts/contracts/protocol/v1/trees/facets/forestTrees/BusTree.sol
  line: 205
  has: "verifyOrRevert(onboardingQueueCircuitId, inputs, proof);"
  says: onboarding a queue of notes into the bus tree needs a Groth16 proof
  for: [what, evidence-1]
- id: verify
  source: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  file: contracts/contracts/protocol/v1/verifier/Verifier.sol
  line: 20
  has: "require(verify(circuitId, input, proof), \"verification-failed\");"
  says: the proof check reverts unless it verifies
  for: [what]
- id: pairing
  source: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  file: contracts/contracts/protocol/v1/verifier/Verifier.sol
  line: 40
  has: "pairingProd4("
  says: and is a BN254 pairing product
  for: [what]
- id: facet
  call: "0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x59cd73f8"]
  is: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  says: Panther's pool routes onboardBusQueue to the ForestTree facet
  for: [what, evidence-1]
- id: all-facets
  call: "0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"
  fn: "facetAddresses()(address[])"
  is: ["0xDD1fD1a7b4482Dce1287aFFE6Ca8EA128C7a9046", "0x7393690b017E3c712BCE601C707a2400fC14FDCa", "0x619b738CD3EaaC777d2d9a2DC6B187a7800f5286", "0x494A871aF21f1b73DaC4b6149508472d1A7E1C5B", "0x35204d09B5fd2f85b22a55574cC5c221A17E85DB", "0x93c2eB0DE3A195a6E14B8990A615fE27cC7028E2", "0xf87ab51098BB4E3D44F0695B5D1Ff0Af7c84f9d1", "0xfadbe59Cd8faFd8fC468c90A6ff91813e68070f8", "0x22A50ADf1974515a048430D9Ae48b964e805D4ba"]
  says: the diamond's complete facet set is exactly these nine addresses, enumerated via the loupe
  for: [what, justification, action]
- id: unverified-1-selectors
  call: "0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"
  fn: "facetFunctionSelectors(address)(bytes4[])"
  args: ["0x35204d09B5fd2f85b22a55574cC5c221A17E85DB"]
  is: ["0xd1f860c0", "0x58487617"]
  says: only 2 selectors; decompiled (heimdall 0.9.2) as an owner-gated network root, no proof check or transfer
  for: [justification]
- id: unverified-2-selectors
  call: "0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"
  fn: "facetFunctionSelectors(address)(bytes4[])"
  args: ["0x93c2eB0DE3A195a6E14B8990A615fE27cC7028E2"]
  is: ["0xdc6149c9", "0x939c099e", "0x7f29d913", "0xe49c81ce", "0x9c7b0a19", "0x5c1c84ae", "0xcbcd91eb", "0x75c04dbe"]
  says: only 8 selectors; decompiled (heimdall 0.9.2) as owner-gated zAsset config, no proof check or transfer
  for: [justification]
- id: pool-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"]
  is: "0"
  says: the pool itself holds no ETH
  for: [notes]
- id: pool-identity
  source: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  file: contracts/contracts/protocol/v1/trees/facets/ForestTree.sol
  line: 48
  has: "constructor("
  says: the constructor's first argument becomes PantherPoolAuth's PANTHER_POOL
  for: [what, notes]
- id: pool-auth
  source: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  file: contracts/contracts/protocol/v1/trees/utils/PantherPoolAuth.sol
  line: 14
  has: "msg.sender == PANTHER_POOL,"
  says: UTXO insertion is restricted to that one pool address
  for: [what, notes, evidence-2]
- id: insert-gated
  source: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  file: contracts/contracts/protocol/v1/trees/facets/ForestTree.sol
  line: 169
  has: "function addUtxosToBusQueue("
  says: the pool inserts new UTXOs here, checked against this diamond's cached forest root
  for: [what, notes]
- id: root-check
  source: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  file: contracts/contracts/protocol/v1/trees/facets/ForestTree.sol
  line: 74
  has: "isCachedRoot(_forestRoot, _cachedForestRootIndex) &&"
  says: insertion requires the caller's claimed forest root to be one this diamond has cached
  for: [what, justification, evidence-2]
- id: owner
  storage: "0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"
  slot: "0x727bf440e01434e77993b7e90f004fc30e73d97686694c4ace34badd87948d44"
  is: "0x000000000000000000000000b16283a233d5b010a7b290d593847207495f0284"
  says: the diamond's owner slot holds the same Safe as the sibling pool's card
  for: [justification, action]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onboardBusQueue caches a forest root after a BN254 Groth16 check (BusTree.sol 205); pool 0x5335839b inserts only on cached roots (ForestTree.sol 68-77) and spends via main; 2-of-5 Safe owns both"
  claims: "4f994c6865bca2fe728bc0bb0d93bc602796554579ff8b5aa7e454efd465c81f"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim and check holds; the local read (Routescan) serves the Similar-Match twin and disagrees on name and code; Etherscan's page shows a Similar Match, which settles code: bytecode."
  claims: "bbf0eafadfd378556f943542be3b787961f63129c39bc21ff199cdbe3fa32b0f"
related: [pantherpoolv1-5335839b-groth16-bn254]
---

## What happens

Panther's trees diamond accepts a Groth16 proof over BN254 to onboard notes into its bus tree, setting the forest
root the vault pool 0x5335839b trusts for new UTXOs. A quantum computer forges that root, then a forged spend
proof against it withdraws vault assets through that pool.

## Evidence

- The [pool](https://eth.blockscout.com/address/0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75?tab=contract) routes onboardBusQueue to the [ForestTree facet](https://etherscan.io/address/0x22a50adf1974515a048430d9ae48b964e805d4ba#code), which checks a Groth16 proof with a BN254 pairing before caching a new forest root.
- That [same facet](https://etherscan.io/address/0x22a50adf1974515a048430d9ae48b964e805d4ba#code) restricts UTXO insertion to one pool address (PANTHER_POOL, set in its constructor to 0x5335839b), and checks the caller's claimed root against its own cache before accepting it.

## Reviewer notes

### Mechanism

PantherPoolV1 is an EIP-2535 diamond with exactly 9 facets (facetAddresses(), checked at the block): DiamondCut,
DiamondLoupe, BlacklistedZAccountsIdsRegistry, ProvidersKeysRegistry, ZNetworksRegistry (unverified, decompiled),
ZAssetsRegistry (unverified, decompiled), ZZonesRegistry, StaticTree and ForestTree. It holds no funds itself (0
ETH) and has no deposit/withdraw/swap facet of its own -- but ForestTree's addUtxosToBusQueue(AndTaxiTree) is
restricted (`onlyPantherPool`, PantherPoolAuth.sol 14) to PANTHER_POOL, the sibling vault pool 0x5335839b
(constructor arg, ForestTree.sol 48); that function also requires the caller's claimed forest root to be one
already cached here (`checkPantherTreesRoots`, ForestTree.sol 68-77). onboardBusQueue (ForestTree facet, open to
anyone) checks a Groth16 proof (same Verifier/VerifyingKeyProvider as the sibling's own circuits -- a new
verifying key alone never reaches post-quantum, only a facet cut does, per the sibling's #681 finding) before
caching a new bus/forest root here. A forger who corrupts that root, then forges a matching spend proof on the
sibling pool (its own card: MEDIUM, a forged proof withdraws vault assets), gets a spend proof for a UTXO nobody
deposited accepted as valid, because the sibling pool trusts whatever root this diamond caches. Both diamonds
share the same owner Safe (0xb162...0284, OwnershipUpdated at block 25,882,479 per the sibling's card), which can
cut a new ForestTree facet. 248 delegatecalls into the ForestTree facet in the 90 days to the block are onboarding
activity, not withdrawals.

### Checks

- Etherscan shows source for 0xd56a3b10 only as a Similar Match of 0x5335839b: the same code (`same-code`), so the source lines are read there.
- Block 26,588,000: the source lines and calls above; the facet enumeration above.
- Each of the 7 verified facets' function names (Blockscout ABI): none is a deposit/withdraw/spend function.
- heimdall 0.9.2 decompile of both unverified facets' runtime code at the block (checks above).
- Sourcify's canonical constructor arguments for the ForestTree facet (not Blockscout's auto-decode).
- Activity from XATU traces, grouped by call type.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: checked for #666 by CPerezz:01a257f1; closed the question (the diamond's complete facet set has no
  spend/withdraw facet at all); rated LOW (nothing takeable now), confirmed.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1 after a model-check rejection: the diamond's onboarding proof
  sets the forest root that the sibling vault pool 0x5335839b trusts via onlyPantherPool-gated insertion and
  checkPantherTreesRoots; re-rated LOW to MEDIUM (funds-loss through that pool; same owner Safe can cut a facet).
  Added `related: [pantherpoolv1-5335839b-groth16-bn254]` (a different check, not a duplicate).
- 2026-12-27: source facts corrected (#5760).

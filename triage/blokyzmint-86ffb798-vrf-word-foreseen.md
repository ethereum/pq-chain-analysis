---
id: blokyzmint-86ffb798-vrf-word-foreseen
format: 2
title: Blokyz raffle allocations ride a Chainlink seed a quantum attacker learns early
status: candidate
severity: MEDIUM
justification: The coordinator is pinned in code, so the fix is a new raffle; a foreseen seed splits NFTs and refunds early
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-14
block: 26630000
contract:
  address: "0x86ffb7988913e85a5a07d459a5165ab1273cfe62"
  name: "BlokyzMint"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x86ffb7988913e85a5a07d459a5165ab1273cfe62#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xceda4370bfb07d1ffb3da41febabf1c852ce4488"
value:
  usd: 9821
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Redeploy the raffle against a coordinator that verifies a post-quantum VRF
evidence_level: source
checks:
- id: pinned
  source: '0x86ffb7988913e85a5a07d459a5165ab1273cfe62'
  file: BlokyzMint.sol
  line: 477
  has: "if (address(s_vrfCoordinator) != PINNED_VRF_COORDINATOR) revert CoordinatorChanged();"
  says: requests only run against the coordinator pinned at construction, and nothing rewrites it
  for:
  - what
  - action
  - evidence-1
  - justification
- id: seed
  source: '0x86ffb7988913e85a5a07d459a5165ab1273cfe62'
  file: BlokyzMint.sol
  line: 504
  has: "raffleSeed = seed;"
  says: the coordinator's word becomes the raffle seed that the allocation is computed from
  for:
  - what
  - evidence-2
- id: whose
  source: '0x86ffb7988913e85a5a07d459a5165ab1273cfe62'
  file: BlokyzMint.sol
  line: 524
  has: "if (refundTotal > totalEntries * entryPrice) revert InvalidAllocation();"
  says: the refund reserve it holds is raffle entrants' entry money
  for:
  - whose
sources:
- who: "skylenet:T-01a27777-2771-7316-8485-a7b96d02c1e2"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related: [vrfcoordinatorv2-5-d7f86b4b-vrf-secp256k1]
---

## What happens

BlokyzMint's raffle turns a Chainlink v2.5 word into the seed for a pre-committed allocator that splits mint allocations and refunds, and the contract holds the refund reserve. A quantum attacker with the oracle key knows the whole allocation before the root is posted.

## Evidence

- Requests are refused unless the coordinator is the one pinned at construction. [BlokyzMint.sol](https://etherscan.io/address/0x86ffb7988913e85a5a07d459a5165ab1273cfe62#code).
- The coordinator's word is stored as the raffle seed. [BlokyzMint.sol](https://etherscan.io/address/0x86ffb7988913e85a5a07d459a5165ab1273cfe62#code).
- The refund reserve it holds is capped by entrants' own entry payments. [BlokyzMint.sol](https://etherscan.io/address/0x86ffb7988913e85a5a07d459a5165ab1273cfe62#code).

## Reviewer notes

### Mechanism

requestRevealSeed (line ~460) and the raffle seed request share _requestRandomWord (line 475), which reverts unless the coordinator equals the immutable PINNED_VRF_COORDINATOR (line 153, set at 305); fulfillRandomWords (line 494) ignores words from any other address (line 500) and stores the seed (raffleSeed line 504, revealSeed line 507). setAllocation (line ~521) posts the Merkle root computed off-chain from (entries, raffleSeed) and openClaims freezes it. The seed is fixed by the key and the request, so the attacker predicts the allocation, not chooses it; the pinned coordinator means no setting can follow a post-quantum coordinator. Ruled out: claiming another wallet's refund or mints (Merkle-gated claims, line 597).

### Checks

- eth_getCode at block 26,630,000: 18,150 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,630,000: 0xceda4370bfb07d1ffb3da41febabf1c852ce4488
- Sourcify/Blockscout/Routescan for 0x86ffb7988913e85a5a07d459a5165ab1273cfe62: verified, name BlokyzMint
- value at block 26,630,000: 6.81 ETH + 0 priced tokens = $9,821

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.

### Questions

- Which team runs Blokyz? The verified source names no operator.

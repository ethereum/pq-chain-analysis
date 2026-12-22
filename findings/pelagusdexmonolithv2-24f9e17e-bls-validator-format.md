---
id: pelagusdexmonolithv2-24f9e17e-bls-validator-format
format: 2
title: Pelagus DEX cannot prove validator slashings once records gain a ninth field
status: confirmed
severity: MEDIUM
justification: Slashing proofs stop at the fork; no function can change the field index and only guardian reserves back its pools.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x24f9e17e4b2c295fabe22e44b91c938e8eb26cb4"
  name: "PelagusDexMonolithV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x24f9e17e4b2c295fabe22e44b91c938e8eb26cb4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Redeploy the DEX with a slashing proof for the nine-field record before its guardian opens pools.
evidence_level: source
checks:
- id: slashed-index
  source: '0x24f9e17e4b2c295fabe22e44b91c938e8eb26cb4'
  file: src/PelagusDexMonolithV2.sol
  line: 278
  has: 'require((validatorSlashedGIndex & 7) == 3, "PELAGUS: GIndex not Validator.slashed field");'
  says: a slashing proof must point at the fourth of eight fields of a validator record
  for:
  - what
  - evidence-1
- id: true-leaf
  source: '0x24f9e17e4b2c295fabe22e44b91c938e8eb26cb4'
  file: src/PelagusDexMonolithV2.sol
  line: 295
  has: bytes32 sszTrueLeaf = bytes32(uint256(1) << 248);
  says: the proven leaf must be the boolean true
  for:
  - what
- id: beacon-roots
  source: '0x24f9e17e4b2c295fabe22e44b91c938e8eb26cb4'
  file: src/PelagusDexMonolithV2.sol
  line: 16
  has: address public constant BEACON_ROOTS = 0x000F3df6D732807Ef1319fB7B8bB8522d0Beac02;
  says: proofs are checked against EIP-4788 beacon block roots
  for:
  - what
- id: step-down
  source: '0x24f9e17e4b2c295fabe22e44b91c938e8eb26cb4'
  file: src/PelagusDexMonolithV2.sol
  line: 309
  has: state.slashingPenaltyBps = 250;
  says: a proven slashing marks the pool's rate down and raises its penalty
  for:
  - what
  - evidence-2
- id: guardian-only-verifier
  source: '0x24f9e17e4b2c295fabe22e44b91c938e8eb26cb4'
  file: src/PelagusDexMonolithV2.sol
  line: 96
  has: function setStarkVerifier(address _starkVerifier) external onlyGuardian {
  says: the guardian can replace only the STARK verifier, not the slashing proof's field index
  for:
  - justification
- id: pool-guardian
  source: '0x24f9e17e4b2c295fabe22e44b91c938e8eb26cb4'
  file: src/PelagusDexMonolithV2.sol
  line: 143
  has: ) external onlyGuardian returns (bytes32 poolId) {
  says: only the guardian can open a pool, whose reserves are locked from its own internal balance
  for:
  - action
- id: stark-verifier-empty
  call: '0x24f9e17e4b2c295fabe22e44b91c938e8eb26cb4'
  fn: starkVerifier()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the aggregate STARK verifier address is 0, so its epoch-sync path is guardian-only today
  for:
  - notes
- id: guardian-balance
  storage: '0x24f9e17e4b2c295fabe22e44b91c938e8eb26cb4'
  slot: '0x5c096eef3322494738c12417a26eb2795a2e0214c313d11dce3109d9ce7a55cb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the guardian's internal ETH balance, which a pool's ETH-side reserves are locked from, is 0
  for:
  - notes
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields
  for:
  - evidence-3
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28e7b-2be0-72dd-9716-1233215a3dcb, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the verified source requires the slashing proof's index to end in field 3 of an eight-leaf record and the proven leaf to be the boolean true, then steps the pool's rate down and sets the penalty; the pinned pq spec gives the record nine fields in a sixteen-leaf tree with slashed fifth, where no leaf equals the true leaf, so every proof fails from the fork; the contract has no upgrade path and its guardian can replace only the STARK verifier, while pools open only through the guardian-only initializePool whose reserves are locked from the guardian's own internal balance; that balance is 0 and the STARK verifier address is 0, so nothing is at stake at the block and the epoch-sync path stays open to the guardian. MEDIUM stands: the fork renders no verdict, never a wrong one. No other card covers this address."
  claims: "f142abd50c02f4eec2c04095aee6e9f2a45f58777aea40b988ef9acf9dc58412"
related: []
---

## What happens

This DEX lets anyone prove a validator's slashing from a beacon block root, which marks the pool's rate down. The proof must point at the slashed flag as the fourth of eight record fields. After EIP-8530 a record has nine fields, so no slashing can be proven, and the contract cannot change.

## Evidence

- The [DEX](https://etherscan.io/address/0x24f9e17e4b2c295fabe22e44b91c938e8eb26cb4#code) accepts a slashing proof only at the fourth of eight validator fields.
- The [DEX](https://etherscan.io/address/0x24f9e17e4b2c295fabe22e44b91c938e8eb26cb4#code) marks the pool's rate down and raises its slashing penalty when such a proof passes.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) a validator holds a 32-byte XMSS key and a new second field, so the slashed flag moves to the fifth.

## Reviewer notes

### Mechanism

proveValidatorSlashing (line 271) takes a generalized index whose low three bits must be 3 (line 278: the slashed field in an eight-leaf record), checks it against the pool's allowed range, and proves the SSZ true leaf (line 295) up to the EIP-4788 parent block root (line 16, _getBeaconRoot at 451). A passing proof steps the pool's base exchange rate down by 0.1% and sets a 250 bps slashing penalty and a circuit breaker (lines 303-312). Under the pq feature the record has nine fields in a sixteen-leaf tree and slashed is the fifth, so an index with low bits 3 points at the effective balance or at padding, and the true leaf never matches there. The contract is not a proxy and its guardian can only replace the STARK verifier (line 96). The aggregate STARK path beside it (verifyAggregateStarkEpochSync, line 315) marks slashing from caller-supplied counts and never reads a validator record; its verifier address reads 0 at the block, so the path is guardian-only today, and after the fork the guardian can still mark a slashing and reset the rate through it. XATU traces show no call to it up to block 26,660,000, so no pool exists yet; the guardian's internal ETH balance is 0 and its battery fee counter still reads its constructor value (checks). The finder's severity question is settled as MEDIUM: the fork renders no verdict, never a wrong one, and pools hold value only through the guardian-only initializePool, whose reserves are the guardian's own.

### Checks

- eth_getCode at block 26,660,000: 19,982 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- internalBalances[guardian][ETH_SENTINEL] at the block: 0 (the sixth storage variable, slot 5; keccak(guardian ++ 5), then keccak(0xEeeE…EEeE ++ that)). A first deposit writes DIRTY_ZERO + amount, so a balance once credited never returns to 0: the guardian never deposited the native ETH a pool's ETH side locks.
- Sourcify/Blockscout/Routescan for 0x24f9e17e4b2c295fabe22e44b91c938e8eb26cb4: verified, name PelagusDexMonolithV2
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source on Etherscan. Deployed at block 26,288,832; XATU traces show no call to it up to block 26,660,000.
- Found from the scan for code that pushes the beacon-roots address. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3678; rating left open as a question.
- 2026-12-19: confirmed for issue #3699, MEDIUM settled: no verdict is rendered, pools hold only the guardian's reserves, and its epoch-sync path can still mark a slashing.

---
id: lightclient-4efb115b-sync-committee-format
format: 2
title: Succinct light client of Ethereum stops verifying at the PQ fork
status: confirmed
severity: MEDIUM
justification: Its proofs commit to the sync committee the fork removes; it has no owner or upgrade, and nothing is locked in it.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4efb115bf84aec3594cdd3da173f92176471e62c"
  name: "LightClient"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4efb115bf84aec3594cdd3da173f92176471e62c#code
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
action: Deploy a light client for the post-quantum chain, and point any reader of this one at it before the fork.
evidence_level: source
checks:
- id: syncsize
  source: "0x4efb115bf84aec3594cdd3da173f92176471e62c"
  file: src/LightClient.sol
  line: 19
  has: "uint256 internal constant SYNC_COMMITTEE_SIZE = 512;"
  says: the committee its circuits commit to is today's 512-member sync committee
  for: [what, evidence-1]
- id: step-commitment
  source: "0x4efb115bf84aec3594cdd3da173f92176471e62c"
  file: src/LightClient.sol
  lines: [101, 103]
  has: "bytes32 syncCommitteePoseidon = syncCommitteePoseidons[period];"
  says: a step is checked against the period's sync-committee Poseidon commitment
  for: [what, evidence-1]
- id: step-proof
  source: "0x4efb115bf84aec3594cdd3da173f92176471e62c"
  file: src/LightClient.sol
  line: 110
  has: "bytes memory output = IFunctionGateway(FUNCTION_GATEWAY_ADDRESS).verifiedCall("
  says: the step's result is a proof the function gateway verified
  for: [what]
- id: step-guards
  source: "0x4efb115bf84aec3594cdd3da173f92176471e62c"
  file: src/LightClient.sol
  lines: [118, 122]
  has: "if (participation < FINALITY_THRESHOLD)"
  says: step requires participation of at least FINALITY_THRESHOLD and a finalized slot above head
  for: [notes]
- id: rotate-guards
  source: "0x4efb115bf84aec3594cdd3da173f92176471e62c"
  file: src/LightClient.sol
  lines: [130, 138]
  has: "bytes32 finalizedHeaderRoot = headers[finalizedSlot];"
  says: rotate needs a stored header and a gateway-verified proof
  for: [notes]
- id: function-ids
  source: "0x4efb115bf84aec3594cdd3da173f92176471e62c"
  file: src/LightClient.sol
  lines: [13, 14]
  has: "bytes32 public immutable STEP_FUNCTION_ID;"
  says: the step and rotate function ids are immutable
  for: [notes, action]
- id: rotate-next
  source: "0x4efb115bf84aec3594cdd3da173f92176471e62c"
  file: src/LightClient.sol
  line: 145
  has: "setSyncCommitteePoseidon(nextPeriod, syncCommitteePoseidon);"
  says: a rotate stores the next period's sync-committee commitment
  for: [evidence-1]
- id: source-chain
  call: "0x4efb115bf84aec3594cdd3da173f92176471e62c"
  fn: SOURCE_CHAIN_ID()(uint32)
  is: 1
  says: the light client follows Ethereum mainnet
  for: [what, evidence-2]
- id: genesis-root
  call: "0x4efb115bf84aec3594cdd3da173f92176471e62c"
  fn: GENESIS_VALIDATORS_ROOT()(bytes32)
  is: "0x4b363db94e286120d76eb905340fdd4e54bfe9f06bf33ff6cf5ad27f511bfe95"
  says: its genesis validators root is Ethereum mainnet's
  for: [evidence-2]
- id: head
  call: "0x4efb115bf84aec3594cdd3da173f92176471e62c"
  fn: head()(uint256)
  is: 7965408
  says: the last slot it stored
  for: [notes]
- id: head-time
  call: "0x4efb115bf84aec3594cdd3da173f92176471e62c"
  fn: timestamps(uint256)(uint256)
  args: [7965408]
  is: 1702410299
  says: that head was stored on 2023-12-12
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x4efb115bf84aec3594cdd3da173f92176471e62c"]
  is: "0"
  says: the light client holds no ETH at the block
  for: [justification, notes]
- id: gateway-impl
  storage: "0x6e4f1e9ea315ebfd69d18c2db974eef6105fb803"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x504565337a0298907b301f3cd4919312969774b1"
  says: the function gateway's implementation is the SuccinctGateway source read here
  for: [notes]
- id: gateway-fulfill
  source: "0x504565337a0298907b301f3cd4919312969774b1"
  file: src/SuccinctGateway.sol
  lines: [214, 235]
  has: "function fulfillCall("
  says: fulfillCall is permissionless, verifies a proof and calls the light client
  for: [notes]
- id: step-verifier
  call: "0x6e4f1e9ea315ebfd69d18c2db974eef6105fb803"
  fn: "verifiers(bytes32)(address)"
  args: ["0xc7e13ba912a18fc047292e7698bb2af9c8a2eb901886a785b2cb4b9fd2394573"]
  is: "0x65ab0cb479cd0394b14281257109d963c5914ee3"
  says: the gateway still routes the step function id to a verifier
  for: [notes]
- id: rotate-verifier
  call: "0x6e4f1e9ea315ebfd69d18c2db974eef6105fb803"
  fn: "verifiers(bytes32)(address)"
  args: ["0x22405eefd595d2057393ef9c27a3694839a58b5121cac7e41ed9123a56930c8b"]
  is: "0x32d26819e5f31551c1b78da949be312d023458ea"
  says: the gateway still routes the rotate function id to a verifier
  for: [notes]
- id: circuit-bls
  ref: https://github.com/succinctlabs/eth-proof-of-consensus/blob/8324740832ffd18baf7984b99222f140b278d17d/circuits/circuits/assert_valid_signed_header.circom#L7-L18
  says: the step circuit verifies a BLS12-381 aggregate signature from the sync committee over the beacon header
  for: [what, justification, notes]
- id: pq-fork
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: at the fork the beacon block drops the sync aggregate, the state drops its sync committees, and validators take 32-byte XMSS keys
  for: [what, evidence-3, justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a291c0-44c3-74b7-9fb9-974c383aee5f, Amazon Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: step and rotate verify gateway proofs of the sync committee's BLS signature (LightClient.sol 101-145), which EIP-8530 removes; no owner or upgrade, and both function ids still have gateway verifiers, so it is dormant, not closed."
  claims: "022c032864ea6974523fc5b23f0da35dd63c94e6e9724173b7e52bca10fbe754"
related:
- lightclient-53fd3133-sync-committee-format
---

## What happens

This light client stores Ethereum mainnet headers and state roots from proofs, through Succinct's function gateway, that its sync committee signed them. The post-quantum fork drops sync committees, so no post-fork step or rotate can be proved and the client stops at the last pre-fork slot.

## Evidence

- In the [verified source](https://etherscan.io/address/0x4efb115bf84aec3594cdd3da173f92176471e62c#code), step checks a proof against the period's sync-committee commitment, and rotate stores the next one (512 members).
- Its source chain is 1 and its genesis validators root is Ethereum mainnet's ([code](https://etherscan.io/address/0x4efb115bf84aec3594cdd3da173f92176471e62c#code)).
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md) the beacon block drops the sync aggregate and the state drops its sync committees.

## Reviewer notes

### Mechanism

step (101) is permissionless: it reads the period's sync-committee Poseidon commitment (103), takes the finalized header, state root and participation from a proof the function gateway verified for STEP_FUNCTION_ID (110), requires participation of at least FINALITY_THRESHOLD (118) and a finalized slot above head (122), then stores the roots. rotate (130) needs a stored header (132), a gateway-verified proof for ROTATE_FUNCTION_ID (138), and a next period with no commitment yet (180). SYNC_COMMITTEE_SIZE = 512 (19). There is no owner, admin or upgrade path, and both function ids are immutable. The gateway's fulfillCall is permissionless (SuccinctGateway.sol 214-235), and both function ids still have registered verifiers at the block, so a valid proof reopens the path: the client is dormant, not closed. Its circuit verifies a BLS12-381 aggregate signature from the sync committee over the beacon header. After EIP-8530 there is no sync committee or aggregate to prove, so the head stops at the last pre-fork slot. Rated MEDIUM: no update path, the function dies, and the client holds no ETH.

### Checks

- eth_getCode at block 26,660,000: 3,332 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x4efb115bf84aec3594cdd3da173f92176471e62c: verified, name LightClient
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- head 7,965,408 stored at timestamp 1702410299 (2023-12-12); the finder's XATU read shows no call since block 19,000,000, and its function gateway's last transaction was at block 19,000,964
- gateway verifiers at the block: step 0x65ab0cb4…4ee3, rotate 0x32d26819…58ea; fulfillCall is permissionless, so a valid proof reopens the path
- No reader found in public code, and no call in the finder's XATU window. Kept as a standalone light client any contract may read, following lightclient-80403170
- Same source as lightclient-53fd3133-sync-committee-format (byte-identical LightClient.sol), different runtime code (immutables)

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the light-client selector scan of #3830.
- 2026-12-20: confirmed for #3881 by skylenet:T-01a291c0-44c3-74b7-9fb9-974c383aee5f; added the circuit's BLS reference, the head time and the gateway verifier checks, and settled the reader question by the standalone-system precedent of lightclient-80403170.
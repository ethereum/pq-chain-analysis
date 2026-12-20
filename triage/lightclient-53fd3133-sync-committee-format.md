---
id: lightclient-53fd3133-sync-committee-format
format: 2
title: Succinct light client of Ethereum stops verifying at the PQ fork
status: candidate
severity: MEDIUM
justification: Its proofs commit to the sync committee the fork removes; it has no owner or upgrade, and nothing is locked in it.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  name: "LightClient"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x53fd3133bef76dda3ca18fb24769ebe59e28bb24#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy a light client for the post-quantum chain, and point any reader of this one at it before the fork.
evidence_level: source
checks:
- id: syncsize
  source: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  file: src/LightClient.sol
  line: 19
  has: "uint256 internal constant SYNC_COMMITTEE_SIZE = 512;"
  says: the committee its circuits commit to is today's 512-member sync committee
  for: [what, evidence-1]
- id: step-commitment
  source: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  file: src/LightClient.sol
  lines: [101, 103]
  has: "bytes32 syncCommitteePoseidon = syncCommitteePoseidons[period];"
  says: a step is checked against the period's sync-committee Poseidon commitment
  for: [what, evidence-1]
- id: step-proof
  source: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  file: src/LightClient.sol
  line: 110
  has: "bytes memory output = IFunctionGateway(FUNCTION_GATEWAY_ADDRESS).verifiedCall("
  says: the step's result is a proof the function gateway verified
  for: [what]
- id: rotate-next
  source: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  file: src/LightClient.sol
  line: 145
  has: "setSyncCommitteePoseidon(nextPeriod, syncCommitteePoseidon);"
  says: a rotate stores the next period's sync-committee commitment
  for: [evidence-1]
- id: source-chain
  call: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  fn: SOURCE_CHAIN_ID()(uint32)
  is: 1
  says: the light client follows Ethereum mainnet
  for: [what, evidence-2]
- id: genesis-root
  call: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  fn: GENESIS_VALIDATORS_ROOT()(bytes32)
  is: "0x4b363db94e286120d76eb905340fdd4e54bfe9f06bf33ff6cf5ad27f511bfe95"
  says: its genesis validators root is Ethereum mainnet's
  for: [evidence-2]
- id: head
  call: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  fn: head()(uint256)
  is: 7634848
  says: the last slot it stored
  for: [notes]
- id: pq-fork
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: at the fork the beacon block drops the sync aggregate, the state drops its sync committees, and validators take 32-byte XMSS keys
  for: [what, evidence-3, justification]
- id: whose
  source: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  file: src/LightClient.sol
  line: 4
  has: "import {IFunctionGateway} from \"succinctx/interfaces/IFunctionGateway.sol\";"
  says: the light client is built on Succinct's function gateway and holds no users' funds
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related:
- lightclient-4efb115b-sync-committee-format
---

## What happens

This light client stores Ethereum mainnet headers and state roots from proofs, through Succinct's function gateway, that its sync committee signed them. At the post-quantum fork the chain drops sync committees, so no new step or rotate can be proved and the client stops advancing.

## Evidence

- In the [verified source](https://etherscan.io/address/0x53fd3133bef76dda3ca18fb24769ebe59e28bb24#code), step checks a proof against the period's sync-committee commitment, and rotate stores the next one (512 members).
- Its source chain is 1 and its genesis validators root is Ethereum mainnet's ([code](https://etherscan.io/address/0x53fd3133bef76dda3ca18fb24769ebe59e28bb24#code)).
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md) the beacon block drops the sync aggregate and the state drops its sync committees.

## Reviewer notes

### Mechanism

step (LightClient.sol 101) is permissionless: it reads the period's sync-committee Poseidon commitment (103) and takes the finalized header and state root from a proof the function gateway verified (verifiedCall, 110), with a participation threshold. rotate (130) stores the next period's commitment (145). SYNC_COMMITTEE_SIZE = 512 (19). The contract has no owner and no upgrade path. After EIP-8530 there is no sync committee or sync aggregate to prove, so headers and executionStateRoots stop at the last pre-fork slot. Rated MEDIUM by the protocol-change table: no update path, and the function dies with nothing locked in it.

### Checks

- eth_getCode at block 26,660,000: 3,332 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x53fd3133bef76dda3ca18fb24769ebe59e28bb24: verified, name LightClient
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Dormant: XATU shows no call to this address since block 19,000,000, and its function gateway 0x6e4f…b803 (a proxy) had one transaction in that time, at block 19,000,964. Its head is slot 7,634,848. A step or rotate needs only a proof the gateway verifies, so the path can be reopened; it is not closed for good.
- Same source as lightclient-4efb115b-sync-committee-format (byte-identical LightClient.sol), different runtime code (immutables).

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the light-client selector scan of #3830.

### Questions

- Does any contract read this light client's headers or state roots? XATU shows no calls to it since block 19,000,000; if nothing reads it, should a dormant client with no reader keep a card, as the frozen PLONK gateway did on #3763?

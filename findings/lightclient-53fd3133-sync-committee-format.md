---
id: lightclient-53fd3133-sync-committee-format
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
- id: step-guards
  source: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  file: src/LightClient.sol
  lines: [118, 122]
  has: "if (participation < FINALITY_THRESHOLD)"
  says: step requires participation of at least FINALITY_THRESHOLD and a finalized slot above head
  for: [notes]
- id: rotate-guards
  source: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  file: src/LightClient.sol
  lines: [130, 138]
  has: "bytes32 finalizedHeaderRoot = headers[finalizedSlot];"
  says: rotate needs a stored header and a gateway-verified proof
  for: [notes]
- id: function-ids
  source: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  file: src/LightClient.sol
  lines: [13, 14]
  has: "bytes32 public immutable STEP_FUNCTION_ID;"
  says: the step and rotate function ids are immutable
  for: [notes, action]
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
- id: head-time
  call: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  fn: timestamps(uint256)(uint256)
  args: [7634848]
  is: 1698453983
  says: that head was stored on 2023-10-28
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"]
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
  args: ["0xaf44af6890508b3b7f6910d4a4570a0d524769a23ce340b2c7400e140ad168ab"]
  is: "0xbb51bd3b17f69e7f38fdde9ae0f190f06767ea00"
  says: the gateway still routes the step function id to a verifier
  for: [notes]
- id: rotate-verifier
  call: "0x6e4f1e9ea315ebfd69d18c2db974eef6105fb803"
  fn: "verifiers(bytes32)(address)"
  args: ["0x9aed23f9e6e8f8b98751cf508069b5b7f015d4d510b6a4820d41ba1ce88190d9"]
  is: "0xb1520b5296288923a6b2cb58f7bf1f45a3f3a4b0"
  says: the gateway still routes the rotate function id to a verifier
  for: [notes]
- id: reader
  call: "0x36dc98232e783da2b959e84737d42ddd8cd4f893"
  fn: lightClient()(address)
  is: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  says: a Nouns raffle reads this light client
  for: [evidence-2, notes]
- id: reader-2
  call: "0x525eddf28e0e275802d1e3cbfe2ad2775f3d9456"
  fn: lightClient()(address)
  is: "0x53fd3133bef76dda3ca18fb24769ebe59e28bb24"
  says: a second Nouns raffle reads it too
  for: [notes]
- id: reader-source
  source: "0x36dc98232e783da2b959e84737d42ddd8cd4f893"
  file: src/NounsRaffle.sol
  lines: [174, 177]
  has: "uint256 head = lightClient.head();"
  says: the raffle reads the client's head and header to run a raffle
  for: [evidence-2, notes]
- id: reader-source-2
  source: "0x525eddf28e0e275802d1e3cbfe2ad2775f3d9456"
  file: src/NounsRaffle.sol
  lines: [174, 177]
  has: "uint256 head = lightClient.head();"
  says: the second raffle reads the client's head and header too
  for: [notes]
- id: reader-used
  call: "0x36dc98232e783da2b959e84737d42ddd8cd4f893"
  fn: raffleCompleted(uint64)(bool)
  args: [0]
  is: true
  says: the first raffle completed a draw
  for: [notes]
- id: reader-used-2
  call: "0x525eddf28e0e275802d1e3cbfe2ad2775f3d9456"
  fn: raffleCompleted(uint64)(bool)
  args: [2]
  is: true
  says: the second raffle completed its third draw
  for: [notes]
- id: reader-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x36dc98232e783da2b959e84737d42ddd8cd4f893"]
  is: "0"
  says: the first raffle holds no ETH at the block
  for: [notes]
- id: reader-balance-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x525eddf28e0e275802d1e3cbfe2ad2775f3d9456"]
  is: "0"
  says: the second raffle holds no ETH at the block
  for: [notes]
- id: reader-rescue
  source: "0x36dc98232e783da2b959e84737d42ddd8cd4f893"
  file: src/NounsRaffle.sol
  lines: [259, 264]
  has: "function emergency() external onlyOwner"
  says: the raffle's owner can withdraw its balance, so nothing is locked there
  for: [justification, notes]
- id: reader-rescue-2
  source: "0x525eddf28e0e275802d1e3cbfe2ad2775f3d9456"
  file: src/NounsRaffle.sol
  lines: [259, 264]
  has: "function emergency() external onlyOwner"
  says: the second raffle's owner can withdraw its balance too
  for: [justification, notes]
- id: reader-repoint
  source: "0x36dc98232e783da2b959e84737d42ddd8cd4f893"
  file: src/NounsRaffle.sol
  lines: [274, 276]
  has: "function upgradeLightClient(address _lightClient) external onlyOwner"
  says: the raffle's owner can point it at a post-quantum light client
  for: [action, notes]
- id: reader-repoint-2
  source: "0x525eddf28e0e275802d1e3cbfe2ad2775f3d9456"
  file: src/NounsRaffle.sol
  lines: [274, 276]
  has: "function upgradeLightClient(address _lightClient) external onlyOwner"
  says: the second raffle's owner can point it at a post-quantum light client too
  for: [action, notes]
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
  claims: "6be5a95c179b38a210e6b045811aec0b8fb26e830b193a41b2dc53fb0dc1a021"
related:
- lightclient-4efb115b-sync-committee-format
---

## What happens

This light client stores Ethereum mainnet headers and state roots from proofs, through Succinct's function gateway, that its sync committee signed them. The post-quantum fork drops sync committees, so no post-fork step or rotate can be proved and the client stops at the last pre-fork slot.

## Evidence

- In the [verified source](https://etherscan.io/address/0x53fd3133bef76dda3ca18fb24769ebe59e28bb24#code), step checks a proof against the period's sync-committee commitment, and rotate stores the next one (512 members).
- Its source chain is 1 and its genesis validators root is Ethereum mainnet's ([code](https://etherscan.io/address/0x53fd3133bef76dda3ca18fb24769ebe59e28bb24#code)); two Nouns raffles read its head and headers.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md) the beacon block drops the sync aggregate and the state drops its sync committees.

## Reviewer notes

### Mechanism

step (101) is permissionless: it reads the period's sync-committee Poseidon commitment (103), takes the finalized header, state root and participation from a proof the function gateway verified for STEP_FUNCTION_ID (110), requires participation of at least FINALITY_THRESHOLD (118) and a finalized slot above head (122), then stores the roots. rotate (130) needs a stored header (132), a gateway-verified proof for ROTATE_FUNCTION_ID (138), and a next period with no commitment yet (180). SYNC_COMMITTEE_SIZE = 512 (19). There is no owner, admin or upgrade path, and both function ids are immutable. The gateway's fulfillCall is permissionless (SuccinctGateway.sol 214-235), and both function ids still have registered verifiers at the block, so a valid proof reopens the path: the client is dormant, not closed. Its circuit verifies a BLS12-381 aggregate signature from the sync committee over the beacon header. After EIP-8530 there is no sync committee or aggregate to prove, so the head stops at the last pre-fork slot. Two Nouns raffles read head() and headers(head) in startRaffle and have completed draws. Their owner can withdraw with emergency() and repoint them with upgradeLightClient(), so nothing is locked on the reader side. Rated MEDIUM: no update path, the function dies, and the client holds no ETH.

### Checks

- eth_getCode at block 26,660,000: 3,332 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x53fd3133bef76dda3ca18fb24769ebe59e28bb24: verified, name LightClient
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- head 7,634,848 stored at timestamp 1698453983 (2023-10-28); the finder's XATU read shows no call since block 19,000,000, and its function gateway's last transaction was at block 19,000,964
- gateway verifiers at the block: step 0xbb51bd3b…ea00, rotate 0xb1520b52…a4b0; fulfillCall is permissionless, so a valid proof reopens the path
- Nouns raffles 0x36Dc…f893 and 0x525E…9456 both return this light client from lightClient(); the first completed raffle 0, the second raffles 0-2
- emergency() returns a raffle's balance to its owner and upgradeLightClient() repoints the reader, so nothing is locked on the reader side
- Same source as lightclient-4efb115b-sync-committee-format (byte-identical LightClient.sol), different runtime code (immutables)

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the light-client selector scan of #3830.
- 2026-12-20: confirmed for #3881 by skylenet:T-01a291c0-44c3-74b7-9fb9-974c383aee5f; added the circuit's BLS reference, the head time, the gateway verifier checks and the two Nouns raffle readers, and settled the reader question.
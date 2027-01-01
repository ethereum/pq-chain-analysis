---
id: spotvault-2e7df4fa-sp1-proof-release
format: 2
title: Derive collateral vault releases funds on forgeable BN254 pairing proofs
status: confirmed
severity: MEDIUM
justification: A false SP1 proof releases what the vault holds; the fix is a new proof system the owner switches to.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x2e7df4faf35a1599979c7e764444e112d936ec42"
  name: "SpotVault"
  project: derive
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2e7df4faf35a1599979c7e764444e112d936ec42#code
  proxy_of: "0x5d6d9d01a79625d5175d68a4b7eb1ff390438245"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4ecbfabf336a757fe82898e0e1083a6cbb042c3d"
value:
  usd: 101020426
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the batch proof to a post-quantum proof system, then point the verifier at it.
evidence_level: source
checks:
- id: project
  source: '0x5d6d9d01a79625d5175d68a4b7eb1ff390438245'
  file: SpotVault.sol
  line: 9
  has: Shared escrow for most registered assets in the Derive Protocol.
  says: the vault's verified source names it Derive's shared escrow
  for: [project, what]
- id: vault-approves
  source: '0x5d6d9d01a79625d5175d68a4b7eb1ff390438245'
  file: SpotVault.sol
  line: 34
  has: IERC20(token).forceApprove(OUTBOX, type(uint256).max);
  says: the vault lets its outbox spend each approved token without limit
  for: [what, evidence-1]
- id: vault-outbox
  call: '0x2e7df4faf35a1599979c7e764444e112d936ec42'
  fn: OUTBOX()(address)
  is: '0x7c743d79c9c595ce332314503d84cbbb4e85fa63'
  says: the vault's outbox is WithdrawalOutbox 0x7c743d79
  for: [what, notes]
- id: usdc-config
  call: '0x7c743d79c9c595ce332314503d84cbbb4e85fa63'
  fn: assetConfig(address)((address,uint64,address,uint8))
  args: ['0x57b03e14d409adc7fab6cfc44b5886cad2d5f02b']
  is: ['0x2e7df4faf35a1599979c7e764444e112d936ec42', 1000000, '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48', 6]
  says: the outbox pays the USDC asset from this vault
  for: [what, notes]
- id: usdc-allowance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args: ['0x2e7df4faf35a1599979c7e764444e112d936ec42', '0x7c743d79c9c595ce332314503d84cbbb4e85fa63']
  is: 115792089237316195423570985008687907853269984665640564039457583803024667647634
  says: the outbox may spend practically all of the vault's USDC
  for: [what, notes]
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0x2e7df4faf35a1599979c7e764444e112d936ec42']
  is: 45842339263653
  says: USDC held by the vault, in raw token units
  for: [notes]
- id: deposit
  source: '0x42fd440db1b84e95b4ab6a8ec5fc3073b1c0a4e5'
  file: OnchainActionManager.sol
  line: 252
  has: IERC20(cfg.token).safeTransferFrom(msg.sender, address(cfg.vault), amount);
  says: a user's deposit is pulled from the user into the asset's vault
  for: [whose, what]
- id: outbox-only-app
  source: '0xda213f6af45a7d6dc728bab03fa4a1d81ff2b418'
  file: WithdrawalOutbox.sol
  line: 397
  has: if (msg.sender != VERIFIABLE_APP) revert NotVerifiableApp(msg.sender);
  says: only the VerifiableApp may hand the outbox withdrawals to pay
  for: [what, notes]
- id: outbox-app
  call: '0x7c743d79c9c595ce332314503d84cbbb4e85fa63'
  fn: VERIFIABLE_APP()(address)
  is: '0xd330145c17fb6ef2a21acf1275ce683a305f58bb'
  says: the outbox's VerifiableApp is 0xd330145c
  for: [what, notes]
- id: outbox-pays
  source: '0xda213f6af45a7d6dc728bab03fa4a1d81ff2b418'
  file: WithdrawalOutbox.sol
  line: 729
  has: IERC20(token).safeTransferFrom(address(cfg.vault), recipient, amount);
  says: the outbox pays a withdrawal from the asset's vault to its recipient
  for: [what, evidence-1]
- id: app-verify
  source: '0x3d35ca539242a2b5f7a08340f8b96006edeb91cb'
  file: VerifiableApp.sol
  line: 311
  has: ISP1Verifier(verifier).verifyProof(programVKey, publicValues, proofBytes);
  says: a batch's withdrawals pass only with an SP1 proof checked by the stored verifier
  for: [what, evidence-2]
- id: app-executes
  source: '0x3d35ca539242a2b5f7a08340f8b96006edeb91cb'
  file: VerifiableApp.sol
  line: 335
  has: WITHDRAWAL_OUTBOX.executeWithdrawals(withdrawals);
  says: after the proof passes, the batch's withdrawals go to the outbox
  for: [what, evidence-1]
- id: app-verifier
  call: '0xd330145c17fb6ef2a21acf1275ce683a305f58bb'
  fn: verifier()(address)
  is: '0x3b6041173b80e77f038f3f2c0f9744f04837185e'
  says: the VerifiableApp's verifier is Succinct's SP1 gateway 0x3b604117
  for: [what, evidence-2]
- id: batch-tx
  tx: '0xefba84c32b236bd6ac730db49fd39e3ac11653016afd236f9fe77561dc0531db'
  to: '0xd330145c17fb6ef2a21acf1275ce683a305f58bb'
  ok: true
  says: a batch with one USDC withdrawal passed; its proof starts with the selector 0x5a093a2f
  for: [what, notes]
- id: route
  call: '0x3b6041173b80e77f038f3f2c0f9744f04837185e'
  fn: routes(bytes4)(address,bool)
  args: ['0x5a093a2f']
  is: ['0xc3c6dddac8829b233dc6536ec024775a57b0af2a', false]
  says: the gateway routes that selector to the v6.1.0 Plonk verifier, unfrozen
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xc3c6dddac8829b233dc6536ec024775a57b0af2a'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 Plonk verifier's code embeds BN254's base field modulus
  for: [what, evidence-2, justification]
- id: live
  logs: '0xd330145c17fb6ef2a21acf1275ce683a305f58bb'
  topic: '0x841c9c620ba819915a46b23d716aa62ce2a7064095cf2446cd94a780f678a451'
  from: 26640001
  min: 1
  says: batches were submitted in the 1,000 blocks to the block
  for: [what, notes]
- id: submitter-gate
  source: '0x3d35ca539242a2b5f7a08340f8b96006edeb91cb'
  file: VerifiableApp.sol
  line: 257
  has: if (submitter != address(0) && msg.sender != submitter) {
  says: while a batch submitter is set, only it may submit a batch
  for: [notes]
- id: submitter
  call: '0xd330145c17fb6ef2a21acf1275ce683a305f58bb'
  fn: batchSubmitter()(address)
  is: '0x000000c88c2c8a7f8317783f2268eb2b9b41257e'
  says: the batch submitter is 0x000000c8
  for: [notes]
- id: submitter-key
  code: '0x000000c88c2c8a7f8317783f2268eb2b9b41257e'
  is: empty
  says: the batch submitter is a key, not a contract
  for: [notes]
- id: stall
  call: '0xd330145c17fb6ef2a21acf1275ce683a305f58bb'
  fn: submitterStallTimeout()(uint64)
  is: 2419200
  says: anyone may remove the submitter once an L1 action waits 28 days
  for: [notes]
- id: throttle
  call: '0x7c743d79c9c595ce332314503d84cbbb4e85fa63'
  fn: throttleFor(address,address)((uint64,uint64,uint64,uint64))
  args: ['0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000']
  is: [2000000000000, 277777777, 1989448000219, 1797401423]
  says: the global limit holds $2 million and refills about $1 million an hour
  for: [notes]
- id: over-limit-queued
  source: '0xda213f6af45a7d6dc728bab03fa4a1d81ff2b418'
  file: WithdrawalOutbox.sol
  line: 450
  has: if (remaining > 0) _enqueueInto(b, bR, bA, w, id, remaining);
  says: the part above the limit is queued for later payment, not refused
  for: [notes]
- id: pause
  source: '0xda213f6af45a7d6dc728bab03fa4a1d81ff2b418'
  file: WithdrawalOutbox.sol
  line: 189
  has: if (!pausers[msg.sender] && msg.sender != guardian && msg.sender != owner()) revert NotPauser();
  says: a pauser, the guardian or the owner can pause payouts
  for: [notes]
- id: pause-queues
  source: '0xda213f6af45a7d6dc728bab03fa4a1d81ff2b418'
  file: WithdrawalOutbox.sol
  lines: [434, 437]
  has: "if (paused()) {"
  says: while payouts are paused, an order joins the queue and isn't refused
  for: [what, notes]
- id: pause-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/eb5feda2eeb0149f948ba2e3462c76d1c9841b48/derive-pause/README.md
  says: "the run on a fork: a false order for 60 million USDC sent while paused stays queued for 30 days and is paid once the owner unpauses"
  for: [what, notes]
- id: not-paused
  call: '0x7c743d79c9c595ce332314503d84cbbb4e85fa63'
  fn: paused()(bool)
  is: false
  says: payouts are not paused
  for: [notes]
- id: set-verifier
  source: '0x3d35ca539242a2b5f7a08340f8b96006edeb91cb'
  file: VerifiableApp.sol
  line: 148
  has: function setVerifier(address newVerifier, bytes32 newProgramVKey) external onlyOwner {
  says: the owner can replace the verifier and the program key
  for: [justification, action, notes]
- id: app-owner
  call: '0xd330145c17fb6ef2a21acf1275ce683a305f58bb'
  fn: owner()(address)
  is: '0x62c004a89edbd7becbdf54e14779b7e7f5b390f7'
  says: the VerifiableApp's owner is the Safe 0x62c004a8
  for: [justification, notes]
- id: celestia
  source: '0x3d35ca539242a2b5f7a08340f8b96006edeb91cb'
  file: VerifiableApp.sol
  line: 277
  has: 'Bind the proof to Celestia DA: the guest proved (in-circuit) a light-client'
  says: the contract expects the proven program to run a Celestia light-client step
  for: [notes]
- id: validator-set-comment
  source: "0x3d35ca539242a2b5f7a08340f8b96006edeb91cb"
  file: VerifiableApp.sol
  lines: [104, 105]
  has: "forging one takes the same ≥⅓ of the"
  says: the contract's comment says forging a Celestia header takes a third of the anchor's validator set
  for: [notes]
- id: unpriced-drv
  call: "0xb1d1eae60eea9525032a6dcb4c1ce336a1de71be"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2e7df4faf35a1599979c7e764444e112d936ec42"]
  at: 26700000
  is: "103937400406026362890092570"
  says: "at block 26,700,000 it holds 103,937,400.41 DRV"
  for: [evidence-3, notes]
- id: unpriced-khype
  call: "0x319053b625e598994dd1179948771a4c2f66b873"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2e7df4faf35a1599979c7e764444e112d936ec42"]
  at: 26700000
  is: "373011078418845830873677"
  says: "at block 26,700,000 it holds 373,011.08 kHYPE"
  for: [evidence-3, notes]
- id: unpriced-hype
  call: "0x0762365e088fb8d285b295d782bb7b23690713e2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2e7df4faf35a1599979c7e764444e112d936ec42"]
  at: 26700000
  is: "215031538029851986128128"
  says: "at block 26,700,000 it holds 215,031.54 HYPE"
  for: [evidence-3, notes]
- id: sell-drv
  call: "0x52f0e24d1c21c8a0cb1e5a5dd6198556bd9e1203"
  data: "0xaa9d21cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b1d1eae60eea9525032a6dcb4c1ce336a1de71be0000000000000000000000000000000000000000000000000000000000003a98000000000000000000000000000000000000000000000000000000000000012c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000055f999c42174609462001a00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  is: "0x0000000000000000000000000000000000000000000000035f6a790f68529c6c00000000000000000000000000000000000000000000000000000000000b316b"
  says: "Uniswap v4's 1.5% ETH pool would pay 62.2 ETH for all of that DRV"
  for: [notes]
- id: second-need
  call: "0x62c004a89edbd7becbdf54e14779b7e7f5b390f7"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one of the two owners of the Safe behind the second route is enough"
  for: [evidence-3, notes]
- id: second-1
  call: "0x4ecbfabf336a757fe82898e0e1083a6cbb042c3d"
  fn: "owner()(address)"
  is: "0x62c004a89edbd7becbdf54e14779b7e7f5b390f7"
  says: "the proxy admin obeys the Safe"
  for: [evidence-3, notes]
- id: second-2
  call: "0x466ba3323793c1244563fb81383f92b056d46e75"
  fn: "DELAY()(uint256)"
  is: 604800
  says: "removing the Safe's guard waits seven days, in seconds"
  for: [evidence-3, notes]
- id: second-power
  call: "0x4ecbfabf336a757fe82898e0e1083a6cbb042c3d"
  from: "0x62c004a89edbd7becbdf54e14779b7e7f5b390f7"
  data: "0x9623609d0000000000000000000000002e7df4faf35a1599979c7e764444e112d936ec420000000000000000000000005d6d9d01a79625d5175d68a4b7eb1ff39043824500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "the Safe can replace the vault's code"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0x4ecbfabf336a757fe82898e0e1083a6cbb042c3d"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x9623609d0000000000000000000000002e7df4faf35a1599979c7e764444e112d936ec420000000000000000000000005d6d9d01a79625d5175d68a4b7eb1ff39043824500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: second-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/043d24eaa42e7413c58315dffa305cbf90235254/multisig-power/fork/derive.txt"
  says: "the run on a fork: the forged owner keys take what the contract holds"
  for: [evidence-3, notes]
- id: second-owners
  call: "0x62c004a89edbd7becbdf54e14779b7e7f5b390f7"
  fn: "getOwners()(address[])"
  is: ["0x12d612647e8bcacec9148e477cade67bd07abc78", "0x5f8d40613d49179376a200cc808d322f4331453a"]
  says: "its two owners"
  for: [evidence-3, notes]
- id: second-timelock-wait
  call: "0x12d612647e8bcacec9148e477cade67bd07abc78"
  fn: "getMinDelay()(uint256)"
  is: 86400
  says: "an order waits one day in the timelock"
  for: [evidence-3, notes]
- id: second-timelock-order
  call: "0x12d612647e8bcacec9148e477cade67bd07abc78"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x169a99b9958386a5d91e732ed08b344946a92391"]
  is: true
  says: "the 3-of-5 Safe may place orders there"
  for: [evidence-3, notes]
- id: second-order-threshold
  call: "0x169a99b9958386a5d91e732ed08b344946a92391"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [evidence-3, notes]
- id: second-order-owners
  call: "0x169a99b9958386a5d91e732ed08b344946a92391"
  fn: "getOwners()(address[])"
  is: ["0x6074595197e5637c1b50fde0e6244ff43634289b", "0x7e1fbf7631ecba68d08bc75534c0c56bb5600ad6", "0x1034487e0b3442ab302b8368713773abeeef2e44", "0x192b678f988738e7f5e2641b3ef0cde603566705", "0x87327f19d857ae3530169acea0edd4ab1064229e"]
  says: "its five owners, who also own the 6-of-8 Safe"
  for: [evidence-3, notes]
- id: second-timelock-run-1
  call: "0x12d612647e8bcacec9148e477cade67bd07abc78"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x6074595197e5637c1b50fde0e6244ff43634289b"]
  is: true
  says: "this owner may run an order after the wait"
  for: [evidence-3, notes]
- id: second-timelock-run-2
  call: "0x12d612647e8bcacec9148e477cade67bd07abc78"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x7e1fbf7631ecba68d08bc75534c0c56bb5600ad6"]
  is: true
  says: "this owner may run an order after the wait"
  for: [evidence-3, notes]
- id: second-timelock-run-3
  call: "0x12d612647e8bcacec9148e477cade67bd07abc78"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x1034487e0b3442ab302b8368713773abeeef2e44"]
  is: true
  says: "this owner may run an order after the wait"
  for: [evidence-3, notes]
- id: second-order-guard
  storage: "0x169a99b9958386a5d91e732ed08b344946a92391"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0xe5e3114df218f912f0f03f9b2fad4db8ba7cc1f0"
  says: "the ordering Safe has the same guard"
  for: [evidence-3, notes]
- id: second-part-1-threshold
  call: "0x5f8d40613d49179376a200cc808d322f4331453a"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "six of its owners run a transaction"
  for: [evidence-3, notes]
- id: second-part-1-owners
  call: "0x5f8d40613d49179376a200cc808d322f4331453a"
  fn: "getOwners()(address[])"
  is: ["0x6074595197e5637c1b50fde0e6244ff43634289b", "0x7e1fbf7631ecba68d08bc75534c0c56bb5600ad6", "0x1034487e0b3442ab302b8368713773abeeef2e44", "0x192b678f988738e7f5e2641b3ef0cde603566705", "0x87327f19d857ae3530169acea0edd4ab1064229e", "0x5759c0b7e9dd894c1c4516558ee739746cf43f4f", "0x5b216a8fdf0dc78807730a17edc0374603e3666e", "0x8c9ab48884c20f5760f5ab57cfe0a02b7b43e9c6"]
  says: "its eight owners"
  for: [evidence-3, notes]
- id: second-guard
  storage: "0x62c004a89edbd7becbdf54e14779b7e7f5b390f7"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x000000000000000000000000e5e3114df218f912f0f03f9b2fad4db8ba7cc1f0"
  says: "a transaction guard is set"
  for: [evidence-3, notes]
- id: second-guard-rule
  source: "0xe5e3114df218f912f0f03f9b2fad4db8ba7cc1f0"
  file: "src/CredibleSafeGuard.sol"
  line: 232
  has: "revert NonCredibleBlock();"
  says: "the guard refuses a transaction in a block that is not marked"
  for: [evidence-3, notes]
- id: second-guard-asks
  call: "0xe5e3114df218f912f0f03f9b2fad4db8ba7cc1f0"
  fn: "credibleRegistry()(address)"
  is: "0xbac71fe7a8c78f49eeb2d33b250988224796af70"
  says: "the guard asks this registry whether a block is marked"
  for: [evidence-3, notes]
- id: second-mark-rule
  source: "0xbac71fe7a8c78f49eeb2d33b250988224796af70"
  file: "src/CredibleRegistry.sol"
  line: 206
  has: "onlyRole(CREDIBLE_BUILDER_ROLE)"
  says: "only a listed builder can mark a block"
  for: [evidence-3, notes]
- id: second-module-who
  call: "0x466ba3323793c1244563fb81383f92b056d46e75"
  fn: "recoverer()(address)"
  is: "0x5f8d40613d49179376a200cc808d322f4331453a"
  says: "the 6-of-8 Safe alone can start the removal of the guard"
  for: [evidence-3, notes]
- id: second-module-queue
  call: "0x466ba3323793c1244563fb81383f92b056d46e75"
  data: "0xe10d29ee"
  from: "0x5f8d40613d49179376a200cc808d322f4331453a"
  is: "0x"
  says: "it can start it at any time"
  for: [evidence-3, notes]
- id: second-run-timelock
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c30e19dab47320f06e36fd8f39f982666c597344/multisig-power/fork/derive-timelock.txt"
  says: "the run on a fork: three keys order, wait a day, and empty the vault; two are refused"
  for: [evidence-3, notes]
- id: second-part-1-owner-1
  code: "0x6074595197e5637c1b50fde0e6244ff43634289b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: second-part-1-owner-2
  code: "0x7e1fbf7631ecba68d08bc75534c0c56bb5600ad6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: second-part-1-owner-3
  code: "0x1034487e0b3442ab302b8368713773abeeef2e44"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: second-part-1-owner-4
  code: "0x192b678f988738e7f5e2641b3ef0cde603566705"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: second-part-1-owner-5
  code: "0x87327f19d857ae3530169acea0edd4ab1064229e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: second-part-1-owner-6
  code: "0x5759c0b7e9dd894c1c4516558ee739746cf43f4f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: second-part-1-owner-7
  code: "0x5b216a8fdf0dc78807730a17edc0374603e3666e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: second-part-1-owner-8
  code: "0x8c9ab48884c20f5760f5ab57cfe0a02b7b43e9c6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: limit-cut
  source: "0xda213f6af45a7d6dc728bab03fa4a1d81ff2b418"
  file: src/WithdrawalOutbox.sol
  line: 204
  has: "function setBucketLimit(address recipient, address asset, uint64 capacity, uint64 refillRate)"
  says: "the limit on payouts can be set to less"
  for: [notes]
sources:
- who: "skylenet:T-01a27d94-5486-7730-b069-e2b069b5ca4b"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitBatch verifies SP1 through the gateway's unfrozen route to a BN254 Plonk verifier, then the outbox pays from this vault (unlimited allowance); submitter, bucket and pause only delay"
  claims: "6da8cbdb722eebf0f0e08aefbe99a0183fe4d100f97894891d217e56c601a991"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. The outbox's fixed prices are above the market: DRV 0.373 against 0.327, kHYPE 90 against 70.9, HYPE 87.7 against 69.3. Value and rating unchanged."
  claims: "e9cd7a0779d2386e9d6af9d371ceaf0bfdb44e91187f79f02e2437028460b015"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. The v4 quoter pays 62.2 ETH for all the vault's DRV, the amount its balance check reads. Rest unchanged since my last reading."
  claims: "f92d94a2a69b316faed0fdff77775a55796051da2d316d5a9ee8ad3a0c422dc3"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every second-* check passes (6-of-8 owners, 3-of-5 orderer, 1-day timelock, CredibleSafeGuard with builder-only marking, 7-day guard removal); History and related match the PR head."
  claims: "c61b046e4b03d0f320b02d875fc23fc43824c65a69b4c7619f85128a4c756b58"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pause reading holds: the outbox queues orders while paused (lines 434-437), no function removes them, only the owner unpauses, and anyone then pays the queue; MEDIUM and the rest are unchanged."
  claims: "07162454e259ab205fdb8d79f7c78077feed5eefe12524a280a3e2aaf5e5bc9b"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The new limit-cut check is real (setBucketLimit, line 204, floor $100 an hour) and the Mechanism says 'cut its limit'; nothing else changed except my earlier review entry."
  claims: "4e383a7196b381b99d2626e50f70bfdc07feb7f5bf87e9a03d50478d063532f0"
related: [safe-62c004a8-admin-owner-keys, sp1verifier-c3c6ddda-sp1-verifier, gnosissafe-cafef00d-admin-owner-keys, safe-169a99b9-admin-owner-keys]
---

## What happens

This vault holds the collateral of Derive's exchange. Withdrawals leave it only in batches that carry an SP1 proof, checked by a verifier on the BN254 pairing curve. Whoever forges such a proof pays himself from the vault, within a rate limit. A pause stops payouts, but his orders stay queued.

## Evidence

- The [outbox](https://etherscan.io/address/0xda213f6af45a7d6dc728bab03fa4a1d81ff2b418#code) pays each proven withdrawal from the [vault](https://etherscan.io/address/0x5d6d9d01a79625d5175d68a4b7eb1ff390438245#code), which lets it spend without limit.
- The [VerifiableApp](https://etherscan.io/address/0x3d35ca539242a2b5f7a08340f8b96006edeb91cb#code) checks each batch with SP1's [Plonk verifier](https://etherscan.io/address/0xc3c6dddac8829b233dc6536ec024775a57b0af2a#code), built on BN254.
- It also holds 103.9 million [DRV](https://etherscan.io/token/0xb1d1eae60eea9525032a6dcb4c1ce336a1de71be?a=0x2e7df4faf35a1599979c7e764444e112d936ec42), 373,011 kHYPE and 215,032 HYPE, which have no approved price. A second route: three forged keys behind [the upgrade Safe](https://etherscan.io/address/0x62c004a89edbd7becbdf54e14779b7e7f5b390f7) replace the code [after a day](https://github.com/ethereum/pq-chain-analysis/blob/c30e19dab47320f06e36fd8f39f982666c597344/multisig-power/fork/derive-timelock.txt).

## Reviewer notes

### Mechanism

VerifiableApp 0xd330145c submitBatch checks the batch's SP1 proof through gateway 0x3b604117; the live batches use selector 0x5a093a2f, routed unfrozen to the v6.1.0 Plonk verifier 0xc3c6ddda (BN254). It then calls WithdrawalOutbox 0x7c743d79 executeWithdrawals, which pays each withdrawal from the asset's vault by transferFrom; this vault is the USDC asset's vault and approves the outbox without limit. A false proof can name any recipient and amount. Second checks: only the batch submitter 0x000000c8, a key, submits while set (anyone after an L1 action waits 28 days); a global limit of $2 million refilling about $1 million an hour, with the rest queued and paid later; a pauser, the guardian or the owner can pause payouts, and only the owner unpauses. An order sent while paused still joins the queue, and no function removes it, so the owner must first replace the outbox's code or cut its limit (pause-run). Fix: the owner Safe 0x62c004a8 can call setVerifier, but no post-quantum verifier for this program exists, so the fix is a new proof system and prover first: MEDIUM. VerifiableApp's own comments (lines 104-106) say forging a Celestia header takes a third of the anchor's validator set; this card claims nothing about what the program checks, which is another issue.

The second route: one of two owners is enough for Safe 0x62c004a8. One is a timelock with a one-day wait, ordered by the 3-of-5 Safe 0x169a99b9; each of its five owners may run the order. The other is the 6-of-8 Safe 0x5f8d4061. A guard lets the Safe act only in a block a listed builder has marked; six keys remove the guard after seven days.

### Checks

- EIP-1967 implementation slot at block 26,641,000: 0x5d6d9d01a79625d5175d68a4b7eb1ff390438245
- Sourcify/Blockscout/Routescan for 0x5d6d9d01a79625d5175d68a4b7eb1ff390438245: verified, name SpotVault
- value at block 26,641,000: 0.00 ETH + 11 priced tokens = $101,020,426
- The batch's calldata was decoded with cast: its proof starts with 0x5a093a2f and its one withdrawal names the USDC label 0x57b03e14.
- Whose money: users' deposits (deposit).
- The global bucket is the fallback for a recipient with no bucket of its own; per-recipient buckets were not enumerated.
- DRV, kHYPE and HYPE stay out of the value. Uniswap v4's 1.5% ETH pool would have paid 62.2 ETH for all of the DRV; other pools aren't counted.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for #3056; proposed MEDIUM, as the lead ruled for verifier setters in #2599.
- 2026-12-16: confirmed by casparschwa's agent (#3077). MEDIUM stands: the owner Safe can switch the verifier, but a post-quantum proof system must come first.
- 2026-12-26: unpriced tokens named for #5394; value unchanged.
- 2026-12-31: a second route added (#209): forged owners behind Safe 0x62c004a8 reach the same money. Rating unchanged: they can swap their keys.
- 2027-01-01: what a pause stops, from a run on a fork (#209).

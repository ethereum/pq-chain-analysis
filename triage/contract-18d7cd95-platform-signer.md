---
id: contract-18d7cd95-platform-signer
format: 2
title: Highlight's gasless mechanic mints free on one platform ECDSA key
status: candidate
severity: MEDIUM
justification: A forged executor key mints free tokens on collections using this mechanic; the fix is an upgrade by Highlight's Safe.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0x18d7cd9515cef37be55b35ba08b19a6773a0f803"
  name:
  project: highlight
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x18d7cd9515cef37be55b35ba08b19a6773a0f803#code
  proxy_of: "0x4e889a45401d4fd6968da97bdbd475dcc539613d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the mechanic and MintManager so gasless mints and redemptions are verified with a post-quantum signature scheme.
evidence_level: bytecode
checks:
- id: deployment
  ref: "https://github.com/highlightxyz/hl-evm-contracts/blob/1141c57475e37ab1ab1bf05948d070ad2df1736f/protocol-addresses.json#L26"
  says: Highlight's repository lists this address as its mainnet GaslessMechanic
  for: [project, notes]
- id: redeem-source
  ref: "https://github.com/highlightxyz/hl-evm-contracts/blob/1141c57475e37ab1ab1bf05948d070ad2df1736f/contracts/mint/mechanics/GaslessMechanic.sol#L603-L640"
  says: in Highlight's published source a crosschain redemption is recovered with ECDSA and must come from a platform executor
  for: [what, notes]
- id: sponsor-source
  ref: "https://github.com/highlightxyz/hl-evm-contracts/blob/1141c57475e37ab1ab1bf05948d070ad2df1736f/contracts/mint/mechanics/GaslessMechanic.sol#L307-L360"
  says: in the published source a sponsorship's price and fee are set by an executor-signed config
  for: [notes]
- id: executor-selector
  bytecode: "0x4e889a45401d4fd6968da97bdbd475dcc539613d"
  has: "e2f66b1e"
  says: the deployed implementation contains the isPlatformExecutor selector it calls on MintManager
  for: [what, notes]
- id: sponsor-selector
  selector: "0x4e889a45401d4fd6968da97bdbd475dcc539613d"
  fn: sponsorMints((bytes32,uint256,uint256,uint256,address,address,uint48,uint48),bytes,uint64)
  says: the deployed implementation has sponsorMints
  for: [notes]
- id: sponsor-v2-selector
  selector: "0x4e889a45401d4fd6968da97bdbd475dcc539613d"
  fn: sponsorMintsV2((bytes32,uint256,uint256,address,uint48,uint48,address,uint256,uint64,bytes),bytes)
  says: the deployed implementation has sponsorMintsV2
  for: [notes]
- id: gasless-address
  storage: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  slot: "0xab"
  is: "0x00000000000000000000000018d7cd9515cef37be55b35ba08b19a6773a0f803"
  says: MintManager treats this address as its gasless mechanic
  for: [what, evidence-1]
- id: executor-sender
  source: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  file: contracts/mint/MintManager.sol
  lines: [776, 784]
  has: "if (!_platformExecutors.contains(msgSender)) {"
  says: on mainnet MintManager lets only a platform executor send a mint through the gasless mechanic, and takes no fee there
  for: [what, evidence-1, justification]
- id: executor
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  fn: isPlatformExecutor(address)(bool)
  args: ["0x308c9392223c1e283de54558e99344437ff623d2"]
  is: true
  says: MintManager counts this key as a platform executor
  for: [what, notes]
- id: executor-key
  code: "0x308c9392223c1e283de54558e99344437ff623d2"
  is: empty
  says: the executor is a key with no code
  for: [what, justification]
- id: executor-signed
  nonce: "0x308c9392223c1e283de54558e99344437ff623d2"
  min: 1
  says: the executor key has sent a transaction, so its public key is on chain
  for: [what, notes]
- id: vector
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  data: "0x0410501888f3e514dec22dd55a96f5f95f5db8b8c5cd884a1ad17fde8e3f235f1815947f"
  is: "0x000000000000000000000000cdae9331d1358bbbb80dbac1a2db0d9b89ac9ec1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018d7cd9515cef37be55b35ba08b19a6773a0f803000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: a vector of this mechanic on one collection, registered at MintManager and not paused
  for: [evidence-2, notes]
- id: vector-counts
  call: "0x18d7cd9515cef37be55b35ba08b19a6773a0f803"
  data: "0x0ae9410388f3e514dec22dd55a96f5f95f5db8b8c5cd884a1ad17fde8e3f235f1815947f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  says: that vector allows one per user and has one sponsored and one minted
  for: [evidence-2, notes]
- id: mint-not-executor
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  data: "0xfc2c997188f3e514dec22dd55a96f5f95f5db8b8c5cd884a1ad17fde8e3f235f1815947f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b3d969c4033a637fe97948a1511906872abcc3e889c1ac2a1cb1579ebf48e16144551c889a6312a3a3aed3c9cdbb3158ac25cb22fdd5b3b7d7be6945bcabd2b81b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: a redemption of five tokens sent and signed by a test key that is not an executor is refused with Unauthorized
  for: [what, evidence-1]
- id: mint-forged
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  data: "0xfc2c997188f3e514dec22dd55a96f5f95f5db8b8c5cd884a1ad17fde8e3f235f1815947f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b3d969c4033a637fe97948a1511906872abcc3e889c1ac2a1cb1579ebf48e16144551c889a6312a3a3aed3c9cdbb3158ac25cb22fdd5b3b7d7be6945bcabd2b81b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  override:
    "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e":
      stateDiff:
        "0x54a484523fed5e007a25dfc61bbe7865c08bb4cb99706c4a17aa4fbbd49afe6e": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: with the test key made an executor, its signed redemption mints five tokens on that vector with no payment
  for: [what, evidence-1, evidence-2, justification]
- id: mint-wrong-signer
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  data: "0xfc2c997188f3e514dec22dd55a96f5f95f5db8b8c5cd884a1ad17fde8e3f235f1815947f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d1df42d195575f7c2adf8f150295c89efa9a2b262b5c0757100f56f82fa1ccaa55cba68254bd4abab863d04463ae1e77c9d4754151a041307d07985e4c26cdf31c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  override:
    "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e":
      stateDiff:
        "0x54a484523fed5e007a25dfc61bbe7865c08bb4cb99706c4a17aa4fbbd49afe6e": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0x8baa579f"
  says: the same mint sent by the test key but signed by another key is refused with InvalidSignature
  for: [what, evidence-1]
- id: sponsor-tx
  tx: "0xabbf641bd6e57a78a21de0dff711e5c19685d742e5b9225cfc18818824e88812"
  to: "0x18d7cd9515cef37be55b35ba08b19a6773a0f803"
  ok: true
  says: a sponsorMints call to this address succeeded, for the vector read above
  for: [notes]
- id: owner
  call: "0x18d7cd9515cef37be55b35ba08b19a6773a0f803"
  fn: owner()(address)
  is: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
  says: the owner is Highlight's Safe
  for: [admin, action, notes]
- id: upgrade-by-owner
  call: "0x18d7cd9515cef37be55b35ba08b19a6773a0f803"
  data: "0x3659cfe60000000000000000000000004e889a45401d4fd6968da97bdbd475dcc539613d"
  from: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
  is: "0x"
  says: an upgrade sent by the owner Safe succeeds
  for: [upgradeable, admin, justification, action]
- id: upgrade-by-other
  call: "0x18d7cd9515cef37be55b35ba08b19a6773a0f803"
  data: "0x3659cfe60000000000000000000000004e889a45401d4fd6968da97bdbd475dcc539613d"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "Ownable: caller is not the owner"
  says: the same upgrade from another account is refused
  for: [upgradeable, admin, notes]
- id: safe-threshold
  call: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs two signatures
  for: [notes]
- id: executor-setter
  source: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  file: contracts/mint/MintManager.sol
  line: 581
  has: "function addOrDeprecatePlatformExecutor(address _executor) external onlyOwner {"
  says: MintManager's owner adds or removes executors, still checked with ECDSA
  for: [justification, action, notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Highlight's gasless mechanic lets MintManager mint on a collection when a platform executor key sends the mint and has signed a crosschain redemption, checked with ECDSA. No payment is taken. A quantum attacker with that one key mints tokens free on collections that use this mechanic.

## Evidence

- [MintManager](https://etherscan.io/address/0xf97379eca4f9e58626ea108a88f50448bc0411db#code) sends this mechanic's mints only from a platform executor (lines 776-784); the mechanic then checks the executor's ECDSA signature.
- On a [live vector](https://etherscan.io/tx/0xabbf641bd6e57a78a21de0dff711e5c19685d742e5b9225cfc18818824e88812) with one per user, a test key made executor mints five tokens with no payment.

## Reviewer notes

### Mechanism

MintManager stores this address as its gasless mechanic and, on mainnet, lets only a platform executor send mechanicMintNum to it, with no fee (lines 776-784). In the published source, the mechanic's mint with data decodes a burn id, expiry, seed and signature, recovers an EIP-712 redemption with ECDSA and requires a platform executor (GaslessMechanic.sol 603-640); that path skips the vector's sponsored and per-user counts. Run against the deployed code: with a test key in MintManager's executor index, its own signed redemption mints five tokens on a vector that allows one per user and has one sponsored and one minted; the same mint signed by another key reverts with InvalidSignature, and sent by a non-executor reverts with Unauthorized. The executor is a key with no code that has signed on chain. Path state: live (vector registered and not paused). Sponsorships (sponsorMints, sponsorMintsV2, both in the bytecode) take a price and fee from an executor-signed config. Removing the executor at MintManager (owner only) would end every gasless mint here with no other path, so the fix is an upgrade by the owner, a Safe with threshold 2: MEDIUM (step 3).

### Checks

- eth_getCode at block 26,640,000: 665 bytes
- EIP-1967 implementation slot at block 26,640,000: 0x4e889a45401d4fd6968da97bdbd475dcc539613d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,640,000: 0xe637e568e1e12a45528aa4069fe200e4276c8ae5
- Sourcify/Blockscout/Routescan for 0x18d7cd9515cef37be55b35ba08b19a6773a0f803: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x4e889a45401d4fd6968da97bdbd475dcc539613d: not verified
- value at block 26,640,000: 0.00 ETH + 1 priced token = $0
- Upgradeable: upgradeTo to the current implementation succeeds from the owner Safe and reverts for another sender, read with eth_call at the block.
- MintManager storage from its verified source: executor index mapping slot 165, gasless mechanic address slot 171. The test key is 0x7e5f…5bdf; redemptions were signed over the published EIP-712 domain and type, which the deployed code accepted.
- Vector read is the one sponsored in the linked transaction; other vectors of this mechanic were not enumerated.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3246.

### Questions

- The implementation's source is not verified on any explorer. The redemption path was run against the deployed code, but the sponsorship paths are read only from Highlight's published source. Can the team verify the implementation?
- How many collections have a vector on this mechanic, and what do their supply caps leave to mint?

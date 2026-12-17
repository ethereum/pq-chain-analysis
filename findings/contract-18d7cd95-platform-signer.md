---
id: contract-18d7cd95-platform-signer
format: 2
title: Highlight's gasless mechanic mints free on one platform ECDSA key
status: confirmed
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
- id: vector-2
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  data: "0x0410501820ef40c2f33c854d4dfbbe9c2b3bda9549d00808223a1dff8a905a0b715ed645"
  is: "0x0000000000000000000000000c3dd3c403b6b5c0cce2a97f15820a4eae347fe7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018d7cd9515cef37be55b35ba08b19a6773a0f803000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: a second vector of this mechanic is registered at MintManager, on a second collection
  for: [notes]
- id: vector-2-counts
  call: "0x18d7cd9515cef37be55b35ba08b19a6773a0f803"
  data: "0x0ae9410320ef40c2f33c854d4dfbbe9c2b3bda9549d00808223a1dff8a905a0b715ed645"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e50000000000000000000000000000000000000000000000000000000000000000"
  says: the second vector allows one per user and has 229 minted and none sponsored
  for: [notes]
- id: collection-1-supply
  call: "0xcdae9331d1358bbbb80dbac1a2db0d9b89ac9ec1"
  fn: limitSupply()(uint256)
  is: 544
  says: the first collection's supply cap is 544
  for: [notes]
- id: collection-1-minted
  call: "0xcdae9331d1358bbbb80dbac1a2db0d9b89ac9ec1"
  fn: totalSupply()(uint256)
  is: 1
  says: one token of the first collection is minted at the block
  for: [notes]
- id: collection-2-supply
  call: "0x0c3dd3c403b6b5c0cce2a97f15820a4eae347fe7"
  fn: limitSupply()(uint256)
  is: 544
  says: the second collection's supply cap is 544
  for: [notes]
- id: collection-2-minted
  call: "0x0c3dd3c403b6b5c0cce2a97f15820a4eae347fe7"
  fn: totalSupply()(uint256)
  is: 231
  says: 231 tokens of the second collection are minted at the block
  for: [notes]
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
reviews:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gasless mechanic redemption recovered with ECDSA by a platform executor (implementation unverified, path run against deployed bytecode); 2 vectors on 2 collections, 543 and 313 tokens left under the collections' caps; MintManager owner Safe threshold 2 can upgrade."
  claims: "abc9151b4faf6d49cab88ccc2695ec98c9322fb37f21cc29a94a608e07892f3a"
related: []
---

## What happens

Highlight's gasless mechanic lets MintManager mint on a collection when a platform executor key sends the mint and has signed a crosschain redemption, checked with ECDSA. No payment is taken. A quantum attacker with that one key mints tokens free on collections that use this mechanic.

## Evidence

- [MintManager](https://etherscan.io/address/0xf97379eca4f9e58626ea108a88f50448bc0411db#code) sends this mechanic's mints only from a platform executor (lines 776-784); the mechanic then checks the executor's ECDSA signature.
- On a [live vector](https://etherscan.io/tx/0xabbf641bd6e57a78a21de0dff711e5c19685d742e5b9225cfc18818824e88812) with one per user, a test key made executor mints five tokens with no payment.

## Reviewer notes

### Mechanism

MintManager stores this address as its gasless mechanic and, on mainnet, lets only a platform executor send mechanicMintNum to it, with no fee (lines 776-784). In the published source, the mint with data decodes a burn id, expiry, seed and signature, recovers an EIP-712 redemption with ECDSA and requires a platform executor (GaslessMechanic.sol 603-640); that path skips the vector's sponsored and per-user counts. Run against the deployed code: with a test key in MintManager's executor index, its signed redemption mints five tokens on a vector allowing one per user with one sponsored and one minted; another key's signature reverts InvalidSignature, and a non-executor sender reverts Unauthorized. The implementation (0x4e889a45…) is not verified on any explorer: the path was run against its bytecode and the sponsorship paths are read from Highlight's published source at commit 1141c57 (sponsor-source); evidence level bytecode, confirmed after this second reading. 2 vectors on 2 collections use it (vector, vector-2): 0xcdae9331 has 1 of 544 minted (collection-1-supply, collection-1-minted) and counts one per user, one minted, one sponsored (vector-counts), 543 left; 0x0c3dd3c4 has 231 of 544 minted (collection-2-supply, collection-2-minted), one per user, 229 minted, none sponsored (vector-2-counts), 313 left. The executor is a key with no code that has signed on chain. Path state: live (vector registered and not paused). Sponsorships (sponsorMints, sponsorMintsV2, in the bytecode) take a price and fee from an executor-signed config. Removing the executor at MintManager (owner only) would end every gasless mint here with no other path, so the fix is an upgrade by the owner, a Safe with threshold 2: MEDIUM (step 3).

### Checks

- eth_getCode at block 26,640,000: 665 bytes
- EIP-1967 implementation slot at block 26,640,000: 0x4e889a45401d4fd6968da97bdbd475dcc539613d; admin slot empty; owner() at the block: 0xe637e568e1e12a45528aa4069fe200e4276c8ae5
- Verified sources: proxy verified (ERC1967Proxy); implementation 0x4e889a45 not verified on Sourcify, Blockscout or Routescan.
- value at block 26,640,000: 0.00 ETH + 1 priced token = $0
- Upgradeable: upgradeTo to the current implementation succeeds from the owner Safe, reverts for another sender.
- MintManager storage: executor index slot 165, gasless mechanic slot 171; test key 0x7e5f…5bdf, redemptions signed over the published EIP-712 domain and type, which the deployed code accepted.
- Vectors: 2 vectors on 2 collections (vector, vector-2); counts and collection supplies read at the block (vector-counts, vector-2-counts, collection-1-supply, collection-1-minted, collection-2-supply, collection-2-minted).

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3246.
- 2026-12-17: confirmed for #3273 (DeepSeek): 2 vectors, 543 and 313 left; unverified implementation, run against bytecode.

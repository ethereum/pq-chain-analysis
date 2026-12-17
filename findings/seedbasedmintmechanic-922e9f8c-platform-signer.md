---
id: seedbasedmintmechanic-922e9f8c-platform-signer
format: 2
title: Highlight's seed mechanic approves crosschain burns with one ECDSA key
status: confirmed
severity: LOW
justification: A forged executor signature approves burning the caller's own tokens here, paid in full; nothing held is released.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0x922e9f8cc491facbd403afa143aa53ee9146474c"
  name: "SeedBasedMintMechanic"
  project: highlight
  label:
  code: verified
  code_url: https://etherscan.io/address/0x922e9f8cc491facbd403afa143aa53ee9146474c#code
  proxy_of: "0xd9892d547d2f6937bbdea5eaaea0c6fcfb133f59"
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
impact: liveness
action: Upgrade the mechanic so crosschain burn approvals are verified with a post-quantum signature scheme.
evidence_level: source
checks:
- id: author
  source: "0xd9892d547d2f6937bbdea5eaaea0c6fcfb133f59"
  file: contracts/mint/mechanics/SeedBasedMintMechanic.sol
  lines: [17, 18]
  has: "@author highlight.xyz"
  says: the verified source names Highlight as its author
  for: [project]
- id: deployment
  ref: "https://github.com/highlightxyz/hl-evm-contracts/blob/1141c57475e37ab1ab1bf05948d070ad2df1736f/protocol-addresses.json#L22"
  says: Highlight's repository lists this address as its mainnet SeedBasedMintMechanic
  for: [project, notes]
- id: recover
  source: "0xd9892d547d2f6937bbdea5eaaea0c6fcfb133f59"
  file: contracts/mint/mechanics/SeedBasedMintMechanic.sol
  lines: [666, 667]
  has: "if (signer == address(0) || !_isPlatformExecutor(signer)) {"
  says: the burn approval is recovered with ECDSA and must come from a platform executor
  for: [what, evidence-1]
- id: burn-entry
  source: "0xd9892d547d2f6937bbdea5eaaea0c6fcfb133f59"
  file: contracts/mint/mechanics/SeedBasedMintMechanic.sol
  lines: [423, 427]
  has: "_validateCrosschainBurnSignature("
  says: burnCrosschain checks that signature before anything else changes
  for: [what, evidence-1]
- id: own-tokens
  source: "0xd9892d547d2f6937bbdea5eaaea0c6fcfb133f59"
  file: contracts/mint/mechanics/SeedBasedMintMechanic.sol
  line: 705
  has: "IZora1155Burn(_burnConfig.burnContract).burnBatch(msg.sender, tokenIds, burnAmounts);"
  says: the tokens burned are the caller's own
  for: [what, justification]
- id: paid-in-full
  source: "0xd9892d547d2f6937bbdea5eaaea0c6fcfb133f59"
  file: contracts/mint/mechanics/SeedBasedMintMechanic.sol
  line: 612
  has: "if (mintFeeTotal + priceTotal + currentGasCost != msg.value) {"
  says: the payments sent out must equal what the caller sends, so nothing held is paid out
  for: [what, justification]
- id: gas-charge
  source: "0xd9892d547d2f6937bbdea5eaaea0c6fcfb133f59"
  file: contracts/mint/mechanics/SeedBasedMintMechanic.sol
  line: 616
  has: "(bool sentToPlatform, ) = payable(owner()).call{ value: currentGasCost + mintFeeTotal }(\"\");"
  says: the signed gas charge and the fixed mint fee go to the owner
  for: [what, notes]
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
- id: mint-manager
  call: "0x922e9f8cc491facbd403afa143aa53ee9146474c"
  fn: mintManager()(address)
  is: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  says: the mechanic asks this MintManager who is an executor
  for: [what, notes]
- id: burn-config
  storage: "0x922e9f8cc491facbd403afa143aa53ee9146474c"
  slot: "0x1d615c4e551130d8208acc929103548107b1726ee17c0cf1589c3ac290fe9c7f"
  is: "0x040000000000000000000001caf94eb06d4de233c45b353723c387d3e440f3d6"
  says: the vector given a burn configuration on chain burns token 1 of one 1155 contract
  for: [evidence-2, notes]
- id: no-price
  storage: "0x922e9f8cc491facbd403afa143aa53ee9146474c"
  slot: "0xe40f0de08650e29d904fd348b73b68b879d0483c827ea319c821acff6204d90e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: that vector has no crosschain price or payment recipient set
  for: [evidence-2, notes]
- id: vector-2
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  data: "0x0410501815a6cd191610404c0d149688accc6b481cd673b8b00e75ad00511e082f279e1b"
  is: "0x0000000000000000000000002c7f335460fb9df460ff7ad6cc64cb7dd40648620000000000000000000000000000000000000000000000000000000000000000000000000000000000000000922e9f8cc491facbd403afa143aa53ee9146474c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: a second vector of this mechanic is registered at MintManager, on another collection
  for: [notes]
- id: vector-3
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  data: "0x041050186608408c1eb5727ec0af52329893a0f0ce1036a762df6b10e07dd3283ee80308"
  is: "0x000000000000000000000000d4621fc799b88605a4a00b0d2a3415aba9eac5dc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000922e9f8cc491facbd403afa143aa53ee9146474c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: a third vector of this mechanic is registered at MintManager, on a third collection
  for: [notes]
- id: burn-config-2
  storage: "0x922e9f8cc491facbd403afa143aa53ee9146474c"
  slot: "0x67187a5ec14d68a4f52f4da943237ab38fd24d2ece78b72ee2a3460bb7f3986a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the second vector has no burn configuration
  for: [notes]
- id: burn-config-3
  storage: "0x922e9f8cc491facbd403afa143aa53ee9146474c"
  slot: "0x5ffbba5c19be5dd3e602332078a266104c186401c6deea0e4c6d50b2a0c18c09"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the third vector has no burn configuration
  for: [notes]
- id: no-price-2
  storage: "0x922e9f8cc491facbd403afa143aa53ee9146474c"
  slot: "0x535e1a636482c0a867d1b836e018070a6f277df36244e7689cc07f3681655afc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the second vector has no crosschain price or payment recipient
  for: [notes]
- id: no-price-3
  storage: "0x922e9f8cc491facbd403afa143aa53ee9146474c"
  slot: "0xa227620da03bcb7f54e4dd7932b03279031cb507be53916521328253e082f88e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the third vector has no crosschain price or payment recipient
  for: [notes]
- id: destination-redeem
  ref: "https://github.com/highlightxyz/hl-evm-contracts/blob/1141c57475e37ab1ab1bf05948d070ad2df1736f/contracts/mint/mechanics/GaslessMechanic.sol#L603-L640"
  says: Highlight's published gasless mechanic recovers a crosschain redemption with ECDSA and requires a platform executor on the chain that mints
  for: [what, notes]
- id: destination-addresses
  ref: "https://github.com/highlightxyz/hl-evm-contracts/blob/1141c57475e37ab1ab1bf05948d070ad2df1736f/protocol-addresses.json#L69"
  says: Highlight's address list has its gasless mechanic on other chains, which mint from a crosschain burn
  for: [notes]
- id: burn-wrong-key
  call: "0x922e9f8cc491facbd403afa143aa53ee9146474c"
  data: "0xd97883b918bcd709e7fc4913ed208e93e3c65f07bcae7ae6a042b8136f65cc7ee5cbb92a00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000ffffffffffff0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000210500000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d375dc0fd7698791345b4961db44fdbfa52041a9e45f13872b0ffc7b6f99cfeb081ec2f6912041bff4095c1b8af43ac62e840fa66f9fece0f3757fbd81ba930a1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x8baa579f"
  says: a burn approval signed by a test key that is not an executor is refused with InvalidSignature
  for: [what, evidence-1]
- id: burn-forged-unpriced
  call: "0x922e9f8cc491facbd403afa143aa53ee9146474c"
  data: "0xd97883b918bcd709e7fc4913ed208e93e3c65f07bcae7ae6a042b8136f65cc7ee5cbb92a00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000ffffffffffff0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000210500000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d375dc0fd7698791345b4961db44fdbfa52041a9e45f13872b0ffc7b6f99cfeb081ec2f6912041bff4095c1b8af43ac62e840fa66f9fece0f3757fbd81ba930a1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  override:
    "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e":
      stateDiff:
        "0x54a484523fed5e007a25dfc61bbe7865c08bb4cb99706c4a17aa4fbbd49afe6e": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xcaf94eb06d4de233c45b353723c387d3e440f3d6":
      code: "0x00"
  reverts_with: "0x201dc6f5"
  says: with the test key made an executor and the burn stubbed, the same approval stops at the missing price with InvalidMint
  for: [evidence-2, notes]
- id: burn-forged-priced
  call: "0x922e9f8cc491facbd403afa143aa53ee9146474c"
  data: "0xd97883b918bcd709e7fc4913ed208e93e3c65f07bcae7ae6a042b8136f65cc7ee5cbb92a00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000ffffffffffff0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000210500000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d375dc0fd7698791345b4961db44fdbfa52041a9e45f13872b0ffc7b6f99cfeb081ec2f6912041bff4095c1b8af43ac62e840fa66f9fece0f3757fbd81ba930a1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  override:
    "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e":
      stateDiff:
        "0x54a484523fed5e007a25dfc61bbe7865c08bb4cb99706c4a17aa4fbbd49afe6e": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xcaf94eb06d4de233c45b353723c387d3e440f3d6":
      code: "0x00"
    "0x922e9f8cc491facbd403afa143aa53ee9146474c":
      stateDiff:
        "0xe40f0de08650e29d904fd348b73b68b879d0483c827ea319c821acff6204d90e": "0x0000000000000000000000000000000000000000000000000000000000000dad"
  is: "0x"
  says: with a price also set, the test key's approval completes the crosschain burn
  for: [what, evidence-1, notes]
- id: burn-forged-unconfigured
  call: "0x922e9f8cc491facbd403afa143aa53ee9146474c"
  data: "0xd97883b9000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000ffffffffffff0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000210500000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c71677746cfbf18624c4853da9d47a863fe11ba5b36ec8b02753f577dbc9dad743910ff9bd6e0cfb333df32c2c688fe6c923e4917c85c73defc0b604fc5147e71c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  override:
    "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e":
      stateDiff:
        "0x54a484523fed5e007a25dfc61bbe7865c08bb4cb99706c4a17aa4fbbd49afe6e": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0x201dc6f5"
  says: an executor approval for a vector with no burn configuration reverts with InvalidMint
  for: [notes]
- id: price-setter
  source: "0xd9892d547d2f6937bbdea5eaaea0c6fcfb133f59"
  file: contracts/mint/mechanics/SeedBasedMintMechanic.sol
  lines: [399, 405]
  has: ") external onlyOwner {"
  says: createCrosschainBurnRedeemVector sets a burn configuration and price, by the owner alone
  for: [evidence-2, notes]
- id: upgrade-owner
  source: "0xd9892d547d2f6937bbdea5eaaea0c6fcfb133f59"
  file: contracts/mint/mechanics/SeedBasedMintMechanic.sol
  line: 486
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: the owner can upgrade the mechanic
  for: [action, notes]
- id: owner
  call: "0x922e9f8cc491facbd403afa143aa53ee9146474c"
  fn: owner()(address)
  is: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
  says: the owner is Highlight's Safe
  for: [action, notes]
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
  for: [action, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: crosschain burn approvals recovered with ECDSA by a platform executor; 3 vectors on 3 collections, one burn configuration and none priced, no CrosschainBurn ever; destination chain re-checks an executor signature there; caller burns own tokens and pays in full, impact liveness; owner Safe threshold 2 can upgrade."
  claims: "5308827189a81c43cc2fd3e7500e30fd4fa4e3dd5314250383b21eb953357f69"
related: []
---

## What happens

Highlight's seed mechanic accepts a crosschain burn when a platform executor key has signed its approval, checked with ECDSA. The caller burns its own tokens and pays the signed gas charge and the fees in full. A quantum attacker with the key approves its own burns; nothing held here is released.

## Evidence

- [burnCrosschain](https://etherscan.io/address/0xd9892d547d2f6937bbdea5eaaea0c6fcfb133f59#code) recovers the approval with ECDSA and requires a platform executor of MintManager (lines 666-667).
- The [vector given a burn configuration](https://etherscan.io/tx/0x3e14b1226c65fd817532780b80cbbb4fae361d7dd3b97ec89c612bcb980eb783) has no crosschain price, so a crosschain burn on it reverts until the owner sets one.

## Reviewer notes

### Mechanism

burnCrosschain (line 413) requires a non-empty seed, an unexpired approval and burner equal to the sender (line 423), builds an EIP-712 digest of vector, burn id, sender, gas charge, expiry, destination chain and seed, recovers it with ECDSA and asks MintManager whether the signer is a platform executor (lines 666-667); each burn id is used once. It burns the caller's own 1155 tokens by the seed's tiers (line 705) and requires msg.value to equal the mint fee, the price and the signed gas charge, sent to the owner and the payment recipient (lines 612-621). It emits CrosschainBurn; another chain's mint (destination-redeem) needs a platform executor's signature there too, and no CrosschainBurn event is in the explorer's log index. The executor is a key with no code that has signed on chain. Path state: 3 vectors on 3 collections; only the Evidence's has a burn configuration, none has a price (burn-config-2, burn-config-3, no-price, no-price-2, no-price-3), so the call reverts InvalidMint even with a valid approval (test key made executor, burn stubbed) until a price is set, when it completes. createCrosschainBurnRedeemVector, owner only (lines 399-405), can reopen it. Rating LOW: nothing held or minted here moves through the check (step 1); a forged approval only lets its holder burn its own tokens and pay the fee, price and signed gas charge in full (paid-in-full, gas-charge), so impact is liveness. The fix is an upgrade by the owner, a Safe with threshold 2.

### Checks

- eth_getCode at block 26,640,000: 665 bytes
- EIP-1967 implementation slot at block 26,640,000: 0xd9892d547d2f6937bbdea5eaaea0c6fcfb133f59
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,640,000: 0xe637e568e1e12a45528aa4069fe200e4276c8ae5
- the verified source can upgrade: _authorizeUpgrade does not always revert
- Sources: proxy verified as ERC1967Proxy; implementation verified as SeedBasedMintMechanic
- value at block 26,640,000: 0.00 ETH + 0 priced tokens = $0
- Storage: mintManager slot 101, _burnRedeem1155Config slot 106, _pricing slot 108; the burn configuration read is the one set by the linked transaction.
- State-override calls sign with test key 0x7e5f…5bdf and add it to MintManager's executor index (slot 165); without it the call reverts InvalidSignature.
- Vectors: 3 on 3 collections (vector-2, vector-3, the Evidence's); one burn configuration, no price on any (burn-config-2, burn-config-3, no-price, no-price-2, no-price-3); no CrosschainBurn in the explorer's log index (450 logs).
- Destination: the published gasless mechanic requires a platform executor's ECDSA signature on the chain that mints (destination-redeem); its address list has it on other chains (destination-addresses).

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3246.
- 2026-12-17: confirmed for #3273 (DeepSeek): liveness; 3 vectors, one burn configuration, none priced.

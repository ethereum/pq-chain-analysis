---
id: dualverifier-d71ddc99-plonk-fflonk-verifier
format: 2
title: ZKsync DualVerifier accepts BN254 SNARK proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Its proof legs rest on a BN254 trapdoor; ZKsync governance can repoint chains to a new verifier,
  so MEDIUM.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd71ddc9956781bf07dbfb9fca891f971dbe9868a'
  name:
  project: zksync
  code: bytecode
  code_url: https://etherscan.io/address/0xd71ddc9956781bf07dbfb9fca891f971dbe9868a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5294
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Repoint chains to a post-quantum (STARK/FRI) verifier through a ZKsync protocol upgrade.
evidence_level: bytecode
checks:
- id: src-route
  source: "0x53f5de9de3b2da90633a2c74beb3b9912cdd1579"
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: uint256 verifierType = _proof[0];
  line: 51
  says: Proof type comes from the first proof element.
  for:
  - evidence-1
  - what
- id: src-fflonk
  source: "0x53f5de9de3b2da90633a2c74beb3b9912cdd1579"
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: return FFLONK_VERIFIER.verify(_publicInputs, _extractProof(_proof));
  line: 53
  says: Type 0 proofs are verified by the FFLONK leg.
  for:
  - evidence-2
  - justification
  - what
- id: src-plonk
  source: "0x53f5de9de3b2da90633a2c74beb3b9912cdd1579"
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: return PLONK_VERIFIER.verify(_publicInputs, _extractProof(_proof));
  line: 55
  says: Type 1 proofs are verified by the PLONK leg.
  for:
  - evidence-3
  - justification
  - what
- id: src-immut
  source: "0x53f5de9de3b2da90633a2c74beb3b9912cdd1579"
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: IVerifierV2 public immutable FFLONK_VERIFIER;
  line: 18
  says: The FFLONK leg address is immutable.
  for:
  - action
  - evidence-3
- id: escrow-router
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: assetRouter()(address)
  is: '0x8829ad80e425c646dab305381ff105169feece56'
  says: The Bridgehub's asset router, which pays out withdrawals from its chains.
  for:
  - notes
- id: escrow-ntv
  call: '0x8829ad80e425c646dab305381ff105169feece56'
  fn: nativeTokenVault()(address)
  is: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  says: The router's native token vault, which holds the chains' bridged ETH and tokens.
  for:
  - notes
- id: escrow-tracker
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: l1AssetTracker()(address)
  is: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  says: The vault's asset tracker, which keeps each chain's balance.
  for:
  - notes
- id: escrow-ntv-impl
  storage: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005418e080b7c2cdc00b3bbbbed67fbd401a34ae68'
  says: The vault runs this implementation.
  for:
  - notes
- id: escrow-tracker-impl
  storage: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000027f48ae3cc302b32d174d6e444bd7016da2e2a2f'
  says: The tracker runs this implementation.
  for:
  - notes
- id: escrow-release
  source: '0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68'
  file: contracts/bridge/ntv/L1NativeTokenVault.sol
  lines:
  - 328
  - 329
  has: 'function _handleBridgeFromChain(uint256 _chainId, bytes32 _assetId, uint256 _amount) internal override { l1AssetTracker.handleChainBalanceDecreaseOnL1({_chainId:
    _chainId, _assetId: _assetId, _amount: _amount});'
  says: A withdrawal from a chain is paid by the vault and charged to that chain's balance.
  for:
  - notes
  - whose
- id: escrow-cap
  source: '0x27f48ae3cc302b32d174d6e444bd7016da2e2a2f'
  file: contracts/bridge/asset-tracker/AssetTrackerBase.sol
  lines:
  - 123
  - 124
  has: if (chainBalance[_chainId][_assetId] < _amount) { revert InsufficientChainBalance(_chainId, _assetId, _amount);
  says: A withdrawal above the chain's recorded balance reverts.
  for:
  - notes
- id: escrow-chain-1217
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 1217
  is: '0x410d7e4ea1093a532ef9a7a2d5df84084b05ec24'
  says: The Bridgehub lists this diamond as chain 1217.
  for:
  - notes
- id: escrow-verifier-1217
  call: '0x410d7e4ea1093a532ef9a7a2d5df84084b05ec24'
  fn: getVerifier()(address)
  is: '0xd71ddc9956781bf07dbfb9fca891f971dbe9868a'
  says: Chain 1217's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-1217
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 1217
  is: '1'
  says: Chain 1217 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-chain-375
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 375
  is: '0x270bf3978fea60719dd25a400ebe6969bf451493'
  says: The Bridgehub lists this diamond as chain 375.
  for:
  - notes
- id: escrow-verifier-375
  call: '0x270bf3978fea60719dd25a400ebe6969bf451493'
  fn: getVerifier()(address)
  is: '0xd71ddc9956781bf07dbfb9fca891f971dbe9868a'
  says: Chain 375's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-375
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 375
  is: '1'
  says: Chain 375 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-id-eth
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  says: The asset id of ETH.
  for:
  - notes
- id: escrow-eth-1217
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 1217
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '2919538631451233552'
  says: Chain 1217's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-eth-375
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 375
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '14092219785598248'
  says: Chain 375's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-vault-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '43203900084978521228369'
  says: ETH the vault holds for all chains, in wei; at least the sum counted here.
  for:
  - notes
- id: escrow-feed-eth-usd-pair
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: description()(string)
  is: ETH / USD
  says: Chainlink price pair for the ETH / USD conversion.
  for:
  - notes
- id: escrow-feed-eth-usd-decimals
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-eth-usd-round
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966897254'
  - '180456000258'
  - '1794966675'
  - '1794966695'
  - '129127208515966897254'
  says: Pinned ETH / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000d71ddc9956781bf07dbfb9fca891f971dbe9868a000000000000000000000000000000000000000000000000000000000000006d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000be0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000021e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002d30000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000035b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000003f60000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x01f944ad97533e11fdd7e7771e6a1ab782cd2fbf59b2ed09ee5099bcaa926717"
  says: "this contract's code, its 7 immutable words zeroed, hashes to this"
  for: [action, evidence-1, evidence-2, evidence-3, justification, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000053f5de9de3b2da90633a2c74beb3b9912cdd1579000000000000000000000000000000000000000000000000000000000000006d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000be0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000021e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002d30000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000035b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000003f60000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x01f944ad97533e11fdd7e7771e6a1ab782cd2fbf59b2ed09ee5099bcaa926717"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, evidence-1, evidence-2, evidence-3, justification, what]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review06 (Claude), 2026-11-17 review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridgehub enumeration: only chains 1217, 375 name it via getVerifier, all settle on L1; their tracker chainBalances at repo prices sum to 5,294 USD, equal to value.usd"
  claims: "235ed0f343edee35ddada2221d4deee22418be3df7992230873c5fd4fb864b63"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: A withdrawal from a chain is paid by the vault and charged to that chain's balance., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "0eccffa17517b9465afd3080ff76ac9c07db1ad0df87a8f70c09ee5e8b6c4df5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "d555992eca137e00b6a0fd1b86197802ed262072b962299d6d912d34c6da128a"
related: []
---

## What happens

This DualVerifier routes ZK Stack batch proofs to a fixed FFLONK or PLONK verifier, chosen by the proof's first element. With the BN254 setup trapdoor, a quantum attacker could make it accept a false batch proof for the chains that use it.

## Evidence

- [verify](https://etherscan.io/address/0x53f5de9de3b2da90633a2c74beb3b9912cdd1579#code) reads _proof[0] to pick the verifier type.
- [verify](https://etherscan.io/address/0x53f5de9de3b2da90633a2c74beb3b9912cdd1579#code) returns FFLONK_VERIFIER.verify for type 0.
- [verify](https://etherscan.io/address/0x53f5de9de3b2da90633a2c74beb3b9912cdd1579#code) returns PLONK_VERIFIER.verify for type 1; both legs are immutable.

## Reviewer notes

### Mechanism

ExecutorFacet of each chain's diamond calls getVerifier() and then verify(_publicInputs, _proof) on this contract (line 43). Line 51 takes verifierType = _proof[0]. Type 0 forwards to the immutable FFLONK_VERIFIER (line 53), and type 1 forwards to the immutable PLONK_VERIFIER (line 55). Both calls use _extractProof, which strips the first element. The immutables are set once in the constructor (lines 18, 21, 32-33), so this contract has no setter. Its legs check pairings over BN254. The finding says chains 1217 and 375 use this contract. A forged wrapper proof would let a false batch's withdrawal logs pass to the shared L1 vault.

### Checks

- Etherscan shows source for 0xd71ddc9956781bf07dbfb9fca891f971dbe9868a only as a Similar Match of 0x53f5de9de3b2da90633a2c74beb3b9912cdd1579 (DualVerifier), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: Contract is not upgradeable and has no owner; the fix is repointing at the chain-type-manager level.
- Escrow: chains 1217 and 375 return this address from getVerifier() and settle on Ethereum; vault 0xbed1eb54 charges each withdrawal to its chain's balance in tracker 0x7fd8b995 and reverts above it. Each chain counts at its own chainBalance: 2.93 ETH and no priced token, $5,294 at pinned Chainlink prices, all held by the vault. Base tokens and unpriced tokens are left out.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued by escrow: its chains' balances in the shared vault, $5,294.
- 2026-12-13: whose: users (task #2283).
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.

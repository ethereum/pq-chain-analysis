---
id: dualverifier-4d335c5c-plonk-fflonk-verifier
format: 2
title: Memento chain's ZKsync verifier accepts proofs a quantum attacker can forge
status: confirmed
severity: MEDIUM
justification: BN254 SNARK legs are forgeable with the setup trapdoor; MEDIUM as ZKsync governance can repoint the
  chain's verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d335c5c08fec91a39965351abb6e315ad2e9ff3'
  name:
  project: zksync
  code: bytecode
  code_url: https://etherscan.io/address/0x4d335c5c08fec91a39965351abb6e315ad2e9ff3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 274
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Point the chain at a verifier that checks the hash-based STARK proof directly through a protocol upgrade.
evidence_level: bytecode
checks:
- id: route-type
  source: "0xa0c9ba3598b841ff8a1ff91fb1423ed29d4c7b43"
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: uint256 verifierType = _proof[0];
  line: 51
  says: The proof type comes from the first proof element.
  for:
  - what
- id: route-fflonk
  source: "0xa0c9ba3598b841ff8a1ff91fb1423ed29d4c7b43"
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: return FFLONK_VERIFIER.verify(_publicInputs, _extractProof(_proof));
  line: 53
  says: Type 0 is verified by the FFLONK leg.
  for:
  - evidence-1
  - justification
  - what
- id: route-plonk
  source: "0xa0c9ba3598b841ff8a1ff91fb1423ed29d4c7b43"
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: return PLONK_VERIFIER.verify(_publicInputs, _extractProof(_proof));
  line: 55
  says: Type 1 is verified by the PLONK leg.
  for:
  - evidence-1
  - justification
  - what
- id: immut-f
  source: "0xa0c9ba3598b841ff8a1ff91fb1423ed29d4c7b43"
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: IVerifierV2 public immutable FFLONK_VERIFIER;
  line: 18
  says: The FFLONK leg is immutable.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: immut-p
  source: "0xa0c9ba3598b841ff8a1ff91fb1423ed29d4c7b43"
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: IVerifier public immutable PLONK_VERIFIER;
  line: 21
  says: The PLONK leg is immutable.
  for:
  - evidence-2
  - what
- id: ctor
  source: "0xa0c9ba3598b841ff8a1ff91fb1423ed29d4c7b43"
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: constructor(IVerifierV2 _fflonkVerifier, IVerifier _plonkVerifier)
  line: 31
  says: The legs are set only at deployment.
  for:
  - what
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
- id: escrow-chain-51888
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 51888
  is: '0xd231e2fd0dec5993fceae3e504930631876e8c63'
  says: The Bridgehub lists this diamond as chain 51888.
  for:
  - notes
- id: escrow-verifier-51888
  call: '0xd231e2fd0dec5993fceae3e504930631876e8c63'
  fn: getVerifier()(address)
  is: '0x4d335c5c08fec91a39965351abb6e315ad2e9ff3'
  says: Chain 51888's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-51888
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 51888
  is: '1'
  says: Chain 51888 settles on Ethereum, so its withdrawals are charged to its own balance.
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
- id: escrow-eth-51888
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 51888
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '152036711009829085'
  says: Chain 51888's ETH balance in the vault, in wei.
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
  data: "0x0000000000000000000000004d335c5c08fec91a39965351abb6e315ad2e9ff3000000000000000000000000000000000000000000000000000000000000006d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000be0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000021e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002d30000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000035b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000003f60000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xb3307c3c7badcaf429798fccb6dcabbb74f741f0ff635e1348d07f4ce8478e0e"
  says: "this contract's code, its 7 immutable words zeroed, hashes to this"
  for: [action, evidence-1, evidence-2, justification, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000a0c9ba3598b841ff8a1ff91fb1423ed29d4c7b43000000000000000000000000000000000000000000000000000000000000006d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000be0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000021e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002d30000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000035b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000003f60000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xb3307c3c7badcaf429798fccb6dcabbb74f741f0ff635e1348d07f4ce8478e0e"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, evidence-1, evidence-2, justification, what]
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
  note: "tools/verify_card.py, another model, from --prepare: Bridgehub enumeration: only chains 51888 name it via getVerifier, all settle on L1; their tracker chainBalances at repo prices sum to 274 USD, equal to value.usd"
  claims: "745c18b64037ee29caf0c393d67663b15dd9227a5b1e085bbc3133f260c7aea0"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: A withdrawal from a chain is paid by the vault and charged to that chain's balance., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "02013519480435a8d7082e0f55b74d934c473895d3c06288fd8600bd63057b01"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "d94b3f7e5d5458418257dad86ff6e62b8dd525e9e6161951e02824d3a60bf412"
related: []
---

## What happens

This contract routes each batch proof to a fixed FFLONK or PLONK verifier chosen by the proof's first element. Both legs are set at deployment and cannot be changed here, so a quantum attacker holding the setup trapdoor can pass forged batch proofs through it.

## Evidence

- [verify](https://etherscan.io/address/0xa0c9ba3598b841ff8a1ff91fb1423ed29d4c7b43#code) sends type-0 proofs to FFLONK_VERIFIER and type-1 proofs to PLONK_VERIFIER.
- [FFLONK_VERIFIER](https://etherscan.io/address/0xa0c9ba3598b841ff8a1ff91fb1423ed29d4c7b43#code) and PLONK_VERIFIER are immutable, fixed in the constructor.

## Reviewer notes

### Mechanism

The chain's ExecutorFacet calls getVerifier(), which returns this DualVerifier for chain 51888 (Memento). verify (line 43) reads _proof[0] (line 51). Type 0 goes to FFLONK_VERIFIER.verify (line 53), type 1 to PLONK_VERIFIER.verify (line 55), and other types revert (line 59). _extractProof strips the type element. Both legs are immutable (lines 18, 21) and set in the constructor (lines 32-33). The legs check BN254 pairings, so with the trusted-setup trapdoor a quantum attacker can forge a proof of a false batch. Withdrawals in that batch's L2-to-L1 logs then draw from the shared L1NativeTokenVault, up to the chain's balance. The fix is for ZKsync governance to deploy a new verifier and point the chain at it through a protocol upgrade.

### Checks

- Etherscan shows source for 0x4d335c5c08fec91a39965351abb6e315ad2e9ff3 only as a Similar Match of 0xa0c9ba3598b841ff8a1ff91fb1423ed29d4c7b43 (DualVerifier), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: The contract has no owner and no upgrade path; its legs cannot be swapped in place.
- Ruled out: The contract itself holds no funds.
- Escrow: chain 51888 returns this address from getVerifier() and settles on Ethereum; vault 0xbed1eb54 charges each withdrawal to its chain's balance in tracker 0x7fd8b995 and reverts above it. Each chain counts at its own chainBalance: 0.15 ETH and no priced token, $274 at pinned Chainlink prices, all held by the vault. Base tokens and unpriced tokens are left out.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued by escrow: its chains' balances in the shared vault, $274.
- 2026-12-13: whose: users (task #2283).
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.

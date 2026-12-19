---
id: positionmanager-58daec31-rotate-signer-before-migrating
format: 2
title: Position permits stop verifying if a position owner's account takes code
status: confirmed
severity: INFORMATIONAL
justification: Permit signatures verify against the stored position owner, and the owner can always act directly without a permit.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x58daec3116aae6d93017baaea7749052e8a04fa7"
  name: PositionManager
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x58daec3116aae6d93017baaea7749052e8a04fa7#code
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
action: Approve spenders and manage positions by direct call; the owner's signed permit path stops once their account takes code.
evidence_level: source
checks:
- id: name
  source: "0x58daec3116aae6d93017baaea7749052e8a04fa7"
  file: PositionManager.sol
  line: 99
  has: contract PositionManager is
  says: the verified contract names itself PositionManager, Uniswap v4's periphery
  for: [name]
- id: recover
  source: "0x58daec3116aae6d93017baaea7749052e8a04fa7"
  file: ERC721Permit_v4.sol
  lines: [31, 37]
  has: signature.verify(_hashTypedData(digest), owner)
  says: a permit over a position must recover to the owner stored for that token id, with a nonce and deadline
  for: [what, evidence-1]
- id: direct-path
  source: "0x58daec3116aae6d93017baaea7749052e8a04fa7"
  file: PositionManager.sol
  line: 171
  has: function modifyLiquidities(bytes calldata unlockData, uint256 deadline)
  says: the owner calling the position manager directly needs no permit, so the same act stays open by another path
  for: [justification, action]
- id: mintcount
  call: "0x58daec3116aae6d93017baaea7749052e8a04fa7"
  fn: nextTokenId()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the next position id is still the initial 1 at the block, so no position has been minted through this manager
  for: [evidence-2]
- id: mintstart
  source: "0x58daec3116aae6d93017baaea7749052e8a04fa7"
  file: PositionManager.sol
  line: 120
  has: uint256 public nextTokenId = 1;
  says: the source starts nextTokenId at 1, so a counter of 1 means zero mints
  for: [evidence-2]
- id: address-book
  ref: https://github.com/Uniswap/sdks/blob/906dc20f5c1cb519c2d0ebab374e2c1b5735e584/sdks/liquidity-launcher-sdk/src/addresses.ts
  says: Uniswap's address book lists 0x58daec31… as Robinhood Chain's manager and 0xbD216513… as Ethereum's, so this is a same-address copy
  for: [what, evidence-3]
- id: creation-tx
  tx: "0x831999d9dc3085595019efbcae813835dae985cc6c1492f39aa2b4a7a3f5469a"
  to: "0xca11bde05977b3631167028862be2a173976ca11"
  ok: true
  says: the manager appeared on Ethereum at block 26505282 with this successful transaction through the multicall router
  for: [notes]
- id: deployer-delegation
  code: "0x70d2826532fd587c45119a2e93663a939a787ab4"
  is: delegation
  says: the account that sent the creation transaction carries an EIP-7702 delegation, not a named team deployer
  for: [notes]
- id: no-upgrade
  selector: "0x58daec3116aae6d93017baaea7749052e8a04fa7"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade selector, so the deployment is not upgradeable
  for: [upgradeable]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L499
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: the verified permit path recovers against the stored position owner (ERC721Permit_v4.sol lines 31-37), nextTokenId reads 1 at block 26590000 and starts at 1 in the source, so no position has been minted, Uniswap's pinned address book lists this address as its Robinhood Chain manager and 0xbD216513 as the Ethereum one, and the creation transaction re-runs as sent to Multicall3 by a delegated account. The surviving direct path is the card's own content for a PQ-17 migration notice, not a not-affected ground."
  claims: "998f59da5c471beb7f5f87d20f51f4c725a3c2ed72d48700a70ec2fa81a74e95"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed at block 26590000: permit recovers the EIP-712 digest to the stored _ownerOf[tokenId] (ERC721Permit_v4.sol lines 31-37, ECDSA only), modifyLiquidities gives the owner the same act by direct call with no signature (line 171), nextTokenId() reads 1 = the source's initial value (line 120) so zero positions are minted, and the address book at commit 906dc20f lists this address as Uniswap's Robinhood Chain manager with 0xbD216513 the Ethereum one. The creation transaction and its sender's delegation read as stated. Pattern PQ-19 is right by the decision order: the holder keeps the same act by a direct call (approve beside a permit), so the signed shortcut is a PQ-19 migration notice, INFORMATIONAL."
  claims: "e7a3e892900023907d68bbdf4e68c20f43e124bd121a945f09e516b84d60828a"
related: []
---

## What happens

A same-address copy of Uniswap v4's position manager stands on Ethereum; Uniswap's own mainnet manager is a different address, and it has minted no positions yet. An owner's permit stops verifying once the owner's account takes real code, while the owner can still manage positions directly.

## Evidence

- The [verified code](https://etherscan.io/address/0x58daec3116aae6d93017baaea7749052e8a04fa7#code) verifies each permit with `signature.verify(_hashTypedData(digest), owner)` where `owner` is the stored `_ownerOf[tokenId]`.
- Its next token id still holds the source's initial 1 at block 26,590,000 ([the account](https://etherscan.io/address/0x58daec3116aae6d93017baaea7749052e8a04fa7)), so no position has been minted.
- Uniswap's [address book](https://github.com/Uniswap/sdks/blob/906dc20f5c1cb519c2d0ebab374e2c1b5735e584/sdks/liquidity-launcher-sdk/src/addresses.ts) lists this address as its Robinhood Chain manager and 0xbD216513… as the Ethereum one.

## Reviewer notes

### Mechanism

Uniswap v4 periphery PositionManager (ERC-721Permit_v4 + Permit2Forwarder + Multicall): every position is an NFT; permit(spender, tokenId, nonce, deadline, signature) recovers the EIP-712 permit digest through permit2's SignatureVerification (the sweep's eq_storage: the recovered address is compared with `_ownerOf[tokenId]`) and approves the spender. modifyLiquidities runs the packed actions with Permit2 transfers; the owner's own call needs no signature. Under EIP-8151 a position owner's account with real code stops its permits; the direct path keeps the position manageable, and no other party's rights are affected.

The Ethereum instance is a deterministic copy: the creation transaction 0x831999d9 (block 26505282) was sent by account 0x70d28265 (unnamed on the explorers, carrying an EIP-7702 delegation to 0x697b55b4…) to Multicall3's aggregate3, whose inner call to the public CREATE2 proxy 0x4e59b44847b379578588920cA78FbF26c0B4956C with the same salt and initcode as Uniswap's Robinhood Chain deployment lands on the same address. Uniswap's Ethereum manager is 0xbD216513d74C8cf14cf4747E6AaA6420FF64ee9e; no team is established for this mainnet copy (not upgradeable, deployer unnamed).

### Checks

- Verified on Blockscout (dependencies/uniswap-v4-periphery-ea2bf2e, 68 files; Sourcify holds none)
- The ecrecover call sits in permit2's SignatureVerification, not in the manager's own code
- nextTokenId read on the node at block 26,590,000; its start value read at line 120 of the verified PositionManager.sol
- The creation transaction read on the node: to Multicall3, status 1, no logs; the sender's code read as an EIP-7702 delegation
- Uniswap's address book read at commit 906dc20f5c1cb519c2d0ebab374e2c1b5735e584
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0 held by the manager itself

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-14: the open question answered: same-address copy of Uniswap's Robinhood Chain manager, deployed on Ethereum at block 26505282 by an unnamed delegated account; nextTokenId still 1, so no positions minted.
- 2026-12-14: pattern corrected to PQ-19 by the decision order — the owner keeps the same act by a direct call (approve beside a permit), so the signed shortcut is PQ-19, not PQ-17; action reworded to match (parithosh:01a25f3a-cd7a, Zhipu (GLM)).

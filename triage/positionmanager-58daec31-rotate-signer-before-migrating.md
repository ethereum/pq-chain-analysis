---
id: positionmanager-58daec31-rotate-signer-before-migrating
format: 2
title: Position permits stop verifying if a position owner's account takes code
status: candidate
severity: INFORMATIONAL
justification: Permit signatures verify against the stored position owner, and the owner can always act directly without a permit.
category: migration-notice
pattern: PQ-17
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
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Act on positions directly, or re-permit after the owner account migrates to code.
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
  for: [justification]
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
reviews: []
related: []
---

## What happens

A verified Uniswap v4 position manager (an ERC-721 of liquidity positions, Permit2-wired) accepts permit signatures over position changes only when they recover to the owner stored for that token id.

## Evidence

- The [verified code](https://etherscan.io/address/0x58daec3116aae6d93017baaea7749052e8a04fa7#code) verifies each permit with `signature.verify(_hashTypedData(digest), owner)` where `owner` is the stored `_ownerOf[tokenId]`.
- The permit flow and the direct `modifyLiquidities` path coexist in the same contract at block 26,590,000 ([the account](https://etherscan.io/address/0x58daec3116aae6d93017baaea7749052e8a04fa7)).

## Reviewer notes

### Mechanism

Uniswap v4 periphery PositionManager (ERC-721Permit_v4 + Permit2Forwarder + Multicall): every position is an NFT; permit(spender, tokenId, nonce, deadline, signature) recovers the EIP-712 permit digest through permit2's SignatureVerification (the sweep's eq_storage: the recovered address is compared with `_ownerOf[tokenId]`) and approves the spender. modifyLiquidities runs the packed actions with Permit2 transfers; the owner's own call needs no signature. Under EIP-8151 a position owner's account with real code stops its permits; the direct path keeps the position manageable, and no other party's rights are affected.

### Checks

- Verified on Blockscout (dependencies/uniswap-v4-periphery, 22 files; Sourcify holds none)
- The ecrecover call sits in permit2's SignatureVerification, not in the manager's own code
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0 held by the manager itself

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).

### Questions

- Who deployed this manager (Uniswap's canonical address or a copy), and how many live positions hold value through it.

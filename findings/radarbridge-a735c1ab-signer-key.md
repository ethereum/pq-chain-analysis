---
id: radarbridge-a735c1ab-signer-key
format: 2
title: "RadarBridge pays claims on one router key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key takes the token's whole balance; the owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa735c1ab7b20f71cb16e09014c88c51d0086732a"
  name: "RadarBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa735c1ab7b20f71cb16e09014c88c51d0086732a#code
  proxy_of: "0x82963cea61fa4eec54c923056cd1654c2980af38"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5a43993587dd57d58c16bbebdf23b9f6d279176f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum router signature."
evidence_level: source
checks:
- id: "owner"
  call: "0xa735c1ab7b20f71cb16e09014c88c51d0086732a"
  fn: "getOwner()(address)"
  is: "0x5a43993587dd57d58c16bbebdf23b9f6d279176f"
  says: "the owner at the block is 0x5a43…176f"
  for: [what, admin, upgradeable, notes]
- id: "upgrade"
  source: "0x82963cea61fa4eec54c923056cd1654c2980af38"
  file: "contracts/core/RadarBridge.sol"
  lines: [64, 72]
  has: "function upgrade(address _newRadarBridge) external onlyOwner"
  says: "the owner can point the proxy at a new implementation"
  for: [what, upgradeable, notes]
- id: "onlyowner"
  source: "0x82963cea61fa4eec54c923056cd1654c2980af38"
  file: "contracts/core/RadarBridge.sol"
  lines: [51, 54]
  has: "require(msg.sender == owner, \"Unauthorized\");"
  says: "onlyOwner requires the caller to be the owner"
  for: [what, notes]
- id: "addtoken"
  source: "0x82963cea61fa4eec54c923056cd1654c2980af38"
  file: "contracts/core/RadarBridge.sol"
  lines: [85, 100]
  has: "idToRouter[_tokenID] = _router;"
  says: "addSupportedToken, only the owner, stores the router for a token ID"
  for: [what, evidence-3, notes]
- id: "removetoken"
  source: "0x82963cea61fa4eec54c923056cd1654c2980af38"
  file: "contracts/core/RadarBridge.sol"
  lines: [102, 121]
  has: "idToRouter[_tokenId] = address(0);"
  says: "removeSupportedToken, only the owner, clears the token's router"
  for: [what, evidence-3, notes]
- id: "claim"
  source: "0x82963cea61fa4eec54c923056cd1654c2980af38"
  file: "contracts/core/RadarBridge.sol"
  line: 230
  has: "require(SignatureLibrary.verify(message, _signature, idToRouter[_tokenId]) == true, \"Router Signature Invalid\");"
  says: "claimTokens accepts a claim only with a signature that recovers to the token's stored router key"
  for: [evidence-1, what, justification, action, notes]
- id: "payout"
  source: "0x82963cea61fa4eec54c923056cd1654c2980af38"
  file: "contracts/core/RadarBridge.sol"
  lines: [237, 243]
  has: "IERC20(_token).safeTransfer(_destAddress, _amount);"
  says: "a passing claim transfers the tokens held by the bridge to the destination address"
  for: [what, whose, notes]
- id: "recover"
  source: "0x82963cea61fa4eec54c923056cd1654c2980af38"
  file: "contracts/core/utils/SignatureLibrary.sol"
  line: 39
  has: "return ecrecover(_ethSignedMessageHash, v, r, s);"
  says: "each signature is recovered with ecrecover"
  for: [evidence-1, what, justification, action, notes]
- id: "match"
  source: "0x82963cea61fa4eec54c923056cd1654c2980af38"
  file: "contracts/core/utils/SignatureLibrary.sol"
  line: 31
  has: "return recoverSigner(ethSignedMessageHash, _signature) == _signer;"
  says: "the recovered address must equal the router key passed in"
  for: [evidence-1, what, notes]
- id: "router-radar"
  storage: "0xa735c1ab7b20f71cb16e09014c88c51d0086732a"
  slot: "0x681261da2e1b9dc532b3d8c9e90099d74fdf9b1fbec4c9d0063a88d66c41e1c5"
  is: "0x0000000000000000000000009cc789d24c176858276a7130b7e423c09b2d6a8c"
  says: "the stored router key for RADAR is 0x9cc7…6a8c"
  for: [evidence-1, what, notes]
- id: "router-hyve"
  storage: "0xa735c1ab7b20f71cb16e09014c88c51d0086732a"
  slot: "0xc398cf041c97f53d18d4c41cc18969ca628a93592c8f8f64b67b16bf70302e64"
  is: "0x000000000000000000000000453a7aae5ae80bdfe1a621190ee559c67fe4c88d"
  says: "the stored router key for HYVE is 0x453a…c88d"
  for: [evidence-1, what, notes]
- id: "id-radar"
  call: "0xa735c1ab7b20f71cb16e09014c88c51d0086732a"
  fn: "getTokenId(address)(bytes32)"
  args: ["0xf9fbe825bfb2bf3e387af0dc18cac8d87f29dea8"]
  is: "0x5241444152000000000000000000000000000000000000000000000000000000"
  says: "RADAR's token ID is 0x5241…0000"
  for: [what, notes]
- id: "id-hyve"
  call: "0xa735c1ab7b20f71cb16e09014c88c51d0086732a"
  fn: "getTokenId(address)(bytes32)"
  args: ["0xd794dd1cada4cf79c9eebaab8327a1b0507ef7d4"]
  is: "0x4859564500000000000000000000000000000000000000000000000000000000"
  says: "HYVE's token ID is 0x4859…0000"
  for: [what, notes]
- id: "holdradar"
  call: "0xf9fbe825bfb2bf3e387af0dc18cac8d87f29dea8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa735c1ab7b20f71cb16e09014c88c51d0086732a"]
  is: "9441050697232961716031925"
  says: "the bridge holds about 9.44 million RADAR at the block"
  for: [evidence-2, whose, notes]
- id: "holdhyve"
  call: "0xd794dd1cada4cf79c9eebaab8327a1b0507ef7d4"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa735c1ab7b20f71cb16e09014c88c51d0086732a"]
  is: "8337663104225692295571388"
  says: "the bridge holds about 8.34 million HYVE at the block"
  for: [evidence-2, whose, notes]
- id: "do-upgrade"
  call: "0xa735c1ab7b20f71cb16e09014c88c51d0086732a"
  data: "0x0900f010000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x5a43993587dd57d58c16bbebdf23b9f6d279176f"
  is: "0x"
  says: "an upgrade passes when the owner calls it"
  for: [evidence-2, evidence-3, justification, action, upgradeable, notes]
- id: "do-upgrade-other"
  call: "0xa735c1ab7b20f71cb16e09014c88c51d0086732a"
  data: "0x0900f010000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-2, evidence-3, justification, action, upgradeable, notes]
- id: "impl-slot"
  storage: "0xa735c1ab7b20f71cb16e09014c88c51d0086732a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000082963cea61fa4eec54c923056cd1654c2980af38"
  says: "the proxy's EIP-1967 implementation slot holds RadarBridge at 0x8296…af38"
  for: [upgradeable, notes]
- id: "upsel"
  selector: "0x82963cea61fa4eec54c923056cd1654c2980af38"
  fn: "upgrade(address)"
  says: "the implementation contains the upgrade(address) selector"
  for: [upgradeable, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: radarBridge pays claims on one router key's forgeable signature."
  claims: "7a9ff9e40cd944ff3c6c5afe58d8ef88786abc53ae0304ab6ba20365d5bc6bdb"
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: router keys, balances and owner upgrade/router checks read; the signed path is live."
  claims: "2b4b4a32bfa7bd53c57232a64d8e14af20e17292677f2ab415efd1ce6e1bbe3d"
related:
- radarbridge-a735c1ab-rotate-signer-before-migrating
---

## What happens

This bridge holds 9.44 million RADAR and 8.34 million HYVE and pays a claim that the token's one router key signed with ECDSA. A quantum attacker who derives that key can sign claims of the whole balance to any address.

## Evidence

- The [verified source](https://etherscan.io/address/0x82963cea61fa4eec54c923056cd1654c2980af38#code) recovers each claim signature with ecrecover and requires it to equal the token's stored router key.
- The bridge holds about 9.44 million [RADAR](https://etherscan.io/token/0xf9FBE825BFB2bF3E387af0Dc18caC8d87F29DEa8) and 8.34 million [HYVE](https://etherscan.io/token/0xd794DD1CAda4cf79C9EebaAb8327a1B0507ef7d4) at the block.
- The [owner](https://etherscan.io/address/0x5a43993587dd57d58c16bbebdf23b9f6d279176f) can upgrade the code and replace the routers.

## Reviewer notes

### Mechanism

claimTokens (RadarBridge.sol 230) recovers the claim's signer with ecrecover (39), requires the token's stored router (31), marks the claim and pays destAddress (237-243). changeTokenRouter takes that key's signature; addSupportedToken, removeSupportedToken and the upgrade are the owner's. The last claim was in 2026. The signed path is live: the token's router is set and claimTokens is open to any account. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 132 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x82963cea61fa4eec54c923056cd1654c2980af38
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0xa735c1ab7b20f71cb16e09014c88c51d0086732a: verified, name RadarBridgeProxy
- Sourcify for 0x82963cea61fa4eec54c923056cd1654c2980af38: verified, name RadarBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: replaying a claim: it is marked twice over.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.

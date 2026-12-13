---
id: ethereumbridge-64e6adb9-signer-key
format: 2
title: EthereumBridge mints DAPPUSE on its bridge key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the bridge key mints unbacked DAPPUSE to the cap and dilutes holders; the fix is a new bridge.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x64e6adb9dcb0455df01c16552a1e7cbdb2730962"
  name: "EthereumBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x64e6adb9dcb0455df01c16552a1e7cbdb2730962#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa77f3dfa23b6c0e64539307203d94b40b5bca995"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a new bridge that checks post-quantum signatures and move holders to it.
evidence_level: source
checks:
- id: recover
  source: '0x64e6adb9dcb0455df01c16552a1e7cbdb2730962'
  file: contract/ethereumBridge.sol
  line: 83
  has: return recoverSigner(ethSignedMessageHash, signature) == bridgeSigner;
  says: _verifySignature recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0x64e6adb9dcb0455df01c16552a1e7cbdb2730962'
  file: contract/ethereumBridge.sol
  line: 27
  has: function updateBridgeSigner
  says: updateBridgeSigner changes the signer
  for:
  - justification
  - notes
- id: signer
  call: '0x64e6adb9dcb0455df01c16552a1e7cbdb2730962'
  fn: bridgeSigner()(address)
  is: '0xe2bbdea446786c9d209f83da11fcc1685285e346'
  says: The signer it keeps in storage is 0xe2bbdea446786c9d209f83da11fcc1685285e346 at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0xe2bbdea446786c9d209f83da11fcc1685285e346'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: mint
  source: '0x64e6adb9dcb0455df01c16552a1e7cbdb2730962'
  file: contract/ethereumBridge.sol
  line: 60
  has: _mint(recipient, amount);
  says: a signed mint mints DAPPUSE to the named recipient
  for:
  - what
  - evidence-2
- id: cap
  source: '0x64e6adb9dcb0455df01c16552a1e7cbdb2730962'
  file: contract/ethereumBridge.sol
  line: 58
  has: require(totalMinted <= maxMintable, "Exceeds mint cap");
  says: the mint is capped by maxMintable
  for:
  - what
  - notes
- id: cap-state
  call: '0x64e6adb9dcb0455df01c16552a1e7cbdb2730962'
  fn: maxMintable()(uint256)
  is: 10000000000000000000000000
  says: The cap is 10,000,000 DAPPUSE at the block
  for:
  - notes
- id: minted-state
  call: '0x64e6adb9dcb0455df01c16552a1e7cbdb2730962'
  fn: totalMinted()(uint256)
  is: 101000000000000000000000
  says: 101,000 DAPPUSE is minted at the block, leaving about 9,899,000 of the cap
  for:
  - notes
- id: cap-setter
  source: '0x64e6adb9dcb0455df01c16552a1e7cbdb2730962'
  file: contract/ethereumBridge.sol
  line: 33
  has: function setMaxMintable(uint256 newMax) external onlyOwner {
  says: the owner can raise the cap
  for:
  - notes
- id: paused-state
  call: '0x64e6adb9dcb0455df01c16552a1e7cbdb2730962'
  fn: paused()(bool)
  is: false
  says: The bridge is not paused at the block
  for:
  - what
  - notes
- id: burn
  source: '0x64e6adb9dcb0455df01c16552a1e7cbdb2730962'
  file: contract/ethereumBridge.sol
  lines: [63, 65]
  has: '_burn(msg.sender, amount);'
  says: 'burnTokens burns the callers tokens'
  for:
  - evidence-3
- id: no-proxy
  storage: '0x64e6adb9dcb0455df01c16552a1e7cbdb2730962'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'The EIP-1967 implementation slot is empty, so the address is not a proxy'
  for:
  - action
- id: no-upgrade
  selector: '0x64e6adb9dcb0455df01c16552a1e7cbdb2730962'
  fn: upgradeTo(address)
  absent: true
  says: 'The code has no upgrade function, so a fix is a new deployment'
  for:
  - action
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card matches source and state at block 26,600,000: operator-key ECDSA path, holdings by balanceOf, exits read in source; MEDIUM by step 3"
  claims: "24bfb9399431a1f020d7da0e422da6720c337108f2f78792d0d907d441ca91a5"
related: []
---

## What happens

The bridge mints its DAPPUSE token to any recipient on its bridge key's ECDSA signature, up to a mint cap of 10,000,000 of which 101,000 is minted. Forging the bridge key mints unbacked supply that dilutes holders.

## Evidence

- [mintTokens](https://etherscan.io/address/0x64e6adb9dcb0455df01c16552a1e7cbdb2730962#code) recovers the signature with ECDSA and requires the stored bridge signer.
- A signed mint then [mints](https://etherscan.io/address/0x64e6adb9dcb0455df01c16552a1e7cbdb2730962#code) DAPPUSE to the recipient within the cap.
- [burnTokens](https://etherscan.io/address/0x64e6adb9dcb0455df01c16552a1e7cbdb2730962#code) burns the caller's tokens for the outgoing side.

## Reviewer notes

### Mechanism

mintTokens (contract/ethereumBridge.sol 46-61) is open to any caller while not paused (51; paused() false at the block): it refuses a reused nonce (52), recovers the signature over (chainId, amount, recipient, nonce, this) with ecrecover (93) and requires the stored bridgeSigner (0xe2bbdea4, a plain account) (83), then mints (60) within maxMintable (58) — 9,899,000 DAPPUSE of the 10,000,000 cap is left at the block. burnTokens (63-69) burns the caller's tokens for the outgoing side. setMaxMintable (33-36) is onlyOwner and can raise the cap; updateBridgeSigner (27-31) installs another ECDSA key. The code is immutable: no proxy, no upgrade selector. The exposure is the unbacked minting, so the fix is a new deployment holders move to. Rated MEDIUM (exposure rubric, step 3): a new deployment, holders moving.

### Checks

- eth_getCode at block 26,600,000: 4,595 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xa77f3dfa23b6c0e64539307203d94b40b5bca995
- Sourcify/Blockscout for 0x64e6adb9dcb0455df01c16552a1e7cbdb2730962: verified, name EthereumBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Cap 10,000,000 DAPPUSE, 101,000 minted at block 26,600,000; setMaxMintable can reopen the headroom.
- updateBridgeSigner installs another ECDSA key; it does not end the exposure.
- XATU transfer logs show no ERC-20 ever sent to the bridge: it mints and burns, holding nothing by design.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; holdings re-checked against its transfer history, correct as filed.

---
id: bridgecosignermanager-283f6a25-signer-quorum
format: 2
title: "STOS bridge exits need three cosigners' ECDSA signatures"
status: confirmed
severity: MEDIUM
justification: "Three forged cosigner keys mint STOS; the bridge's owner can switch it to a new cosigner contract."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x283f6a252eb8e1aadfafb249d6c7a48dd791c606"
  name: "BridgeCosignerManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x283f6a252eb8e1aadfafb249d6c7a48dd791c606#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf3e44d621c68bb29fe90d33133ba20784bea2115"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the bridge to a cosigner contract that checks post-quantum signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x283f6a252eb8e1aadfafb249d6c7a48dd791c606"
  file: "contracts/managers/BridgeCosignerManager.sol"
  lines: [115, 120]
  has: "return hash.toEthSignedMessageHash().recover(signature);"
  says: "each signature is recovered with OpenZeppelin ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x283f6a252eb8e1aadfafb249d6c7a48dd791c606"
  file: "contracts/managers/BridgeCosignerManager.sol"
  lines: [135, 146]
  has: "if (cosigner.active && cosigner.chainId == chainId && !found) {"
  says: "a recovered signer counts only if it is an active cosigner of the chain, once"
  for:
  - evidence-1
  - what
- id: "count"
  source: "0x283f6a252eb8e1aadfafb249d6c7a48dd791c606"
  file: "contracts/managers/BridgeCosignerManager.sol"
  lines: [105, 113]
  has: "uint8 voteCount = (uint8(_cosaddrs[chainId].length) * 2) / 3; // 67%"
  says: "the required count is two thirds of the chain's cosigners, at least MIN_COSIGNER_REQUIRED (2)"
  for:
  - evidence-1
  - what
- id: "add"
  source: "0x283f6a252eb8e1aadfafb249d6c7a48dd791c606"
  file: "contracts/managers/BridgeCosignerManager.sol"
  lines: [26, 29]
  has: "function addCosigner( address cosaddr, uint256 chainId ) public override onlyOwner {"
  says: "the owner adds a cosigner for a chain"
  for:
  - evidence-2
- id: "remove"
  source: "0x283f6a252eb8e1aadfafb249d6c7a48dd791c606"
  file: "contracts/managers/BridgeCosignerManager.sol"
  line: 62
  has: "function removeCosigner(address cosaddr) public override onlyOwner {"
  says: "the owner removes a cosigner"
  for:
  - evidence-2
- id: "owner"
  call: "0x283f6a252eb8e1aadfafb249d6c7a48dd791c606"
  fn: "owner()(address)"
  is: "0xf3e44d621c68bb29fe90d33133ba20784bea2115"
  says: "the owner that manages the cosigners"
  for:
  - evidence-2
- id: "cosigners"
  call: "0x283f6a252eb8e1aadfafb249d6c7a48dd791c606"
  fn: "getCosigners(uint256)(address[])"
  args: [2048]
  is: ["0x6a157bb6aed9a43eb189d880d1277031c84b887b", "0x83473793b3db2c8f196062f3d0ec8cc8ad8a30fe", "0x8d92f5eb6e06404cbee6448f241e3ddd4803e762", "0x8a2f12d03537076d66962d5adeb86d8c89b44a16", "0x080f9403366596623ab90d7300e34a7fd8dde1f3"]
  says: "chain 2048 has five active cosigners"
  for:
  - evidence-2
  - what
- id: "bridgeman"
  call: "0xa04b06ee86130c471d0c275403ad5516d7fff91e"
  fn: "cosignerManager()(address)"
  is: "0x283f6a252eb8e1aadfafb249d6c7a48dd791c606"
  says: "the bridge uses this contract as its cosigner manager"
  for:
  - evidence-3
- id: "exittx"
  tx: "0xbaed0c552f88a5c25eaa82740c3da45d29fb70aef004a5ae83bb050dfc6c0e7a"
  to: "0xa04b06ee86130c471d0c275403ad5516d7fff91e"
  ok: true
  says: "a bridge exit succeeded at block 26,181,520"
  for:
  - evidence-3
- id: "mintlog"
  logs: "0x08c32b0726c5684024ea6e141c50ade9690bbdcc"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x00000000000000000000000043e13851cdf0ad797c180c11c73a5b738a3fce20"]
  from: 26181520
  to: 26181520
  count: 1
  says: "that exit minted STOS to the user who sent it"
  for:
  - evidence-3
- id: "countcall"
  call: "0x283f6a252eb8e1aadfafb249d6c7a48dd791c606"
  fn: "getCosignCount(uint256)(uint8)"
  args: [2048]
  is: 3
  says: "three cosigner signatures are required for chain 2048"
  for:
  - what
- id: "setmgr"
  selector: "0xf3d0dc38d60c2eb5b49662448e25fe4049dc938c"
  fn: "setCosignerManager(address)"
  says: "the bridge's implementation has setCosignerManager"
  for:
  - justification
  - action
- id: "bridgeowner"
  call: "0xa04b06ee86130c471d0c275403ad5516d7fff91e"
  fn: "owner()(address)"
  is: "0x6a92bb13ebc82fa353b08b0d1e437618b71ada53"
  says: "the bridge's owner"
  for:
  - justification
  - action
- id: "verifysel"
  selector: "0xf3d0dc38d60c2eb5b49662448e25fe4049dc938c"
  fn: "verify(bytes32,uint256,bytes[])"
  says: "the bridge's implementation calls verify"
  for:
  - notes
  - justification
- id: "notpaused"
  call: "0xa04b06ee86130c471d0c275403ad5516d7fff91e"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for:
  - notes
  - justification
- id: "setmgrgate"
  call: "0xa04b06ee86130c471d0c275403ad5516d7fff91e"
  fn: "setCosignerManager(address)()"
  args: ["0x0000000000000000000000000000000000000001"]
  from: "0x0000000000000000000000000000000000000002"
  reverts_with: "Ownable: caller is not the owner"
  says: "setCosignerManager is restricted to the bridge's owner"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify counts ECDSA-recovered active cosigners, three of five for chain 2048; the bridge using it is unpaused and minted STOS on an exit"
  claims: "a1979347eb81306ab304168345de6552f2b671a3f7186661f7664d620725a660"
related:
- bridgecosignermanager-283f6a25-rotate-signer-before-migrating
---

## What happens

The STOS bridge asks this contract to approve an exit from the other chain. Three of its five cosigners must sign with ECDSA. A quantum attacker who derives three keys can have STOS minted to itself with nothing given up.

## Evidence

- [verify](https://etherscan.io/address/0x283f6a252eb8e1aadfafb249d6c7a48dd791c606#code) recovers each signature with ECDSA and counts active cosigners of the chain: two thirds of them, at least 2.
- The [owner](https://etherscan.io/address/0xf3e44d621c68bb29fe90d33133ba20784bea2115) adds and removes cosigners; chain 2048 has 5 cosigners, so 3 must sign.
- A [bridge exit](https://etherscan.io/tx/0xbaed0c552f88a5c25eaa82740c3da45d29fb70aef004a5ae83bb050dfc6c0e7a) at block 26,181,520 minted STOS to its user; that bridge names this contract its cosigner manager.

## Reviewer notes

### Mechanism

The owner (onlyOwner) adds and removes cosigners per chain (lines 26-97). Its exit(bytes,bytes[],...) calls carry three signatures; the exit at block 26,181,520 minted Stratos Token (STOS) to its sender. Chain 2048 has five cosigners, all EOAs with nonce 0, so three must sign. Rated MEDIUM (exposure rubric, step 3): the bridge's owner can set a new cosigner manager. The path is live at the block: the bridge that calls verify is not paused, chain 2048 has five cosigners of which three must sign, and an exit minted STOS at block 26,181,520. The bridge's owner alone can switch the cosigner manager.

### Checks

- eth_getCode at block 26,700,000: 4,922 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xf3e44d621c68bb29fe90d33133ba20784bea2115
- Sourcify for 0x283f6a252eb8e1aadfafb249d6c7a48dd791c606: verified, name BridgeCosignerManager
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the cosigners, the bridge's pause flag and its manager setter read at the block; MEDIUM kept (exposure rubric, step 3).
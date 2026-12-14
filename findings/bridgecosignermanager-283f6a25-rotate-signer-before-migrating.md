---
id: bridgecosignermanager-283f6a25-rotate-signer-before-migrating
format: 2
title: STOS bridge cosigners must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if cosigners move their accounts to real code; the owner can swap cosigners first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x283f6a252eb8e1aadfafb249d6c7a48dd791c606'
  name: BridgeCosignerManager
  code: verified
  code_url: https://etherscan.io/address/0x283f6a252eb8e1aadfafb249d6c7a48dd791c606#code
  copies: 2
  family: f62b35c9ba91b3326a6dd4d362e08472
  upgradeable: 'no'
  admin: '0xf3e44d621c68bb29fe90d33133ba20784bea2115'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 43
impact: liveness
action: Replace a cosigner with addCosigner and removeCosigner before that cosigner's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x283f6a252eb8e1aadfafb249d6c7a48dd791c606'
  file: contracts/managers/BridgeCosignerManager.sol
  lines:
  - 115
  - 120
  has: return hash.toEthSignedMessageHash().recover(signature);
  says: each signature is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ozrecover
  source: '0x283f6a252eb8e1aadfafb249d6c7a48dd791c606'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile and asks no contract
  for:
  - what
- id: match
  source: '0x283f6a252eb8e1aadfafb249d6c7a48dd791c606'
  file: contracts/managers/BridgeCosignerManager.sol
  lines:
  - 135
  - 146
  has: if (cosigner.active && cosigner.chainId == chainId && !found) {
  says: a recovered signer counts only if it is an active cosigner of the chain, once
  for:
  - evidence-1
  - what
- id: count
  source: '0x283f6a252eb8e1aadfafb249d6c7a48dd791c606'
  file: contracts/managers/BridgeCosignerManager.sol
  lines:
  - 105
  - 113
  has: uint8 voteCount = (uint8(_cosaddrs[chainId].length) * 2) / 3; // 67%
  says: the required count is two thirds of the chain's cosigners, at least MIN_COSIGNER_REQUIRED (2)
  for:
  - evidence-1
  - what
- id: add
  source: '0x283f6a252eb8e1aadfafb249d6c7a48dd791c606'
  file: contracts/managers/BridgeCosignerManager.sol
  lines:
  - 26
  - 29
  has: function addCosigner( address cosaddr, uint256 chainId ) public override onlyOwner {
  says: the owner adds a cosigner for a chain
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x283f6a252eb8e1aadfafb249d6c7a48dd791c606'
  file: contracts/managers/BridgeCosignerManager.sol
  line: 62
  has: function removeCosigner(address cosaddr) public override onlyOwner {
  says: the owner removes a cosigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x283f6a252eb8e1aadfafb249d6c7a48dd791c606'
  fn: owner()(address)
  is: '0xf3e44d621c68bb29fe90d33133ba20784bea2115'
  says: the owner that manages the cosigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cosigners
  call: '0x283f6a252eb8e1aadfafb249d6c7a48dd791c606'
  fn: getCosigners(uint256)(address[])
  args:
  - 2048
  is:
  - '0x6a157bb6aed9a43eb189d880d1277031c84b887b'
  - '0x83473793b3db2c8f196062f3d0ec8cc8ad8a30fe'
  - '0x8d92f5eb6e06404cbee6448f241e3ddd4803e762'
  - '0x8a2f12d03537076d66962d5adeb86d8c89b44a16'
  - '0x080f9403366596623ab90d7300e34a7fd8dde1f3'
  says: chain 2048 has five active cosigners
  for:
  - evidence-2
  - what
- id: countcall
  call: '0x283f6a252eb8e1aadfafb249d6c7a48dd791c606'
  fn: getCosignCount(uint256)(uint8)
  args:
  - 2048
  is: 3
  says: three cosigner signatures are required for chain 2048
  for:
  - evidence-2
  - what
- id: bridgeman
  call: '0xa04b06ee86130c471d0c275403ad5516d7fff91e'
  fn: cosignerManager()(address)
  is: '0x283f6a252eb8e1aadfafb249d6c7a48dd791c606'
  says: the bridge uses this contract as its cosigner manager
  for:
  - evidence-3
  - what
- id: verifysel
  selector: '0xf3d0dc38d60c2eb5b49662448e25fe4049dc938c'
  fn: verify(bytes32,uint256,bytes[])
  says: the bridge's implementation calls verify
  for:
  - what
- id: notpaused
  call: '0xa04b06ee86130c471d0c275403ad5516d7fff91e'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - what
- id: exittx
  tx: '0xbaed0c552f88a5c25eaa82740c3da45d29fb70aef004a5ae83bb050dfc6c0e7a'
  to: '0xa04b06ee86130c471d0c275403ad5516d7fff91e'
  ok: true
  says: a bridge exit succeeded at block 26,181,520
  for:
  - evidence-3
  - what
  - whose
- id: mintlog
  logs: '0x08c32b0726c5684024ea6e141c50ade9690bbdcc'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000043e13851cdf0ad797c180c11c73a5b738a3fce20'
  from: 26181520
  to: 26181520
  count: 1
  says: that exit minted STOS to the user who sent it
  for:
  - evidence-3
  - whose
- id: setmgr
  selector: '0xf3d0dc38d60c2eb5b49662448e25fe4049dc938c'
  fn: setCosignerManager(address)
  says: the bridge's implementation has setCosignerManager
  for:
  - what
- id: setmgrgate
  call: '0xa04b06ee86130c471d0c275403ad5516d7fff91e'
  fn: setCosignerManager(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: setCosignerManager is restricted to the bridge's owner
  for:
  - what
- id: bridgeowner
  call: '0xa04b06ee86130c471d0c275403ad5516d7fff91e'
  fn: owner()(address)
  is: '0x6a92bb13ebc82fa353b08b0d1e437618b71ada53'
  says: the bridge's owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-283f6a25, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BridgeCosignerManager: the STOS bridge proxy needs 3 of 5 ECDSA cosigners through this manager;
    live; the manager''s owner can add or remove cosigners. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BridgeCosignerManager: the STOS bridge needs 3 of 5 ECDSA cosigners through it; live; the owner can add or remove cosigners. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "804ec164b07d78b3be142cacdc1cf1f394f72a1885464011d110d31763e3d28d"
related: []
---

## What happens

This contract approves exits of a STOS token bridge when 3 of its 5 cosigners for chain 2048 sign with ECDSA; the path is live. A cosigner whose account takes real code stops counting, while an EIP-7702 delegation still works. The owner can swap cosigners; the bridge's owner can change its manager.

## Evidence

- [verify](https://etherscan.io/address/0x283f6a252eb8e1aadfafb249d6c7a48dd791c606#code) recovers each signature with ECDSA and counts active cosigners of the chain: two thirds of them, at least 2.
- The [owner](https://etherscan.io/address/0xf3e44d621c68bb29fe90d33133ba20784bea2115) adds and removes cosigners; chain 2048 has 5 cosigners, so 3 must sign.
- A [bridge exit](https://etherscan.io/tx/0xbaed0c552f88a5c25eaa82740c3da45d29fb70aef004a5ae83bb050dfc6c0e7a) at block 26,181,520 minted STOS to its user; that bridge names this contract its cosigner manager.

## Reviewer notes

### Mechanism

verify (lines 122-149) takes a commitment, a chain id and signatures; for each it recovers the signer with OpenZeppelin ECDSA 4.8.0 (toEthSignedMessageHash then recover, line 119; plain ecrecover at ECDSA.sol line 152, no ERC-1271 path) and counts distinct signers that are active cosigners of that chain, returning true once getCosignCount (two thirds of the chain's cosigners, at least 2) is reached. The owner (onlyOwner) adds and removes cosigners per chain (lines 26-97). The bridge proxy 0xa04b06ee86130c471d0c275403ad5516d7fff91e (implementation 0xf3d0dc38d60c2eb5b49662448e25fe4049dc938c) returns this address from cosignerManager(); its implementation holds the verify selector and an owner-gated setCosignerManager. Its exit(bytes,bytes[],...) calls carry three signatures; the exit at block 26,181,520 minted Stratos Token (STOS) to its sender. Chain 2048 has five cosigners, all EOAs with nonce 0, so three must sign.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for cosigners with code: verify uses ECDSA.recover only (line 119), and ECDSA 4.8.0 calls ecrecover (line 152).
- Ruled out: a dormant or closed path: the bridge is not paused at the block, chain 2048 has 5 active cosigners, and an exit succeeded at block 26,181,520.
- Ruled out: a dead owner: the manager's owner 0xf3e44d621c68bb29fe90d33133ba20784bea2115 is an EOA with nonce 4; the bridge's owner 0x6a92bb13ebc82fa353b08b0d1e437618b71ada53 is an EOA with nonce 11.
- Ruled out: a rated effect with nobody migrating: verify forwards all gas to the recovery through the library and no replay lists a failure.
- Ruled out: the copy: the family has 2 addresses; this card covers this address only. The bridge proxy's admin 0x20a8e24757b83b19d8bf552110a4848fdbac5b11 can also upgrade the bridge.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

---
id: machine-e51638da-signer-quorum
format: 2
title: "Makina vault takes its value from forgeable Wormhole guardian signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian keys set the vault's value and its share price; the beacon's owner can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe51638dad0ebaff103de9262f0c32796daa26d3d"
  name: "Machine"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe51638dad0ebaff103de9262f0c32796daa26d3d#code
  proxy_of: "0xebcf4e782f06f36a1568867ad6951addc72ce060"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2a919d575b96e7a5260d7dc26d2f26d9f67bc46f"
value:
  usd: 85
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault to take its value from a post-quantum attestation."
evidence_level: source
checks:
- id: "anyone"
  source: "0xebcf4e782f06f36a1568867ad6951addc72ce060"
  file: "src/machine/Machine.sol"
  lines: [469, 473]
  has: "nonReentrant"
  says: "updateSpokeCaliberAccountingData is external with only a reentrancy guard and does not restrict who calls it"
  for:
  - what
  - evidence-1
- id: "ccq"
  source: "0xebcf4e782f06f36a1568867ad6951addc72ce060"
  file: "src/libraries/CaliberAccountingCCQ.sol"
  line: 23
  has: "wormhole, response, signatures, IWormhole(wormhole).getCurrentGuardianSetIndex()"
  says: "the response is verified against Wormhole's current guardian set"
  for:
  - what
  - evidence-1
- id: "recover"
  source: "0xebcf4e782f06f36a1568867ad6951addc72ce060"
  file: "lib/wormhole-solidity-sdk/src/libraries/CoreBridge.sol"
  line: 332
  has: "address signatory = ecrecover(hash, v, r, s);"
  says: "each guardian signature is recovered with ecrecover and compared with the guardian key"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "quorum"
  source: "0xebcf4e782f06f36a1568867ad6951addc72ce060"
  file: "lib/wormhole-solidity-sdk/src/libraries/CoreBridge.sol"
  line: 51
  has: "return numGuardians * 2 / 3 + 1;"
  says: "quorum is two thirds of the guardians plus one: 13 of 19"
  for:
  - what
  - evidence-1
- id: "core"
  call: "0xe51638dad0ebaff103de9262f0c32796daa26d3d"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6E3fAce36bAAd05FE09d375Ef1464288B"
  says: "the vault trusts the Wormhole core at 0x98f3c9e6"
  for:
  - what
- id: "spoke"
  call: "0xe51638dad0ebaff103de9262f0c32796daa26d3d"
  fn: "getSpokeChainId(uint256)(uint256)"
  args: [0]
  is: "8453"
  says: "the vault's one spoke caliber is on Base (chain 8453)"
  for:
  - evidence-2
- id: "stale"
  call: "0xe51638dad0ebaff103de9262f0c32796daa26d3d"
  fn: "updateTotalAum()(uint256)"
  reverts_with: "0x62b249cd0000000000000000000000000000000000000000000000000000000000002105"
  says: "updateTotalAum reverts at the block with CaliberAccountingStale(8453)"
  for:
  - notes
- id: "threshold"
  call: "0xe51638dad0ebaff103de9262f0c32796daa26d3d"
  fn: "caliberStaleThreshold()(uint256)"
  is: "28800"
  says: "spoke data older than 28,800 seconds is stale"
  for:
  - notes
- id: "beacon-owner"
  call: "0xa3f42df673a77e1bba9f421f2ad67c7addb00edd"
  fn: "owner()(address)"
  is: "0x2A919D575B96e7a5260d7Dc26d2f26D9f67Bc46F"
  says: "the vault's beacon is owned by 0x2a919d57"
  for:
  - evidence-3
  - justification
  - admin
- id: "beacon-upgrade"
  selector: "0xa3f42df673a77e1bba9f421f2ad67c7addb00edd"
  fn: "upgradeTo(address)"
  says: "the beacon has upgradeTo, which replaces the vault's implementation"
  for:
  - evidence-3
  - justification
  - action
- id: "deposit"
  source: "0xebcf4e782f06f36a1568867ad6951addc72ce060"
  file: "src/machine/Machine.sol"
  lines: [428, 429]
  has: "IMachineShare($._shareToken).mint(receiver, shares);"
  says: "deposits take the accounting token and mint shares to the depositor's receiver"
  for:
  - what
- id: "redeem"
  source: "0xebcf4e782f06f36a1568867ad6951addc72ce060"
  file: "src/machine/Machine.sol"
  lines: [459, 460]
  has: "IERC20($._accountingToken).safeTransfer(receiver, assets);"
  says: "redeeming shares pays out the held accounting token"
  for:
  - what
  - evidence-2
  - whose
- id: "weth"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe51638dad0ebaff103de9262f0c32796daa26d3d"]
  is: "54748772101560157"
  says: "the vault holds 0.0547 WETH, its accounting token"
  for:
  - whose
- id: "team"
  source: "0xebcf4e782f06f36a1568867ad6951addc72ce060"
  file: "src/machine/Machine.sol"
  line: 64
  has: "makina.storage.Machine"
  says: "the verified source names Makina in its storage namespace"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the CCQ response is checked against Wormhole's current guardians with ecrecover, 13 of 19 (CoreBridge.sol:51,332); it sets the Base position's value; data is stale; the beacon owner upgrades"
  claims: "dc6de88667455a351b2ed1ca39736191d12e1c9ad1a0581364d623305e1c5150"
related:
- machine-e51638da-rotate-signer-before-migrating
---

## What happens

This vault values its position on another chain from data that 13 of Wormhole's 19 guardians sign with ECDSA. It does not matter who submits it. A quantum attacker who derives 13 keys can report a false value, then buy or redeem shares at a false price.

## Evidence

- [The vault's code](https://etherscan.io/address/0xebcf4e782f06f36a1568867ad6951addc72ce060#code) recovers each guardian signature with ecrecover and needs 13 of 19.
- A passing response sets the value of the [Base position](https://etherscan.io/address/0xe51638dad0ebaff103de9262f0c32796daa26d3d), which counts in the share price.
- The [beacon's owner](https://etherscan.io/address/0x2a919d575b96e7a5260d7dc26d2f26d9f67bc46f) can replace the vault's code.

## Reviewer notes

### Mechanism

updateSpokeCaliberAccountingData (Machine.sol 469) takes the call from whoever submits it; CaliberAccountingCCQ.decodeAndVerifyQueryResponse checks the signatures against the guardian set of the Wormhole core and stores the spoke's value. updateTotalAum adds it, and deposits and redemptions use the total. The stored data is stale at the block, so the next update would restart both. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 283 bytes
- EIP-1967 beacon slot at block 26,700,000: beacon 0xa3f42df673a77e1bba9f421f2ad67c7addb00edd, implementation() 0xebcf4e782f06f36a1568867ad6951addc72ce060
- owner() of the beacon at block 26,700,000: 0x2a919d575b96e7a5260d7dc26d2f26d9f67bc46f
- Etherscan for 0xe51638dad0ebaff103de9262f0c32796daa26d3d: verified, name BeaconProxy
- Sourcify for 0xebcf4e782f06f36a1568867ad6951addc72ce060: verified, name Machine
- value at block 26,700,000: 0.00 ETH + 1 priced token = $85
- Ruled out: a restriction on who submits the data.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: the guards are the ones the card names (the guardian quorum and the stale threshold, stale at the block, which the next update clears); MEDIUM kept (step 3: the beacon owner's upgrade).

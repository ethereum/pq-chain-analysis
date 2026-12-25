---
id: depositvault-ec67486d-signer-quorum
format: 2
title: "Stablecoin deposit vault pays withdrawals on forgeable Wormhole guardian keys"
status: confirmed
severity: MEDIUM
justification: "Forged guardian keys queue withdrawals of its reserves; the treasury role can move them out."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xec67486d91c81540aceeba95aeb197c044601d72"
  name: "DepositVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec67486d91c81540aceeba95aeb197c044601d72#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 14854
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a vault that checks a post-quantum attestation and move the reserves there."
evidence_level: source
checks:
- id: "core"
  call: "0xec67486d91c81540aceeba95aeb197c044601d72"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract reads Wormhole core as its verifier"
  for:
  - what
  - evidence-1
  - evidence-3
- id: "verify"
  source: "0xec67486d91c81540aceeba95aeb197c044601d72"
  file: "src/DepositVault.sol"
  line: 359
  has: "(IWormhole.VM memory vm_, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVAA);"
  says: "the contract accepts a message only after Wormhole verifies its guardian signatures"
  for:
  - what
  - evidence-1
  - justification
- id: "immutable"
  source: "0xec67486d91c81540aceeba95aeb197c044601d72"
  file: "src/DepositVault.sol"
  line: 34
  has: "IWormhole public immutable wormhole;"
  says: "the Wormhole verifier is fixed at construction"
  for:
  - evidence-3
- id: "no-setter"
  selector: "0xec67486d91c81540aceeba95aeb197c044601d72"
  fn: "setWormhole(address)"
  absent: true
  says: "there is no external Wormhole setter"
  for:
  - evidence-3
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "/contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core recovers each guardian signature with ecrecover"
  for:
  - what
  - evidence-2
  - justification
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "19 guardians need 13 signatures"
  for:
  - what
  - evidence-2
- id: "idx"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: "8"
  says: "the current guardian set is set 8"
  for:
  - notes
- id: "balance-0"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xec67486d91c81540aceeba95aeb197c044601d72"]
  is: "1587869720"
  says: "the contract holds this USDC balance"
  for:
  - what
  - whose
- id: "balance-1"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xec67486d91c81540aceeba95aeb197c044601d72"]
  is: "13282795000"
  says: "the contract holds this USDT balance"
  for:
  - what
  - whose
- id: "treasury-withdraw"
  source: "0xec67486d91c81540aceeba95aeb197c044601d72"
  file: "src/DepositVault.sol"
  line: 609
  has: "function emergencyTreasuryWithdraw(address token, uint256 amount) external onlyRole(TREASURY_ROLE) {"
  says: "the treasury role moves any token out to the treasury by a direct call"
  for:
  - evidence-3
  - justification
  - action
- id: "treasury-role"
  call: "0xec67486d91c81540aceeba95aeb197c044601d72"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xe1dcbdb91df27212a29bc27177c840cf2f819ecf2187432e1fac86c2dd5dfca9", "0x2ce8f1cdc84e2110aa44ab45ef5580a42ff30b85"]
  is: true
  says: "the treasury address holds the treasury role at the block"
  for:
  - evidence-3
  - justification
- id: "not-paused"
  call: "0xec67486d91c81540aceeba95aeb197c044601d72"
  fn: "paused()(bool)"
  is: false
  says: "the vault is not paused, so withdrawal messages are taken"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: submitWithdrawalVAA (DepositVault.sol 359) trusts the immutable Wormhole core, 13 of 19 guardians, the vault is not paused, and emergencyTreasuryWithdraw (609) is the treasury role's"
  claims: "fed3b141761f51a16eed632435fd3f20bdd1efde3f604e29dbfdd4bf24600b7b"
related:
- depositvault-ec67486d-rotate-signer-before-migrating
---

## What happens

This vault holds the USDC and USDT behind a stablecoin on Sui. It queues a withdrawal when a Wormhole message says so, and Wormhole believes ECDSA signatures of 13 of its 19 guardians. A quantum attacker who derives 13 keys can queue withdrawals of the reserves to any address.

## Evidence

- [The vault](https://etherscan.io/address/0xec67486d91c81540aceeba95aeb197c044601d72#code) accepts a withdrawal message only after the Wormhole core verifies it, then pays after a dispute period.
- [The core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 are enough.
- The Wormhole address is fixed in the code; the [treasury role](https://etherscan.io/address/0xec67486d91c81540aceeba95aeb197c044601d72#code) can move any token out.

## Reviewer notes

### Mechanism

submitWithdrawalVAA (DepositVault.sol 357) calls parseAndVerifyVM and records the withdrawal; finalizeWithdrawal (451) transfers the token after the dispute period, within daily limits. COLD_ROLE can invalidate a withdrawal in that time, so a watchful team can stop a forged one. The verifier is immutable and the contract isn't a proxy; Both need the vault unpaused, and it is not paused at the block. emergencyTreasuryWithdraw (609) lets the treasury role send the reserves to the fixed treasury address, and from there to a new vault. Rated MEDIUM (exposure rubric, step 3): a new deployment.

### Checks

- eth_getCode at block 26,700,000: 15,562 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xec67486d91c81540aceeba95aeb197c044601d72: verified, name DepositVault
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $14,854
- Ruled out: a setter for the Wormhole address: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: a new deployment the treasury moves the reserves to).

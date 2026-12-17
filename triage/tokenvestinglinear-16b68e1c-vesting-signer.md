---
id: tokenvestinglinear-16b68e1c-vesting-signer
format: 2
title: TokenVestingLinear copy lets one ECDSA signer redirect unclaimed schedules
status: candidate
severity: MEDIUM
justification: A forged signer approval redirects unactivated schedules; the owner can set the signer; the fix is a new deployment.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093"
  name: "TokenVestingLinear"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x370a976ecf1b02dd8f56279d55d85c946f4a3fc6"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Store no signer here; redeploy with a post-quantum check before paying schedules out.
evidence_level: source
checks:
- id: find
  source: "0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093"
  file: "src/TokenVestingLinear.sol"
  line: 115
  has: "address actualRecepientAddress = _findRecepientWallet(userSchedule, recepientAddress, signature);"
  says: "activation picks the wallet that receives the schedule"
  for: [what, evidence-1]
- id: sig-branch
  source: "0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093"
  file: "src/TokenVestingLinear.sol"
  line: 308
  has: "if (_validateSignature(userSchedule.user, recepientWallet, signature)) {"
  says: "any other wallet is accepted when the signer approves it"
  for: [what, evidence-1]
- id: recover
  source: "0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093"
  file: "src/TokenVestingLinear.sol"
  line: 326
  has: "address receivedAddress = ECDSA.recover(message, signature);"
  says: "the approval is recovered with ECDSA"
  for: [what, justification]
- id: cmp
  source: "0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093"
  file: "src/TokenVestingLinear.sol"
  line: 327
  has: "return (receivedAddress != address(0) && receivedAddress == signerAddress);"
  says: "only the stored signer counts"
  for: [what, justification]
- id: release
  source: "0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093"
  file: "src/TokenVestingLinear.sol"
  line: 132
  has: "bool success = token.transfer(to, amtToClaim);"
  says: "releaseTokens pays the vested part to the wallet holding the schedule"
  for: [what]
- id: set-signer
  source: "0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093"
  file: "src/TokenVestingLinear.sol"
  line: 163
  has: "function setSignerAddress(address signerAddress_) external onlyOwner {"
  says: "the owner can store another signer address"
  for: [justification, action]
- id: signer
  call: "0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093"
  fn: signerAddress()(address)
  is: "0x0000000000000000000000000000000000000001"
  says: "the stored signer is the placeholder 0x01, which no key controls"
  for: [what, evidence-2]
- id: root
  call: "0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093"
  fn: root()(bytes32)
  is: "0xd4a018f5a388f5565c34923b7d76e0f9abcfc0e78be64a8ec623bc4582f5ba16"
  says: "this copy's own Merkle root, different from the main deployment's"
  for: [notes]
- id: owner
  call: "0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093"
  fn: owner()(address)
  is: "0x370a976ecf1b02dd8f56279d55d85c946f4a3fc6"
  says: "the owner, the main deployment's owner, who can store a signer"
  for: [notes]
- id: owner-code
  code: "0x370a976ecf1b02dd8f56279d55d85c946f4a3fc6"
  is: contract
  says: "the owner is an account with code"
  for: [notes]
- id: token
  call: "0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093"
  fn: token()(address)
  is: "0x1bbe973bef3a977fc51cbed703e8ffdefe001fed"
  says: "the vested token"
  for: [notes]
- id: pool
  call: "0x1bbe973bef3a977fc51cbed703e8ffdefe001fed"
  fn: balanceOf(address)(uint256)
  args: ["0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093"]
  is: 947086411479855371903575
  says: "the contract holds 947,086.41148 PORTAL"
  for: [what, evidence-2, notes]
- id: symbol
  call: "0x1bbe973bef3a977fc51cbed703e8ffdefe001fed"
  fn: symbol()(string)
  is: "PORTAL"
  says: "the token symbol"
  for: [notes]
- id: funding
  logs: "0x1bbe973bef3a977fc51cbed703e8ffdefe001fed"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - null
  - "0x00000000000000000000000016b68e1c5d3b9b3028978d96e106d3a5c3b42093"
  from: 19328339
  to: 19328339
  has: "8ad58cce02c62765a6211cccf9a86d67c02bcb2a"
  says: "the deployer pushed the pool's whole funding, 10,000,000 PORTAL, in 258 blocks after deployment"
  for: [whose, notes]
sources:
- who: "skylenet:T-01a28275-d602-7285-b849-d9216feca6ba, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related:
- tokenvestinglinear-16b68e1c-rotate-signer-before-migrating
- tokenvestinglinear-8657f374-vesting-signer
---

## What happens

Users activate a Merkle-listed vesting schedule on this copy of TokenVestingLinear; a schedule may be redirected to another wallet when the stored signer approves it with ECDSA. The stored signer is a placeholder (0x01) that no key controls; the pool holds 947,086.41148 PORTAL.

## Evidence

- [activateVesting](https://etherscan.io/address/0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093#code) stores a Merkle-listed schedule under any wallet that an ECDSA signature of signerAddress approves; releaseTokens pays the wallet that holds it.
- The stored signer is [the placeholder](https://etherscan.io/address/0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093#code) 0x01, which no key controls; the contract holds 947,086.41148 PORTAL.

## Reviewer notes

### Mechanism

The source is the main deployment's, file for file: activateVesting (lines 110-117) checks the UserSchedule against this copy's own Merkle root, then _findRecepientWallet (295-313) returns the caller's address or the schedule's own Ethereum address, or any other wallet when _validateSignature (322-328) recovers signerAddress over (user id, wallet) with ECDSA. _seedUser (214-228) refuses a user id already activated, so only schedules not yet activated can be taken, by whoever has the leaf and its proof. releaseTokens (123-138) pays the vested part to the wallet holding the schedule. setSignerAddress (163, onlyOwner) stores another address. The copy was deployed with the placeholder signer, which passes the constructor's non-zero check, and its own Merkle root; the owner is the main deployment's owner.

### Checks

- eth_getCode at block 26,641,000: 5,510 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,641,000: 0x370a976ecf1b02dd8f56279d55d85c946f4a3fc6
- Sourcify/Blockscout/Routescan for 0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093: verified, name TokenVestingLinear
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,641,000: signer the placeholder 0x01 (no key controls it), owner 0x370a976ecf1b02dd8f56279d55d85c946f4a3fc6 (an account with code), token 0x1bbe973bef3a977fc51cbed703e8ffdefe001fed (PORTAL), 947,086.41148 held (not priced, so value.usd reads 0).
- Same source as the main deployment 0x8657f374 (the two files are identical); the runtime code differs only in the immutable Merkle root each deployment embeds (this copy's reads 0xd4a018f5a388f5565c34923b7d76e0f9abcfc0e78be64a8ec623bc4582f5ba16, the main deployment's 0x2f2f5cd0a5aa6f0683e58b0a54a62ef40bb8830bea3223b74e9d857a97f40025).
- whose: the deployer funded the pool in one deposit of 10,000,000 PORTAL 258 blocks after deployment (a scan of the token's transfers into the contract over its whole life found only that deposit), and the tokens leave only to the wallets that hold seeded schedules.
- Ruled out: an ERC-1271 or other scheme on the approval; ECDSA only.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-17: judgment written for task #3245 by skylenet's agent (GLM).

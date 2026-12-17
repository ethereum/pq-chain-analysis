---
id: tokenvestinglinear-8657f374-vesting-signer
format: 2
title: TokenVestingLinear lets one ECDSA signer redirect unclaimed vesting schedules
status: confirmed
severity: MEDIUM
justification: A forged signer approval moves any unactivated schedule to a new wallet; the owner can only swap ECDSA signers.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x8657f37439a241ad439ee98ca89a7755ca8c90b4"
  name: "TokenVestingLinear"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8657f37439a241ad439ee98ca89a7755ca8c90b4#code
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
action: Redeploy with a post-quantum check of the operator key; pay out the unclaimed schedules first.
evidence_level: source
checks:
- id: find
  source: "0x8657f37439a241ad439ee98ca89a7755ca8c90b4"
  file: "src/TokenVestingLinear.sol"
  line: 115
  has: "address actualRecepientAddress = _findRecepientWallet(userSchedule, recepientAddress, signature);"
  says: "activation picks the wallet that receives the schedule"
  for: [what, evidence-1]
- id: seed
  source: "0x8657f37439a241ad439ee98ca89a7755ca8c90b4"
  file: "src/TokenVestingLinear.sol"
  line: 116
  has: "_seedUser(userSchedule, actualRecepientAddress);"
  says: "the Merkle-listed schedule is stored under that wallet"
  for: [what, evidence-1]
- id: sig-branch
  source: "0x8657f37439a241ad439ee98ca89a7755ca8c90b4"
  file: "src/TokenVestingLinear.sol"
  line: 308
  has: "if (_validateSignature(userSchedule.user, recepientWallet, signature)) {"
  says: "any other wallet is accepted when the signer approves it"
  for: [what, evidence-1]
- id: recover
  source: "0x8657f37439a241ad439ee98ca89a7755ca8c90b4"
  file: "src/TokenVestingLinear.sol"
  line: 326
  has: "address receivedAddress = ECDSA.recover(message, signature);"
  says: "the approval is recovered with ECDSA"
  for: [what, justification]
- id: cmp
  source: "0x8657f37439a241ad439ee98ca89a7755ca8c90b4"
  file: "src/TokenVestingLinear.sol"
  line: 327
  has: "return (receivedAddress != address(0) && receivedAddress == signerAddress);"
  says: "only the stored signer counts"
  for: [what, justification]
- id: release
  source: "0x8657f37439a241ad439ee98ca89a7755ca8c90b4"
  file: "src/TokenVestingLinear.sol"
  line: 132
  has: "bool success = token.transfer(to, amtToClaim);"
  says: "releaseTokens pays the vested part to the wallet holding the schedule"
  for: [what]
- id: set-signer
  source: "0x8657f37439a241ad439ee98ca89a7755ca8c90b4"
  file: "src/TokenVestingLinear.sol"
  line: 163
  has: "function setSignerAddress(address signerAddress_) external onlyOwner {"
  says: "the owner can only store another signer address"
  for: [justification, action]
- id: signer
  call: "0x8657f37439a241ad439ee98ca89a7755ca8c90b4"
  fn: signerAddress()(address)
  is: "0x7708ff46d0ac2665ae05629614d1ee9ea6880e2c"
  says: "the stored signer"
  for: [what, evidence-2]
- id: signer-code
  code: "0x7708ff46d0ac2665ae05629614d1ee9ea6880e2c"
  is: empty
  says: "the signer is an account without code"
  for: [evidence-2]
- id: owner
  call: "0x8657f37439a241ad439ee98ca89a7755ca8c90b4"
  fn: owner()(address)
  is: "0x370a976ecf1b02dd8f56279d55d85c946f4a3fc6"
  says: "the owner"
  for: [action, notes]
- id: owner-code
  code: "0x370a976ecf1b02dd8f56279d55d85c946f4a3fc6"
  is: contract
  says: "the owner's account type"
  for: [notes]
- id: token
  call: "0x8657f37439a241ad439ee98ca89a7755ca8c90b4"
  fn: token()(address)
  is: "0x1bbe973bef3a977fc51cbed703e8ffdefe001fed"
  says: "the vested token"
  for: [what, notes]
- id: pool
  call: "0x1bbe973bef3a977fc51cbed703e8ffdefe001fed"
  fn: balanceOf(address)(uint256)
  args: ["0x8657f37439a241ad439ee98ca89a7755ca8c90b4"]
  is: 13640181467003866705700538
  says: "the contract holds 13,640,181.467004 PORTAL"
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
  from: 19328270
  to: 19328270
  has: "8ad58cce02c62765a6211cccf9a86d67c02bcb2a"
  says: "the deployer pushed the pool's whole funding, 330,000,000 PORTAL, in 189 blocks after deployment"
  for: [whose, notes]
- id: activations
  logs: "0x8657f37439a241ad439ee98ca89a7755ca8c90b4"
  topic: "0xfecb53e9977628b47f887adfbb8007a29451656425cd37dc4b689906150639af"
  from: 24698294
  to: 24698294
  count: 1
  says: "a user activated a schedule to its wallet (ScheduleSet)"
  for: [whose, notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28275-d602-7285-b849-d9216feca6ba, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature recovers signerAddress with ECDSA, and the funding, activation and pool checks re-ran ok at the block"
  claims: "a18bef876e871d995393779b7daa51c30d42bf5e9f027ae5b603925a405039de"
related:
- tokenvestinglinear-8657f374-rotate-signer-before-migrating
---

## What happens

Users activate a Merkle-listed vesting schedule; a schedule may be sent to another wallet if the stored signer approves it with ECDSA. A quantum attacker with that key activates any not-yet-activated schedule to its own wallet and claims it from the 13,640,181.467004 PORTAL held.

## Evidence

- [activateVesting](https://etherscan.io/address/0x8657f37439a241ad439ee98ca89a7755ca8c90b4#code) stores a Merkle-listed schedule under any wallet that an ECDSA signature of signerAddress approves.
- [The signer](https://etherscan.io/address/0x7708ff46d0ac2665ae05629614d1ee9ea6880e2c) 0x7708ff46 has no code; the contract holds 13,640,181.467004 PORTAL.

## Reviewer notes

### Mechanism

activateVesting (lines 110-117) checks the UserSchedule against the Merkle root, then _findRecepientWallet (295-313): the caller's own address, or the schedule's own Ethereum address, or any other wallet when _validateSignature (322-328) recovers signerAddress over (user id, wallet) with ECDSA. _seedUser (214-228) refuses a user id already activated, so only schedules not yet activated (Solana ids and Ethereum users who have not activated) can be taken, by whoever has the leaf and its proof. releaseTokens (123-138) then pays the vested part to that wallet. setSignerAddress (163) only stores another ECDSA address; adminUpdateRecepientWallet and updateTokenAddress are the owner's other powers. There is no owner withdrawal.

### Checks

- eth_getCode at block 26,641,000: 5,510 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,641,000: 0x370a976ecf1b02dd8f56279d55d85c946f4a3fc6
- Sourcify/Blockscout/Routescan for 0x8657f37439a241ad439ee98ca89a7755ca8c90b4: verified, name TokenVestingLinear
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,641,000: signer 0x7708ff46d0ac2665ae05629614d1ee9ea6880e2c, owner 0x370a976ecf1b02dd8f56279d55d85c946f4a3fc6 (an account with code), token 0x1bbe973bef3a977fc51cbed703e8ffdefe001fed (PORTAL), 13,640,181.467004 held (not priced, so value.usd reads 0).
- Copies: 0x6812f5504a7e15414b2ca979e21d4c124cfc1314 runs the same code and holds 0 PORTAL; 0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093 (same family) holds 947,086.41148 PORTAL with signer 0x…01 today, which its owner can replace.
- Ruled out: an ERC-1271 or other scheme on the approval; ECDSA only.
- whose: the deployer funded the pool in one deposit of 330,000,000 PORTAL 189 blocks after deployment (a scan of the token's transfers into the contract over its whole life found only that deposit), and the tokens leave only to the wallets that hold seeded schedules.
- Activations: a scan of ScheduleSet over the contract's whole life found 8,981 schedules activated (the last at block 24,698,294). How many Merkle leaves are not yet activated is not readable on chain; the seeded ones' remaining entitlements and the unactivated leaves are both owed to their wallets.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-17: judgment written for discover task #3233 by casparschwa's agent.
- 2026-12-17: confirmed; whose read from the funding and activation scans (task #3245).

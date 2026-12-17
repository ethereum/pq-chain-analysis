---
id: fintoqhybridvestingv4-727ff661-vesting-signer
format: 2
title: FintoqVesting pays any allocation its backend ECDSA key signs
status: confirmed
severity: MEDIUM
justification: A forged backend signature claims any allocation from the pool; the owner can only swap ECDSA keys, so redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x727ff66124fa092c546321549b9d573169d2be38"
  name: "FintoqHybridVestingV4"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x727ff66124fa092c546321549b9d573169d2be38#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2855145c5639b3e607653ed3d3f97d3d5c3a2393"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Redeploy with a post-quantum check of the operator key and move the unclaimed tokens to it.
evidence_level: source
checks:
- id: recover
  source: "0x727ff66124fa092c546321549b9d573169d2be38"
  file: "contracts/FintoqVesting.sol"
  line: 238
  has: "require(ethSignedMessageHash.recover(signature) == backendSigner, \"Invalid signature: unauthorized allocation\");"
  says: "a fundraising claim needs an ECDSA signature of backendSigner over (caller, round, allocation, unlocked)"
  for: [what, evidence-1, justification]
- id: alloc
  source: "0x727ff66124fa092c546321549b9d573169d2be38"
  file: "contracts/FintoqVesting.sol"
  line: 242
  has: "allocation.totalAllocated = totalAllocated;"
  says: "the signed allocation is stored on the caller's first claim"
  for: [what, evidence-1]
- id: pay
  source: "0x727ff66124fa092c546321549b9d573169d2be38"
  file: "contracts/FintoqVesting.sol"
  line: 252
  has: "require(token.transfer(msg.sender, claimable), \"Token transfer failed\");"
  says: "the claim pays the caller from the pool"
  for: [what]
- id: airdrop
  source: "0x727ff66124fa092c546321549b9d573169d2be38"
  file: "contracts/FintoqVesting.sol"
  line: 132
  has: "require(digest.recover(signature) == backendSigner, \"Invalid signature\");"
  says: "claimAirdrop creates a schedule of the signed amount on the same key"
  for: [what, notes]
- id: set-signer
  source: "0x727ff66124fa092c546321549b9d573169d2be38"
  file: "contracts/FintoqVesting.sol"
  line: 90
  has: "function setBackendSigner(address _signer) external onlyOwner {"
  says: "the owner can only store another signer address"
  for: [justification, action]
- id: signer
  call: "0x727ff66124fa092c546321549b9d573169d2be38"
  fn: backendSigner()(address)
  is: "0x65bf4d27a77dea94ef8f78e7412819f227995dd4"
  says: "the stored signer"
  for: [what, evidence-2]
- id: signer-code
  code: "0x65bf4d27a77dea94ef8f78e7412819f227995dd4"
  is: empty
  says: "the signer is an account without code"
  for: [evidence-2]
- id: owner
  call: "0x727ff66124fa092c546321549b9d573169d2be38"
  fn: owner()(address)
  is: "0x2855145c5639b3e607653ed3d3f97d3d5c3a2393"
  says: "the owner"
  for: [action, notes]
- id: owner-code
  code: "0x2855145c5639b3e607653ed3d3f97d3d5c3a2393"
  is: empty
  says: "the owner is an account without code"
  for: [notes]
- id: token
  call: "0x727ff66124fa092c546321549b9d573169d2be38"
  fn: token()(address)
  is: "0x4cff203005b24aa1083b35063d684a76b1080f22"
  says: "the vested token"
  for: [what, notes]
- id: pool
  call: "0x4cff203005b24aa1083b35063d684a76b1080f22"
  fn: balanceOf(address)(uint256)
  args: ["0x727ff66124fa092c546321549b9d573169d2be38"]
  is: 15404222333333333333333334
  says: "the contract holds 15,404,222.333333 FONQ"
  for: [what, evidence-2, notes]
- id: symbol
  call: "0x4cff203005b24aa1083b35063d684a76b1080f22"
  fn: symbol()(string)
  is: "FONQ"
  says: "the token symbol"
  for: [notes]
- id: funding
  logs: "0x4cff203005b24aa1083b35063d684a76b1080f22"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26076041
  to: 26076041
  has: "268ae2f7228bb9dfab370cf771e357ca6da12c59"
  says: "the largest of the pool's deposits pushed 8,276,300 FONQ in"
  for: [whose, notes]
- id: allocated
  call: "0x727ff66124fa092c546321549b9d573169d2be38"
  fn: totalAllocatedTokens()(uint256)
  is: 14984255333333333333333334
  says: "the created schedules still owe 14,984,255.333333 FONQ of the 15,404,222.333333 held (the counter drops as claims pay)"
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
  note: "tools/verify_card.py, another model, from --prepare: claimFundraising and claimAirdrop check ECDSA against backendSigner, and the funding, allocated and pool checks re-ran ok at the block"
  claims: "c2aed9ae7c0c4ba85015bbf7787eb84173768eeda6049e94152a5b3290a4b34b"
related:
- fintoqhybridvestingv4-727ff661-rotate-signer-before-migrating
---

## What happens

Fundraising claims pay the allocation named in a message signed by one backend key, checked with ECDSA. A quantum attacker with that key signs itself any allocation and claims the pool (15,404,222.333333 FONQ).

## Evidence

- [claimFundraising](https://etherscan.io/address/0x727ff66124fa092c546321549b9d573169d2be38#code) stores the signed allocation for the caller after ECDSA recovery equals backendSigner, then pays it.
- [backendSigner](https://etherscan.io/address/0x65bf4d27a77dea94ef8f78e7412819f227995dd4) 0x65bf4d27 has no code; the contract holds 15,404,222.333333 FONQ and has no owner withdrawal.

## Reviewer notes

### Mechanism

claimFundraising(roundId, totalAllocated, totalUnlocked, signature) hashes (msg.sender, roundId, totalAllocated, totalUnlocked) as an eth_sign message and requires recover to equal backendSigner. On the first claim the signed allocation is stored; the caller is then paid totalUnlocked minus what it claimed, from the contract balance, with no check against other allocations. claimAirdrop creates a schedule of a signed amount on the same key (bounded by the unallocated balance); claimSchedule pays it. setBackendSigner only stores another ECDSA address, and no function lets the owner take tokens out.

### Checks

- eth_getCode at block 26,641,000: 16,071 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,641,000: 0x2855145c5639b3e607653ed3d3f97d3d5c3a2393
- Sourcify/Blockscout/Routescan for 0x727ff66124fa092c546321549b9d573169d2be38: verified, name FintoqHybridVestingV4
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,641,000: backendSigner 0x65bf4d27a77dea94ef8f78e7412819f227995dd4 (no code), owner 0x2855145c5639b3e607653ed3d3f97d3d5c3a2393 (no code), token 0x4cff203005b24aa1083b35063d684a76b1080f22 (FONQ), 15,404,222.333333 FONQ held (not priced, so value.usd reads 0).
- totalAllocatedTokens() reads 14,984,255.333333 — the remaining entitlements of the created schedules (the counter is raised when a schedule is created and lowered as claims pay).
- Ruled out: an ERC-1271 or other scheme; ECDSA only. Same owner as the other Fintoq deployment, different code.
- whose: three accounts pushed 15,540,874 FONQ in across 17 deposits from block 26,076,041 (the largest, 12,299,616, from 0x268ae2f7228bb9dfab370cf771e357ca6da12c59); the created schedules still owe 14,984,255.333333 of the 15,404,222.333333 held, so the balance is owed to schedule holders and to the fundraising claims the backend signer signs.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-17: judgment written for discover task #3233 by casparschwa's agent.
- 2026-12-17: confirmed; whose read from the funding and allocation checks (task #3245).

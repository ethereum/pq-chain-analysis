---
id: fintoqhybridvesting-360223ca-vesting-signer
format: 2
title: FintoqHybridVesting pays any allocation its backend ECDSA key signs
status: confirmed
severity: MEDIUM
justification: A forged backend signature claims any allocation from the pool; the owner can only swap ECDSA keys, so redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x360223caa5649f0400c41b5d922fd26c9be98bec"
  name: "FintoqHybridVesting"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x360223caa5649f0400c41b5d922fd26c9be98bec#code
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
  source: "0x360223caa5649f0400c41b5d922fd26c9be98bec"
  file: "contracts/FintoqHybridVesting.sol"
  line: 89
  has: "require(ethSignedMessageHash.recover(signature) == backendSigner, \"Invalid signature: unauthorized allocation\");"
  says: "a fundraising claim needs an ECDSA signature of backendSigner over (caller, round, allocation, unlocked)"
  for: [what, evidence-1, justification]
- id: alloc
  source: "0x360223caa5649f0400c41b5d922fd26c9be98bec"
  file: "contracts/FintoqHybridVesting.sol"
  line: 95
  has: "allocation.totalAllocated = totalAllocated;"
  says: "the signed allocation is stored on the caller's first claim"
  for: [what, evidence-1]
- id: pay
  source: "0x360223caa5649f0400c41b5d922fd26c9be98bec"
  file: "contracts/FintoqHybridVesting.sol"
  line: 108
  has: "require(token.transfer(msg.sender, claimable), \"Token transfer failed\");"
  says: "the claim pays the caller from the pool"
  for: [what]
- id: set-signer
  source: "0x360223caa5649f0400c41b5d922fd26c9be98bec"
  file: "contracts/FintoqHybridVesting.sol"
  line: 71
  has: "function setBackendSigner(address _signer) external onlyOwner {"
  says: "the owner can only store another signer address"
  for: [justification, action]
- id: signer
  call: "0x360223caa5649f0400c41b5d922fd26c9be98bec"
  fn: backendSigner()(address)
  is: "0xc18dc974a75971bd9c73c944a8f33e3cf6b45829"
  says: "the stored signer"
  for: [what, evidence-2]
- id: signer-code
  code: "0xc18dc974a75971bd9c73c944a8f33e3cf6b45829"
  is: empty
  says: "the signer is an account without code"
  for: [evidence-2]
- id: owner
  call: "0x360223caa5649f0400c41b5d922fd26c9be98bec"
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
  call: "0x360223caa5649f0400c41b5d922fd26c9be98bec"
  fn: token()(address)
  is: "0x4480432a91a1de5fd574367e4e04683dab13ddc7"
  says: "the vested token"
  for: [what, notes]
- id: pool
  call: "0x4480432a91a1de5fd574367e4e04683dab13ddc7"
  fn: balanceOf(address)(uint256)
  args: ["0x360223caa5649f0400c41b5d922fd26c9be98bec"]
  is: 990000000000000000000000
  says: "the contract holds 990,000 ABC"
  for: [what, evidence-2, notes]
- id: symbol
  call: "0x4480432a91a1de5fd574367e4e04683dab13ddc7"
  fn: symbol()(string)
  is: "ABC"
  says: "the token symbol"
  for: [notes]
- id: funding
  logs: "0x4480432a91a1de5fd574367e4e04683dab13ddc7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 25586568
  to: 25586568
  has: "c18dc974a75971bd9c73c944a8f33e3cf6b45829"
  says: "the backend signer's key pushed 1,000,000 ABC into the pool 187 blocks after deployment"
  for: [whose, notes]
- id: allocated
  call: "0x360223caa5649f0400c41b5d922fd26c9be98bec"
  fn: totalAllocatedTokens()(uint256)
  is: 11000000000000000000000
  says: "the on-chain schedules still owe 11,000 ABC of the 990,000 held; the rest pays fundraising claims the backend signer signs"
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
  note: "tools/verify_card.py, another model, from --prepare: claimFundraising pays the allocation after ECDSA recovery equals backendSigner, and the funding, allocated and pool checks re-ran ok at the block"
  claims: "6874ad98912e914a2313a8e80f6ea46315f10ceb255a743eb1fca3d67ce45b35"
related:
- fintoqhybridvesting-360223ca-rotate-signer-before-migrating
---

## What happens

Fundraising claims pay the allocation named in a message signed by one backend key, checked with ECDSA. A quantum attacker with that key signs itself any allocation and claims the pool (990,000 ABC).

## Evidence

- [claimFundraising](https://etherscan.io/address/0x360223caa5649f0400c41b5d922fd26c9be98bec#code) stores the signed allocation for the caller after ECDSA recovery equals backendSigner, then pays it.
- [backendSigner](https://etherscan.io/address/0xc18dc974a75971bd9c73c944a8f33e3cf6b45829) 0xc18dc974 has no code; the contract holds 990,000 ABC and has no owner withdrawal.

## Reviewer notes

### Mechanism

claimFundraising(roundId, totalAllocated, totalUnlocked, signature) hashes (msg.sender, roundId, totalAllocated, totalUnlocked) as an eth_sign message and requires recover to equal backendSigner. On the first claim the signed allocation is stored; the caller is then paid totalUnlocked minus what it claimed, from the contract balance, with no check against other allocations. setBackendSigner only stores another ECDSA address, and no function lets the owner take tokens out.

### Checks

- eth_getCode at block 26,641,000: 9,657 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,641,000: 0x2855145c5639b3e607653ed3d3f97d3d5c3a2393
- Sourcify/Blockscout/Routescan for 0x360223caa5649f0400c41b5d922fd26c9be98bec: verified, name FintoqHybridVesting
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,641,000: backendSigner 0xc18dc974a75971bd9c73c944a8f33e3cf6b45829 (no code), owner 0x2855145c5639b3e607653ed3d3f97d3d5c3a2393 (no code), token 0x4480432a91a1de5fd574367e4e04683dab13ddc7 (ABC), 990,000 ABC held (not priced, so value.usd reads 0).
- whose: the backend signer's key funded the pool (a scan of the token's transfers into the contract from deployment to the block found only that 1,000,000 ABC deposit), and the tokens leave only through claims that name their recipient and amount; totalAllocatedTokens() reads the 11,000 ABC the on-chain schedules still owe.
- Ruled out: an ERC-1271 or other scheme; ECDSA only. Same owner as the other Fintoq deployment, different code.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-17: judgment written for discover task #3233 by casparschwa's agent.
- 2026-12-17: confirmed; whose read from the funding and allocation checks (task #3245).

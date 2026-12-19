---
id: weightedpool-b8264ce7-signed-shortcut-lost
format: 2
title: Balancer pool token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit signatures of holders whose accounts take real code stop counting; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8264ce7758d8f53b300736c9c75d89a8ff73265'
  name: WeightedPool
  code: verified
  code_url: https://etherscan.io/address/0xb8264ce7758d8f53b300736c9c75d89a8ff73265#code
  copies: 191
  family: 650eb6b66beed8da1f1208ee46dd9be0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit once your account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xb8264ce7758d8f53b300736c9c75d89a8ff73265'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  line: 145
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  source: '0xb8264ce7758d8f53b300736c9c75d89a8ff73265'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  lines:
  - 146
  - 147
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0xb8264ce7758d8f53b300736c9c75d89a8ff73265'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  line: 150
  has: _vault.approve(owner, spender, amount);
  says: a valid permit sets the owner's allowance in the vault
  for:
  - what
- id: direct-approve-src
  source: '0xb8264ce7758d8f53b300736c9c75d89a8ff73265'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  line: 96
  has: _vault.approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-approve
  call: '0xb8264ce7758d8f53b300736c9c75d89a8ff73265'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x527aaa1e58c6ca37696fd88f709a2a892afbc9d5'
  is: true
  says: a direct approve without a signature succeeds at the block, while the pool is paused
  for:
  - action
  - justification
- id: symbol
  call: '0xb8264ce7758d8f53b300736c9c75d89a8ff73265'
  fn: symbol()(string)
  is: 50SEV-50WETH
  says: the pool token's symbol
  for:
  - what
- id: registered
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolRegistered(address)(bool)
  args:
  - '0xb8264ce7758d8f53b300736c9c75d89a8ff73265'
  is: true
  says: the Balancer V3 vault lists this address as a registered pool
  for:
  - evidence-2
- id: paused
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolPaused(address)(bool)
  args:
  - '0xb8264ce7758d8f53b300736c9c75d89a8ff73265'
  is: true
  says: the vault reports the pool paused
  for:
  - evidence-2
  - what
- id: vault
  call: '0xb8264ce7758d8f53b300736c9c75d89a8ff73265'
  fn: getVault()(address)
  is: '0xbA1333333333a1BA1108E8412f11850A5C319bA9'
  says: the pool token's accounting lives in this Balancer V3 vault
  for:
  - evidence-2
- id: supply
  call: '0xb8264ce7758d8f53b300736c9c75d89a8ff73265'
  fn: totalSupply()(uint256)
  is: '1000000'
  says: the total supply is the minimum of 1,000,000 wei
  for:
  - what
- id: zero-holds
  call: '0xb8264ce7758d8f53b300736c9c75d89a8ff73265'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000000'
  says: the zero address holds the whole supply
  for:
  - what
- id: pause-mgr
  code: '0x07a956e0423f61e84a8ce859bffcaa2bf5cd38a8'
  is: empty
  says: the pool's pause manager (vault getPoolRoleAccounts) is an account without code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8264ce7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Balancer V3 WeightedPool 50SEV-50WETH (verified since the first reading; rewritten from source):
    permit recovers the signer with ECDSA and reverts unless it is the owner, with no ERC-1271 path; approve stays
    direct. Re-rated from LOW to INFORMATIONAL PQ-19. The pool is paused and its minimum supply sits at the zero
    address; the pause manager (no code) can unpause while the window is open. Refuter agreed; no correction by
    the reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only ECDSA.recover == owner (BalancerPoolToken.sol:145-147) and approve (line 96) sets the caller's allowance directly; node reads confirm paused, supply and vault state"
  claims: "a012df598cb061c54f2c3b3acad75f2b1f3de70d35b39769a3ad5a4dda31e340"
related: []
---

## What happens

This 50SEV-50WETH Balancer pool token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The pool is paused, and only its minimum supply exists, held by the zero address.

## Evidence

- [permit](https://etherscan.io/address/0xb8264ce7758d8f53b300736c9c75d89a8ff73265#code) recovers the signer with ECDSA and reverts unless it equals the owner; approve needs no signature.
- The [Balancer vault](https://etherscan.io/address/0xba1333333333a1ba1108e8412f11850a5c319ba9) lists the pool as registered and paused.

## Reviewer notes

### Mechanism

permit (BalancerPoolToken.sol, lines 127-150) checks the deadline, uses nonces(owner), builds the EIP-712 digest, recovers it with ECDSA.recover and reverts with ERC2612InvalidSigner unless the recovered signer equals owner; it then calls the vault's approve(owner, spender, amount). approve (lines 94-98) calls the same vault function with msg.sender as owner, no signature. The token's vault is 0xba13...9ba9 (getVault). State at block 26,438,999: the vault reports the pool registered and paused; its pause manager is 0x07a9...38a8, an account without code, and the pause window ends at timestamp 1,857,825,455, after the block's 1,794,969,479. Total supply is 1,000,000 wei, all held by the zero address (the vault's minimum supply), so no holder has pool tokens now.

### Checks

- Header facts: this address alone, at block 26,438,999; 191 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit compares only the ECDSA-recovered address with owner (lines 145-148).
- Ruled out: a closed path: the pool is paused, but its pause manager is an account without code that can unpause it while the pause window lasts, and the pause ends with the buffer period anyway.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the precompile, and nothing is locked; approve stays open by direct call.
- Ruled out: other copies: about 191 addresses run this code; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

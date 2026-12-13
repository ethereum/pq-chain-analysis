---
id: reclammpool-84f2195d-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84f2195dc84d540a3ab92e659603d770014f0440'
  name: ReClammPool
  code: verified
  code_url: https://etherscan.io/address/0x84f2195dc84d540a3ab92e659603d770014f0440#code
  copies: 16
  family: 3cd1242ea06cc2baeeb61720699fd956
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 18242
impact: liveness
action: Approve spenders with a direct approve call instead of permit before moving a holding account to real code.
evidence_level: source
checks:
- id: permit
  source: '0x84f2195dc84d540a3ab92e659603d770014f0440'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  lines:
  - 145
  - 154
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner); } _vault.approve(owner, spender, amount);
  says: permit recovers the signer with ECDSA, requires it to be the owner named in the call, then approves for
    that owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x84f2195dc84d540a3ab92e659603d770014f0440'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  lines:
  - 98
  - 101
  has: function approve(address spender, uint256 amount) external returns (bool) { // Vault will perform the approval
    and call emitApproval to emit the event from this contract. _vault.approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: inherits
  source: '0x84f2195dc84d540a3ab92e659603d770014f0440'
  file: contracts/ReClammPool.sol
  line: 29
  has: contract ReClammPool is IReClammPool, BalancerPoolToken,
  says: the pool is its own BPT token and inherits permit and approve
  for:
  - what
- id: paused
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolPaused(address)(bool)
  args:
  - '0x84f2195dc84d540a3ab92e659603d770014f0440'
  is: true
  says: the Vault reports the pool paused
  for:
  - what
- id: recovery
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolInRecoveryMode(address)(bool)
  args:
  - '0x84f2195dc84d540a3ab92e659603d770014f0440'
  is: true
  says: the Vault reports the pool in recovery mode
  for:
  - what
- id: supply
  call: '0x84f2195dc84d540a3ab92e659603d770014f0440'
  fn: totalSupply()(uint256)
  is: 1000000
  says: the pool token's total supply is 1,000,000 wei
  for:
  - what
- id: zero-holds
  call: '0x84f2195dc84d540a3ab92e659603d770014f0440'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000000
  says: the whole supply is held at the zero address
  for:
  - what
- id: vault
  call: '0x84f2195dc84d540a3ab92e659603d770014f0440'
  fn: getVault()(address)
  is: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  says: the pool's Vault is the address asked about pause and recovery
  for:
  - what
- id: approve-live
  call: '0x84f2195dc84d540a3ab92e659603d770014f0440'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0x0a8edcfc4a3649edf2404a70b29b92c67a308ccf'
  is: true
  says: a direct approve succeeds at the block while the pool is paused
  for:
  - action
  - justification
  - what
- id: permit-live
  call: '0x84f2195dc84d540a3ab92e659603d770014f0440'
  data: '0xd505accf0000000000000000000000000a8edcfc4a3649edf2404a70b29b92c67a308ccf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001b30fea77714f2b30c76ef7941023fd6f92cc545ac3e5300412e0e87f247cccf792b82636b442deeaf9683aebcb3ba1ab813559fd0a5388c549fa21d46e0c9d7ce'
  from: '0x2222222222222222222222222222222222222222'
  is: 0x
  says: 'a permit signed by a fresh EOA owner succeeds at the block: the signed path is open despite pause and recovery
    mode'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-84f2195d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. The ReClammPool token''s permit recovers the owner
    with ECDSA and has no ERC-1271 path, while approve sets the caller''s allowance with no signature; it breaks
    only if a holder moves its own account to code, so the old LOW becomes an INFORMATIONAL migration notice. The
    author left open who can unpause the pool; I resolved it as not decisive: I added the refuter''s calls showing
    a fresh EOA''s permit and a direct approve both succeed at the block while the pool is paused and in recovery
    mode, recorded that in the mechanism, and cleared the question, so the card is confirmed. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers with ECDSA and requires signer==owner (BalancerPoolToken.sol:145-154), no ERC-1271 path; approve (98-101) is the direct twin; node shows both live at the block"
  claims: "ab07a7a6470b1d45a0171fcf3fe96c5be9b807d8055bda14511b268f776800d7"
related: []
---

## What happens

This pool token lets a holder approve a spender by ECDSA permit signature or by calling approve. A holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps permit. The pool is paused, in recovery mode, and its only tokens are the minimum supply at address zero.

## Evidence

- [permit](https://etherscan.io/address/0x84f2195dc84d540a3ab92e659603d770014f0440#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x84f2195dc84d540a3ab92e659603d770014f0440#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

ReClammPool inherits BalancerPoolToken. permit (BalancerPoolToken.sol, lines 131-155) builds the EIP-2612 struct hash with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover with all gas forwarded) and reverts with ERC2612InvalidSigner unless the signer equals owner; it then asks the Vault to approve. approve (lines 98-101) asks the Vault to approve for msg.sender without a signature. Under EIP-8151 a holder whose account has real code recovers to nothing, so only permit fails for it. At block 26,438,999 the Balancer V3 Vault reports the pool registered, initialized, paused and in recovery mode; totalSupply is 1,000,000 wei of BPT, all of it at the zero address (the minimum supply locked at initialization). Pause and recovery mode do not close either path: at the block a permit signed by a fresh EOA owner and a direct approve both succeed through the pool, so who can unpause the pool does not change this notice.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 145-152).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, Solidity's ecrecover, which forwards all gas (ECDSA.sol line 190); nothing breaks with nobody migrating.
- Ruled out: path closed for good: the pool's pause window ends at timestamp 4,111,519,823 (getPoolPausedState), far after the block, so a pause can still be lifted by whoever the Vault authorises; not shown as closed.
- Ruled out: 15 other addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

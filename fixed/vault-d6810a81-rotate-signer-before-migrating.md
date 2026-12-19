---
id: vault-d6810a81-rotate-signer-before-migrating
format: 2
title: Onrail Core LP's priority signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the priority signer's account takes real code; the manager can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  name: Vault
  project: onrail
  code: verified
  code_url: https://etherscan.io/address/0xce11dc27df9112c11719e8614f7da3f4501a3e37#code
  proxy_of: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2318607c05c87ad7aa14dca14a819af7de88c911'
value:
  usd: 8596
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new priority signer with the manager before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/utils/Signature.sol
  line: 63
  has: signer = ecrecover(msgHash, v, r, s);
  says: the approval's signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: prio-recover
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/vault/PoolUserOps.sol
  lines:
  - 165
  - 168
  has: _checkPrioritySignerAddress(signer);
  says: a priority redemption recovers the approval's signer and checks it
  for:
  - evidence-1
  - what
- id: prio-check
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/vault/Management.sol
  line: 71
  has: require(addr == managementState().prioritySigner || _isManagerOrAdmin(addr));
  says: the signer must be the stored priority signer, the manager or the admin
  for:
  - evidence-1
  - justification
  - what
- id: prio-slot
  storage: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  slot: '0x65'
  is: '0x0000000000000000000000001d37e8e66d5baebdd022f54774dce6d6987a3e39'
  says: the stored priority signer is 0x1d37e8e6...3e39
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x1d37e8e66d5baebdd022f54774dce6d6987a3e39'
  is: empty
  says: the priority signer has no code at the block
  for:
  - notes
- id: setter
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/vault/Management.sol
  lines:
  - 83
  - 86
  has: _checkAtLeastManager();
  says: _setPrioritySigner replaces the signer and needs at least the manager
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-cmd
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/vault/Dispatcher.sol
  line: 245
  has: _setPrioritySigner(addr);
  says: the dispatcher's SET_PRIORITY_SIGNER command calls the setter
  for:
  - action
  - evidence-2
- id: manager
  storage: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  slot: '0xfa'
  is: '0x00000000000000000000000026f9d43abccd0da7b57ce231d7c29f4586019c8c'
  says: the manager is 0x26f9d43a...8c8c
  for:
  - action
  - evidence-2
  - justification
  - what
- id: manager-code
  code: '0x26f9d43abccd0da7b57ce231d7c29f4586019c8c'
  is: empty
  says: the manager has no code at the block
  for:
  - notes
- id: plain
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/Vault.sol
  lines:
  - 225
  - 229
  has: _requestRedemption(shares, msg.sender);
  says: an owner can request a redemption by its own call with no approval
  for:
  - evidence-2
- id: pool-state
  storage: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  slot: '0x0'
  is: '0x0000000000000000000000002b86f1fe0000179e6af35dbb0000000000000000'
  says: bit 0 (pool paused) is zero
  for:
  - notes
- id: lp-state
  storage: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  slot: '0x32'
  is: '0x0000000000000000000000000000000000000000000000000000b458566a0900'
  says: the LP token's paused byte is zero
  for:
  - notes
- id: deposit-pull
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/vault/PoolUserOps.sol
  line: 74
  has: _acquireUsdc(owner, assets);
  says: deposits pull the depositors' own USDC into the vault
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  is: '8598090348'
  says: the vault holds 8,598.09 USDC
  for:
  - whose
- id: name
  call: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  fn: name()(string)
  is: Onrail Core LP
  says: the proxy's name is Onrail Core LP
  for:
  - notes
- id: team
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/Vault.sol
  line: 5
  has: '@title Onrail Vault'
  says: the verified source's title names Onrail
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d6810a81-r, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). Onrail Core LP accepts a fee-paying priority redemption
    only with an ECDSA approval equal to the stored priority signer 0x1d37...3e39, the manager or the admin, with
    no ERC-1271 path and no fixed gas; the manager (no code) can replace the signer, and holders can still request
    a plain redemption. It holds 8,598.09 USDC of users'' deposits. The relayer gas issue is the separate card vault-d6810a81-sender-gas-limits.
    The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: priority approval recovered by ecrecover must match priority signer, manager or admin (Management.sol:71); manager-gated _setPrioritySigner (lines 83-86) replaces it"
  claims: "ad246be8cfbb90491e934fc16dace7825a02129ae61a7ebb044649691f372d15"
related: []
---

## What happens

Onrail Core LP accepts a fee-paying priority redemption only with an ECDSA approval from its stored priority signer, its manager or its admin. If the signer's account takes real code, its approvals fail until the manager sets a new one; an EIP-7702 delegation keeps working.

## Evidence

- [The implementation](https://etherscan.io/address/0xce11dc27df9112c11719e8614f7da3f4501a3e37#code) recovers a priority approval with ecrecover and accepts the priority signer 0x1d37…3e39, the manager or the admin.
- [The manager](https://etherscan.io/address/0x26f9d43abccd0da7b57ce231d7c29f4586019c8c) can replace the priority signer; holders can still redeem through the plain queue without any approval.

## Reviewer notes

### Mechanism

0xd6810a81 is an EIP-1967 proxy (name Onrail Core LP) of Vault 0xce11dc27. requestRedemption with a fee, bucket, order nonce, deadline and v, r, s (Vault.sol lines 231-248, or command REQUEST_REDEMPTION_BUCKET through the dispatcher) reaches _requestRedemption (PoolUserOps.sol lines 142-172): it hashes the order with the owner's priority nonce, recovers the signer with ecrecover (Signature.sol line 63, EIP-191 wrapped) and requires it to be the priority signer in slot 101 or the manager or admin (Management.sol line 71). The priority signer is set by SET_PRIORITY_SIGNER (Dispatcher.sol line 245), which calls _setPrioritySigner, guarded by _checkAtLeastManager (Management.sol lines 83-86); the manager (slot 250) or the admin resolves it (StandardRoles.sol lines 104-109). At the block the priority signer 0x1d37e8e6...3e39 and the manager 0x26f9d43a...8c8c have no code and nonce 0; the admin 0x2318607c...c911 is a Safe proxy. The pool and the LP token are not paused (bit 0 of slot 0 and of slot 50 is zero). An owner can always call requestRedemption(shares) (Vault.sol lines 225-229), which enters the slow bucket with no approval, so a lost priority signer stops only the priority queue.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a priority signer with code: _checkPrioritySignerAddress only compares the recovered address (Management.sol line 71).
- Ruled out: a signer that is already a contract or unset: slot 101 holds 0x1d37e8e6...3e39, which has no code at the block.
- Ruled out: a setter nobody can call: the manager 0x26f9d43a...8c8c is set (slot 250) and has no code; the admin Safe 0x2318607c...c911 can also act as manager.
- Ruled out: a break with nobody migrating: the recovery forwards all gas; the sender's gas-limit failure of a relayed claim is the separate card vault-d6810a81-sender-gas-limits and is not repeated here.
- Ruled out: the manager's and admin's own signed paths (gasless governance calls and RTL purchase approvals, PoolMgmtOps.sol lines 349-368) are other signed shortcuts, not judged on this card; the admin can replace the manager by SET_MANAGER.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

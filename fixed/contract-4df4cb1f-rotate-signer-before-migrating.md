---
id: contract-4df4cb1f-rotate-signer-before-migrating
format: 2
title: Deposit-link contract's co-signer key must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only if the stored signer's account takes real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  code: bytecode
  code_url: https://etherscan.io/address/0x4df4cb1f0f592f55211c1eecfea13cc996454258#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 28
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer key with the admin-only setter before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: claim-sel
  bytecode: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  has: 638c96846b146102ab57
  says: the dispatcher routes selector 0x8c96846b (the relayed claim) to 0x02ab, which jumps to 0x1747
  for:
  - what
- id: claim-internal
  bytecode: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  has: 6117db613aee565b6148c856
  says: the claim entry runs the reentrancy guard (0x3aee) and then the internal claim at 0x48c8
  for:
  - what
- id: ecrec
  bytecode: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  has: 60015afa156113e057
  says: the recovery is a staticcall to precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: tryrecover
  bytecode: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  has: 5b81519190604183036139f7576139f09250602082015190606060408401519301515f1a90614c4056
  says: a 65-byte signature is split into r, s, v and passed to the recovery routine at 0x4c40
  for:
  - what
- id: verify-cmp
  bytecode: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  has: 5b159182612f62575b505015612f3a57565b7f356a4418000000000000000000000000000000000000000000000000000000005f5260045ffd5b73ffffffffffffffffffffffffffffffffffffffff91925081169116145f80612f3156
  says: the check at 0x2f09 reverts WrongSignature() unless recovery succeeds and the recovered address equals the
    expected one
  for:
  - evidence-1
  - justification
  - what
- id: signer-load
  bytecode: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  has: 5b91614999600a5473ffffffffffffffffffffffffffffffffffffffff169056
  says: inside the claim, the address in slot 10 is loaded as the expected signer and handed to 0x4999
  for:
  - evidence-1
  - justification
  - what
- id: signer-verify
  bytecode: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  has: 5b92612f0956
  says: 0x4999 jumps to the signature check at 0x2f09
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  slot: '0xa'
  is: '0x0000000000000000000000007bba7e3a319894bbd5a9f7df0845ed4b734570e7'
  says: the stored signer is 0x7bba7e3a319894bbd5a9f7df0845ed4b734570e7
  for:
  - evidence-3
- id: signer-code
  code: '0x7bba7e3a319894bbd5a9f7df0845ed4b734570e7'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x7bba7e3a319894bbd5a9f7df0845ed4b734570e7'
  is: 31
  says: the signer has sent 31 transactions
  for:
  - notes
- id: signer-nonce-90d
  nonce: '0x7bba7e3a319894bbd5a9f7df0845ed4b734570e7'
  is: 31
  at: 25790999
  says: the signer had the same nonce 90 days before the block, so it sent nothing since
  for:
  - notes
- id: claim-ok
  call: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  data: '0x8c96846b000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000094d419867ddcbcc4bcc921988528b0330f708cee0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000415e7c4506e1506970d6aff03cc35c0634ea92833e7f9f42f7fdbe3a07a788eeb554f137c43a8f830cc3de946236357cd6f092c2f8f28a890cc468f4165ef1169e1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412f0ee9e1221f159f175a68d34bde8c90a03a885c88e4b2cb1246e23f8095234d63c1c6ab521ed0e4a807ad5698081ee1a9ca6d1d32ce2bf1a2212c51708b62281b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7bba7e3a319894bbd5a9f7df0845ed4b734570e7'
  at: 21543975
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a real claim (deposit 10) passes with both signatures, one block before it was mined
  for:
  - evidence-3
  - what
- id: claim-anyone
  call: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  data: '0x8c96846b000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000094d419867ddcbcc4bcc921988528b0330f708cee0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000415e7c4506e1506970d6aff03cc35c0634ea92833e7f9f42f7fdbe3a07a788eeb554f137c43a8f830cc3de946236357cd6f092c2f8f28a890cc468f4165ef1169e1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412f0ee9e1221f159f175a68d34bde8c90a03a885c88e4b2cb1246e23f8095234d63c1c6ab521ed0e4a807ad5698081ee1a9ca6d1d32ce2bf1a2212c51708b62281b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  at: 21543975
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the same claim passes from any sender: the caller is not the check'
  for:
  - notes
- id: sig1-bad
  call: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  data: '0x8c96846b000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000094d419867ddcbcc4bcc921988528b0330f708cee0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000415e7c4506e1506971d6aff03cc35c0634ea92833e7f9f42f7fdbe3a07a788eeb554f137c43a8f830cc3de946236357cd6f092c2f8f28a890cc468f4165ef1169e1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412f0ee9e1221f159f175a68d34bde8c90a03a885c88e4b2cb1246e23f8095234d63c1c6ab521ed0e4a807ad5698081ee1a9ca6d1d32ce2bf1a2212c51708b62281b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7bba7e3a319894bbd5a9f7df0845ed4b734570e7'
  at: 21543975
  reverts_with: '0x356a4418'
  says: altering the first signature makes the claim revert WrongSignature()
  for:
  - evidence-1
  - what
- id: sig2-bad
  call: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  data: '0x8c96846b000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000094d419867ddcbcc4bcc921988528b0330f708cee0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000415e7c4506e1506970d6aff03cc35c0634ea92833e7f9f42f7fdbe3a07a788eeb554f137c43a8f830cc3de946236357cd6f092c2f8f28a890cc468f4165ef1169e1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412f0ee9e1221f159e175a68d34bde8c90a03a885c88e4b2cb1246e23f8095234d63c1c6ab521ed0e4a807ad5698081ee1a9ca6d1d32ce2bf1a2212c51708b62281b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7bba7e3a319894bbd5a9f7df0845ed4b734570e7'
  at: 21543975
  reverts_with: '0x356a4418'
  says: altering the second signature makes the claim revert WrongSignature()
  for:
  - evidence-1
  - what
- id: claim-tx
  tx: '0x14811abd30f0c9dd752ee89c6c44642f44a7dc1db1464e233480cec9f644b532'
  to: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  ok: true
  says: a real relayed claim, sent by the signer account, succeeded
  for:
  - evidence-3
- id: no1271
  selector: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: setsigner-sel
  bytecode: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  has: 630d852bb51461031e57
  says: selector 0x0d852bb5 is dispatched to 0x031e, which jumps to 0x061b
  for:
  - action
- id: setsigner
  bytecode: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  has: 610673613790565b16807fffffffffffffffffffffffff0000000000000000000000000000000000000000600a541617600a557fbb10aee7ef5a307b8097c6a7f2892b909ff1736fd24a6a5260640c185f7153b65f80a200
  says: 0x0d852bb5 runs the role check at 0x3790, writes the new address into slot 10 and emits SetSigner(address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-check
  bytecode: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  has: 5b335f9081527fa6eef7e35abe7026729641147f7915573c7e97b47efa546f5f6e3230263bcb49602052604090205460ff16156137c85756
  says: the check at 0x3790 reverts unless the caller holds role 0 (DEFAULT_ADMIN_ROLE; roles mapping at slot 1)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-role
  call: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd95615f78e87f7a838802d33c51529e49effaf79'
  is: true
  says: 0xd95615f78e87f7a838802d33c51529e49effaf79 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-grant
  logs: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 21014951
  to: 21014951
  count: 2
  has: d95615f78e87f7a838802d33c51529e49effaf79
  says: at deployment the admin role was granted to 0xd956...af79
  for:
  - notes
- id: admin-code
  code: '0xd95615f78e87f7a838802d33c51529e49effaf79'
  is: empty
  says: the admin account has no code
  for:
  - action
  - evidence-2
- id: admin-nonce
  nonce: '0xd95615f78e87f7a838802d33c51529e49effaf79'
  is: 7
  says: the admin account has sent transactions, so its key is live
  for:
  - action
  - evidence-2
- id: signer-log
  logs: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  topic: '0xbb10aee7ef5a307b8097c6a7f2892b909ff1736fd24a6a5260640c185f7153b6'
  from: 21014951
  to: 21014951
  count: 1
  has: 7bba7e3a319894bbd5a9f7df0845ed4b734570e7
  says: the signer was set to 0x7bba...70e7 at deployment
  for:
  - notes
- id: reclaim
  call: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  data: '0x983d95ce0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000f9'
  from: '0xc6cbc18af9b6cdc0d087d5464399b78bc118adeb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the depositor of unclaimed deposit 249 can take it back by a direct call, with no signature
  for:
  - what
- id: reclaim-other
  call: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  data: '0x983d95ce0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000f9'
  from: '0xd95615f78e87f7a838802d33c51529e49effaf79'
  reverts_with: '0x551bd3c0'
  says: another caller cannot take back that deposit
  for:
  - what
- id: deposits-now
  call: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  fn: totalDeposits()(uint256)
  is: 250
  says: 250 deposits have been made
  for:
  - what
- id: deposits-90d
  call: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  fn: totalDeposits()(uint256)
  is: 250
  at: 25790999
  says: the count was already 250 ninety days before the block
  for:
  - what
- id: not-paused
  call: '0x4df4cb1f0f592f55211c1eecfea13cc996454258'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4df4cb1f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified deposit contract: every claim needs two ECDSA signatures (OpenZeppelin-style tryRecover,
    all gas, no ERC-1271): the deposit''s own key and the signer in slot 10 (no code); only the admin (no code,
    live) can replace that signer. Depositors can reclaim directly without a signature, so impact is liveness. LOW
    -> INFORMATIONAL PQ-17, a candidate on bytecode evidence; idle but not paused. The refuter agrees; no correction
    to the author''s draft.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: both signature checks, the signer in slot 10, the admin-only setter and the admin a live plain account. PQ-17 INFORMATIONAL fits; candidate on bytecode evidence."
  claims: "6ec25b08001419a18c522cab1c679a17dd591c8bd0c75752b059c5cc1ab01fe2"
related: []
---

## What happens

A deposit is claimed with two ECDSA signatures: the deposit's own key and a stored signer key. If the signer's account takes real code, claims fail until the admin sets a new one; an EIP-7702 delegation still works. Depositors can still reclaim directly. No deposit was made in 90 days.

## Evidence

- [The claim](https://etherscan.io/address/0x4df4cb1f0f592f55211c1eecfea13cc996454258#code) recovers both signatures with ecrecover and requires one to match the stored signer; it never asks ERC-1271.
- [The signer setter](https://etherscan.io/address/0x4df4cb1f0f592f55211c1eecfea13cc996454258#code) is admin-only; the admin, [0xd956...af79](https://etherscan.io/address/0xd95615f78e87f7a838802d33c51529e49effaf79), is an account without code.
- [A claim](https://etherscan.io/tx/0x14811abd30f0c9dd752ee89c6c44642f44a7dc1db1464e233480cec9f644b532) sent by the signer account 0x7bba...70e7 passed both signature checks.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x8c96846b(uint256 index, address recipient, bytes sig1, bytes sig2) runs a reentrancy guard and the internal claim at 0x48c8; selector 0xfe38f815 reaches the same claim only when slot 9 is set (it is zero, so it reverts 0x14203b4b). The claim requires index < totalDeposits (slot 13), reads the deposit from slot 14, and calls the check at 0x2f09 twice: once against the deposit's own key and once against the address in slot 10 (0x49b8). 0x2f09 splits a 65-byte signature, recovers it through an OpenZeppelin-style ECDSA.tryRecover (s-value bound, error codes; precompile 1 by STATICCALL with all gas) and reverts WrongSignature() (0x356a4418) unless the recovered address equals the expected one. Altering either signature of the real claim tx makes an eth_call at block 21543975 revert WrongSignature(); the original passes from any sender. Selector 0x0d852bb5 is guarded by DEFAULT_ADMIN_ROLE (OpenZeppelin AccessControl, roles at slot 1, keccak(0,1) = 0xa6eef7...) and writes slot 10, emitting SetSigner(address). Deployment (block 21014951) granted the admin role to 0xd956...af79 and set the signer 0x7bba...70e7; both are still current at the pinned block. Selector 0x983d95ce (withdraw(uint256[])) lets a deposit's sender reclaim it by a direct call. Under EIP-8151 a signer account with real code recovers to nothing and every claim reverts until the admin sets another signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code; the library is an OpenZeppelin-style ECDSA.tryRecover, not SignatureChecker, so no code-first check exists.
- Ruled out: a fixed gas amount: the staticcall to precompile 1 forwards GAS (the only fixed-gas staticcall, 30,000 at 0x52c2, is an ERC-165 query).
- Ruled out: a closed path: the contract is not paused, the signer is set and has no code, and the admin key is live; the path is idle (no deposit and no signer transaction in the 90 days to the block) and a new deposit restarts it.
- Ruled out: locked funds: a depositor can reclaim an unclaimed deposit by a direct call without a signature (deposit 249 by its sender succeeds at the block).
- Ruled out: the deposit's own key: it is a per-deposit key carried in the claim link, not an account that would move to code; the stored signer is the key this notice concerns.
- Ruled out: the earlier note's grantRole, revokeRole and setDataFeed as the key setter: the signer is replaced only by selector 0x0d852bb5; setDataFeed sets the price feed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

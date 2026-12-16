---
id: nftindex-c9ecf87e-signed-shortcut-lost
format: 2
title: Fungify NFT Index permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  name: NftIndex
  project: fungify
  code: verified
  code_url: https://etherscan.io/address/0xc9ecf87eacf1360ed1acc611700664d2d998efb8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb264487a1dd28b9ee3e6027d505951f180f57078'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code and to call approve directly; an EIP-7702
  delegation keeps permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  file: ERC20Permit.sol
  lines:
  - 61
  - 66
  has: ECDSA.recover(hash, v, r, s); if (signer != owner)
  says: permit recovers each signature with ECDSA and reverts unless the signer is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  file: ERC20.sol
  lines:
  - 132
  - 135
  has: function approve(address spender, uint256 value) public virtual returns (bool)
  says: approve sets the same allowance from the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-permit
  selector: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit entry point
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  has: 1626ba7e
  absent: true
  says: the deployed code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
- id: supply-zero
  call: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply is zero at the block
  for:
  - evidence-2
  - what
- id: oracle-unset
  call: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  fn: oracle()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the price oracle address is unset
  for:
  - what
- id: role-unheld
  call: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xddd94edc7da5bca8f576c77964a4737ba5172c728e2d539e672f0229d1e9ec2d'
  - '0xb264487a1dd28b9ee3e6027d505951f180f57078'
  is: false
  says: the owner holds no operator role
  for:
  - what
- id: init-ok
  call: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  fn: initialize(address,int256[],uint256[])()
  args:
  - '0x0000000000000000000000000000000000000000'
  - []
  - []
  from: '0xb264487a1dd28b9ee3e6027d505951f180f57078'
  is: null
  says: a read-only run of initialization by the owner succeeds, so nothing blocks the token from being switched
    on
  for:
  - evidence-2
  - what
- id: init-flag
  storage: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  slot: '0x000000000000000000000000000000000000000000000000000000000000003e'
  is: 0
  says: the initialized flag reads zero at the block
  for:
  - evidence-2
  - what
- id: init-slot-proof
  call: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  fn: initialize(address,int256[],uint256[])()
  args:
  - '0x0000000000000000000000000000000000000000'
  - []
  - []
  from: '0xb264487a1dd28b9ee3e6027d505951f180f57078'
  override:
    '0xc9ecf87eacf1360ed1acc611700664d2d998efb8':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000003e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: with that slot set to one the same run reverts at its first check, so the slot is the initialized flag
  for:
  - notes
- id: init-only-owner
  call: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  fn: initialize(address,int256[],uint256[])()
  args:
  - '0x0000000000000000000000000000000000000000'
  - []
  - []
  reverts: true
  says: the same run without the owner as sender reverts, so only the owner can initialize
  for:
  - notes
- id: init-src
  source: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  file: NftIndex.sol
  lines:
  - 65
  - 71
  has: public onlyOwner
  says: initialization is owner-only and grants the operator role to its caller
  for:
  - what
- id: owner-live
  nonce: '0xb264487a1dd28b9ee3e6027d505951f180f57078'
  min: 1
  says: the owner is an account that has sent transactions
  for:
  - what
- id: name-fungify
  call: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  fn: name()(string)
  is: Fungify NFT Index
  says: the token's own name names the Fungify project
  for:
  - project
- id: src-fungify
  source: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  file: NftIndex.sol
  lines:
  - 20
  - 21
  has: Fungify Index Token
  says: the verified source's title names the Fungify project
  for:
  - project
- id: vefung-unset
  call: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  fn: veFUNG()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the staking-contract address the deployment was created with is unset
  for:
  - notes
- id: deposit-shut
  call: '0xc9ecf87eacf1360ed1acc611700664d2d998efb8'
  data: '0xefe1d6d300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a deposit of an unlisted NFT reverts; nothing can be deposited while no asset is listed
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c9ecf87e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-19 INFORMATIONAL migration notice, impact liveness. NftIndex''s only signature path is
    plain ERC-2612 permit (neither ERC-1271 selector in its 22,167 verified bytes, plain ECDSA.recover against signer
    != owner): a holder whose account takes real code at the fork loses the signed approval while direct approve
    keeps working. The token was never activated (supply 0, oracle unset, no operator role, initialized flag 0)
    but the live owner''s read-only initialize sim succeeds at the block, so it can still be switched on; the study''s
    copies-at-block table shows no proxy, clone or 7702 account running this code and this address is the sole copy,
    holding 0. Refuter re-ran the reads and the severity against the migration-notice rubric (17 checks, agree;
    no objections).'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card is clear, complete and factually correct."
  claims: "7e9804b2cdd6d47e35c5295ca22da561dd2c2a7daff41742405c3b129eb39f0f"
related: []
---

## What happens

Approvals come by signature (a permit) or by the direct approve call. At the block the token had not been switched on: zero supply, no price oracle, no operator role. The owner may still switch it on; a holder whose account takes real code then loses the signed approval and keeps the direct call.

## Evidence

- [permit](https://etherscan.io/address/0xc9ecf87eacf1360ed1acc611700664d2d998efb8#code) recovers each signature with ECDSA and reverts unless the signer is the holder named in the call; approve takes none.
- The [token](https://etherscan.io/address/0xc9ecf87eacf1360ed1acc611700664d2d998efb8#code) had not been switched on at the block: its supply is zero and the owner's initialization run succeeds.
- The [code](https://etherscan.io/address/0xc9ecf87eacf1360ed1acc611700664d2d998efb8#code) holds no ERC-1271 entry: no fallback stands beside the recovery for a signer whose account has code.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67) hashes Permit(owner, spender, value, nonce, deadline) under the token's EIP-712 domain, recovers with ECDSA and reverts unless the signer equals the owner argument, then sets that allowance; approve (ERC20.sol, lines 132-136) sets the same allowance from the caller with no signature. No ERC-1271 selector is in the deployed code. The token was never activated at this address: the initialized flag (storage slot 62) is zero, and a read-only run of initialize sent from the owner succeeds at the block, which it could not if the flag were set. initialize (NftIndex.sol, lines 65-87) is owner-only and the only writer of the flag, the oracle and the whitelist flag, and the only granter of the role; at the block the oracle is unset, the whitelist flag false, the owner holds no role. The owner is an EOA that has sent transactions. deposit (lines 383-472) mints only against listed assets and reverts for any NFT while none is listed; the supply is zero, so no holder exists. Under the change a holder whose account takes real code fails permit's equality and keeps approve; an EIP-7702 delegation still recovers. The 90-day window before the block holds no transaction of this address; the registry and the study's tables record no proxy or dependent of this code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path beside the recovery: permit calls ECDSA.recover only (ERC20Permit.sol, lines 61-66), and the deployed code holds neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: A fixed gas amount on the recovery: the recovery is a plain ecrecover with no gas argument (ECDSA.sol, line 142), so no call here fails on the precompile's gas.
- Ruled out: A second signature path: no other function in the verified files recovers a signature; the deposit and redeem entry points read a whitelist flag and roles, not signatures.
- Ruled out: A proxy or dependent of this code: the address is not a proxy, the registry and the study's tables record none, and this address runs the only copy of the code (one copy); the deployment was left unconfigured (its staking-contract immutable is zero), and this card describes this address.
- Ruled out: A real transaction failing on its sender's gas limit: the row's window holds no transaction of this address and no replay is listed.
- Ruled out: That the token is closed for good: initialization is still callable by the owner (a read-only run succeeds) and by nobody else, so the notice stands for holders if the token is ever activated.

### Questions

- The study ran no dependent scan for this row: does any proxy or clone point at this code (a proxy would keep its own state, as the staked token's proxy keeps its own)? The card describes this address, where the token was never activated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

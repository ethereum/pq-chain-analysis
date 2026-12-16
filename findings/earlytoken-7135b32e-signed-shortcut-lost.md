---
id: earlytoken-7135b32e-signed-shortcut-lost
format: 2
title: EarlyToken accounts that take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  name: EarlyToken
  code: verified
  code_url: https://etherscan.io/address/0x7135b32e9903bdb4e19a8b1d22fc2038964b8451#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdcbc1343eb5ccc859c6ab0406a10b8847431cf7d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 66
  has: _approve(owner, spender, value);
  says: the recovered signer must be the holder before the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: bysig-recover
  source: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 153
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 160
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 134
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
- id: delegate-body
  source: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 134
  - 136
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
- id: mint
  source: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  file: contracts/tokens/EarlyToken.sol
  line: 24
  has: function mint(address _account, uint256 _amount) public onlyOwner {
  says: the owner can mint
  for:
  - what
- id: no-1271
  bytecode: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001c44ff6b069a30e6eda801227de64d03440173d8942ecd268c7e54037a3793bc4d36792883827824acd79d65842df446ab923360aa52ea1373048fa756d34d558c'
  is: 0x
  says: a permit signed by the holder for nonce 0 with a future deadline is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-wrong-owner
  call: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  data: '0xd505accf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001c44ff6b069a30e6eda801227de64d03440173d8942ecd268c7e54037a3793bc4d36792883827824acd79d65842df446ab923360aa52ea1373048fa756d34d558c'
  reverts_with: '0x4b800e46000000000000000000000000de75c3d74289017de458c1f482a93b4e0f48fc650000000000000000000000002222222222222222222222222222222222222222'
  says: the same signature presented for another holder is refused with ERC2612InvalidSigner
  for:
  - evidence-2
- id: bysig-ok
  call: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  data: '0xc3cda5200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001b024f87f543432f6a3dbb6248d22848fa0cb734d0eb62a821885b502b808208c257e5eac461b191d349a639274c8e4959e0fbbba6b770f74ea99de65ba7b612ce'
  is: 0x
  says: a delegation signed for nonce 0 with a future expiry is accepted at the block
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  from: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  is: 'true'
  says: an account that has code can approve by a direct call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  call: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  from: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  data: '0x5c19a95c0000000000000000000000001111111111111111111111111111111111111111'
  is: 0x
  says: an account that has code can delegate by a direct call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: self-code
  code: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  is: contract
  bytes: 8955
  says: the sender of those direct calls is a contract with code
  for:
  - evidence-3
- id: name
  call: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  fn: name()(string)
  is: EARLY Token
  says: the token's name() is EARLY Token
  for:
  - what
- id: supply
  call: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: owner
  call: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  fn: owner()(address)
  is: '0xdcbc1343eb5ccc859c6ab0406a10b8847431cf7d'
  says: the owner who can mint
  for:
  - what
- id: owner-code
  code: '0xdcbc1343eb5ccc859c6ab0406a10b8847431cf7d'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0xdcbc1343eb5ccc859c6ab0406a10b8847431cf7d'
  is: 6
  says: the owner has sent transactions
  for:
  - what
- id: not-proxy
  storage: '0x7135b32e9903bdb4e19a8b1d22fc2038964b8451'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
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
- who: r-7135b32e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: EarlyToken permit and delegateBySig ECDSA-only, approve and delegate open; supply
    0, live owner can mint. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: earlytoken-7135b32e-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "6bbc66597a131abf199bcb59fc7df0b3bdaec262504000c74c0f2e8011f3a28f"
related: []
---

## What happens

EarlyToken lets a holder approve a spender or delegate votes with an ECDSA signature, or by sending the transaction itself. An account with real code loses the signed way; an EIP-7702 delegation keeps working. No tokens exist at the block; its owner, an account without code, can mint.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x7135b32e9903bdb4e19a8b1d22fc2038964b8451#code) recover the signer with ECDSA and act for it; the code never asks the signer's account.
- A permit and a delegation signed for nonce 0 are accepted at the block; a permit for another holder is refused: [the contract](https://etherscan.io/address/0x7135b32e9903bdb4e19a8b1d22fc2038964b8451).
- Direct approve and delegate calls succeed from an account that has code: [the contract](https://etherscan.io/address/0x7135b32e9903bdb4e19a8b1d22fc2038964b8451).

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67) refuses a passed deadline, builds the EIP-712 digest with the holder's next nonce, recovers the signer with ECDSA.recover (line 61, the ecrecover builtin with all gas, ECDSA.sol line 142) and requires it to equal the holder (line 62) before setting the allowance. delegateBySig (Votes.sol, lines 142-161) refuses a passed expiry, recovers the signer (line 153), checks its nonce and delegates the signer's votes (line 160). approve (ERC20.sol, line 132) and delegate (Votes.sol, line 134) do the same for the caller with no signature. Neither isValidSignature selector is in the runtime code, so an account with real code, whose recovery returns nothing under EIP-8151, cannot use the signed forms. EarlyToken (EarlyToken.sol) adds only an owner mint and overrides of nonces and _update that call the base. At the block totalSupply is 0 and the owner is an account without code that has sent 6 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for signers with code: neither the 1626ba7e nor the 20c13b0b selector is in the runtime code.
- Ruled out: a guard that closes the signed path at the block: the only guards are the deadline or expiry and the nonce; a permit and a delegation signed for nonce 0 with a future deadline are accepted at the block, and an expired permit reverts with ERC2612ExpiredSignature.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover calls the ecrecover builtin, which forwards all gas, so the higher recovery cost does not break it by itself.
- Ruled out: another party already holding a signature that is checked later: each signature is checked in the same call that uses it, so this is a notice, not a rated re-check.
- Ruled out: a path closed for good: the supply is 0 at the block, but the owner, an account without code with nonce 6, can mint, so the token can come into use.
- Ruled out: an upgrade or proxy: the EIP-1967 implementation slot is empty and this address runs its own code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

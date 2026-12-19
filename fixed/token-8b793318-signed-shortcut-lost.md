---
id: token-8b793318-signed-shortcut-lost
format: 2
title: namko token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only after moving its account to real code, and it can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  name: __Token__
  code: verified
  code_url: https://etherscan.io/address/0x8b7933181d57f4323d24ab43a402e94abe677606#code
  copies: 4
  family: 0a81b69cbdada80545cabffd5e60b168
  upgradeable: 'no'
  admin: '0x3a0ef5bc012a6c7e30698367aa2f57a49ef44d12'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders with a direct approve call instead of
  permit.
evidence_level: source
checks:
- id: recover
  source: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  file: __Token__.sol
  lines:
  - 1368
  - 1371
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts with ERC2612InvalidSigner unless it equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  file: __Token__.sol
  line: 841
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover builtin
  for:
  - what
- id: approve
  source: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  file: __Token__.sol
  lines:
  - 1161
  - 1165
  has: _approve(owner, spender, amount);
  says: approve sets the allowance of msg.sender for a spender without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-int
  source: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  file: __Token__.sol
  lines:
  - 1295
  - 1301
  has: _allowances[owner][spender] = amount;
  says: _approve writes the allowance with no list or context check
  for:
  - notes
- id: no1271
  selector: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-upgrade
  selector: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-proxy
  storage: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: live
  call: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3a0ef5bc012a6c7e30698367aa2f57a49ef44d12'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46000000000000000000000000525e2a33938b5cd3fb2e8e08b69186d89cc71fbb0000000000000000000000003a0ef5bc012a6c7e30698367aa2f57a49ef44d12'
  says: a permit with a wrong signature reverts at the signer comparison (ERC2612InvalidSigner), so the path is
    live
  for:
  - what
- id: nonce0
  call: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  fn: nonces(address)(uint256)
  args:
  - '0x3a0ef5bc012a6c7e30698367aa2f57a49ef44d12'
  is: 0
  says: 'the contract owner has never used permit: its permit nonce is 0'
  for:
  - notes
- id: supply
  call: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  fn: totalSupply()(uint256)
  is: 1000000000000000
  says: the total supply is 1000000000000000 raw units
  for:
  - whose
- id: ownerbal
  call: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a0ef5bc012a6c7e30698367aa2f57a49ef44d12'
  is: 999896277037145
  says: the contract owner holds 999896277037145 raw units; other addresses hold the rest
  for:
  - whose
- id: owner
  call: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  fn: owner()(address)
  is: '0x3a0ef5bc012a6c7e30698367aa2f57a49ef44d12'
  says: owner() is 0x3a0e...4d12
  for:
  - notes
- id: owner-code
  code: '0x3a0ef5bc012a6c7e30698367aa2f57a49ef44d12'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: dec
  call: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  fn: decimals()(uint8)
  is: 6
  says: the token has 6 decimals
  for:
  - notes
- id: name
  call: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  fn: name()(string)
  is: namko
  says: the token's name is namko
  for:
  - what
- id: symbol
  call: '0x8b7933181d57f4323d24ab43a402e94abe677606'
  fn: symbol()(string)
  is: nam
  says: the token's symbol is nam
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8b793318, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: namko (nam) token: permit recovers only the owner named in the call with ECDSA; approve stays
    open with no signature; no ERC-1271. Live: a fresh key''s permit succeeds at the block. The owner (no code)
    holds 999,896,277,037,145 of 1e15 raw units and others hold the rest, so whose is mixed. LOW -> INFORMATIONAL
    PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve match PQ-19; pinned-block checks establish the signed path is live, source shows no ERC-1271 alternative, and no duplicate is filed."
  claims: "8cf17dd90ce76f6ac32899c13c7488e5a57d5919e8fc56d484263f08ccfe396b"
related: []
---

## What happens

The namko (nam) token lets a holder set an allowance by a direct approve call or by an ECDSA-signed permit, which is open today. A holder whose account takes real code can no longer use permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x8b7933181d57f4323d24ab43a402e94abe677606#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x8b7933181d57f4323d24ab43a402e94abe677606#code) sets the caller's allowance for a spender with no signature.

## Reviewer notes

### Mechanism

permit (lines 1351-1374) rejects a passed deadline, builds the EIP-712 Permit hash with the owner's nonce, recovers the signer with ECDSA.recover, whose tryRecover calls the ecrecover builtin (line 841), and reverts with ERC2612InvalidSigner unless the signer is the owner argument; then _approve sets the allowance. _approve (lines 1295-1301) writes the allowance with no list or context check. The runtime code holds no isValidSignature selector. approve (lines 1161-1165) sets the same allowance for msg.sender. At block 26,438,999 a permit call with a wrong signature reaches the comparison and reverts with ERC2612InvalidSigner, so the path is live; nonces(owner) of the contract owner is 0. The code has no upgradeTo function and the EIP-1967 slot is empty. totalSupply is 1000000000000000 raw units (6 decimals); the owner 0x3a0e...4d12, an account with no code, holds 999896277037145 of them and other addresses hold the rest.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the runtime code has no isValidSignature(bytes32,bytes) selector and permit compares the recovered address only (lines 1368-1371).
- Ruled out: a closed signed path: permit has no pause, phase or list guard, and a call at the block reaches the signer comparison.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover builtin (line 841), not a call with a constant gas amount.
- Ruled out: copies: the row counts 4 addresses with this code; the dossier lists none, and this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

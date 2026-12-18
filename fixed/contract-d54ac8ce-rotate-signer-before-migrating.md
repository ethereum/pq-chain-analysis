---
id: contract-d54ac8ce-rotate-signer-before-migrating
format: 2
title: USDT claim payouts stop if the signer key moves to real code unrotated
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the admin can install a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc'
  code: bytecode
  code_url: https://etherscan.io/address/0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc#code
  proxy_of: '0xaa33699962095f16a4e4a4a44e60c325e6a526dc'
  copies: 2
  family: f48c03ef29d75d7db9816a49de4bf959
  upgradeable: 'yes'
value:
  usd: 6295
  whose: operator
  basis: held
activity:
  txs_90d: 340
impact: liveness
action: Install a new signer with setSigner before moving the current signer key's account to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc'
  fn: signer()(address)
  is: '0x8d283d4114f2e55f4b7f0bf8f084e93890d57eeb'
  says: the stored signer key at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x8d283d4114f2e55f4b7f0bf8f084e93890d57eeb'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - evidence-3
  - justification
- id: admin
  call: '0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8d283d4114f2e55f4b7f0bf8f084e93890d57eeb'
  is: true
  says: the signer key holds the default admin role
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: token
  call: '0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the token paid out is USDT
  for:
  - what
- id: balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc'
  is: 6301260000
  says: the contract holds 6,301.26 USDT
  for:
  - whose
- id: claim
  bytecode: '0xaa33699962095f16a4e4a4a44e60c325e6a526dc'
  has: 5b610b5e3385858585610fdd565b610b9e57
  says: claim passes the caller and its arguments to the signature check and reverts unless it returns true
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xaa33699962095f16a4e4a4a44e60c325e6a526dc'
  has: 600161104e8b8b8b6110de565b6040805160008152602081018083529290925260ff851690820152606081018690526080810185905260a0016020604051602081039080840390855afa
  says: the signature check calls the ecrecover precompile (address 1) with the digest, v, r, s and all remaining
    gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xaa33699962095f16a4e4a4a44e60c325e6a526dc'
  has: 6001549092506001600160a01b03808416911614
  says: the recovered address is compared with the signer in storage slot 1
  for:
  - evidence-1
  - what
- id: setsigner
  bytecode: '0xaa33699962095f16a4e4a4a44e60c325e6a526dc'
  has: 5b600180546001600160a01b038481166001600160a01b031983168117909355
  says: setSigner writes the new signer into storage slot 1, after its role check (role 0x00, the default admin)
  for:
  - action
  - evidence-3
  - justification
  - what
- id: withdraw
  bytecode: '0xaa33699962095f16a4e4a4a44e60c325e6a526dc'
  has: 5b600061094181610c7456
  says: emergencyWithdraw starts with a check of the default admin role (0x00) and then sends the whole token balance
  for:
  - whose
- id: tx
  tx: '0xe57b4075066494759144bd6db7e55a1aaf13744e31a009f535a7d252e559cb34'
  to: '0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc'
  ok: true
  says: a real claim call to this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d54ac8ce, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. The USDT claim contract
    pays a claim only when the ECDSA signature recovers to the one signer in slot 1, with no ERC-1271 path; that
    signer (no code) also holds the admin role over setSigner, emergencyWithdraw and upgrades, so it can rotate
    and can already cancel pending claims (not PQ-15). The sender sets the gas limit (the real claim used 90,691
    of 111,093), so nothing fails with nobody migrating. Other admin holders stay open. The refuter agreed, with
    no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim compares the ecrecover result with signer() in slot 1 (bytecode checks); setSigner (0x6c19e783) does onlyRole(0x00) then writes slot 1; signer holds that role and has no code"
  claims: "f37e3920c68c6be788da2bb545867b8a32605ed80863fe349ef75f4c1eb852be"
related: []
---

## What happens

This contract pays USDT to a caller who presents a claim signed by one stored signer key. If that key's account takes real code, every claim fails until the admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [The contract](https://etherscan.io/address/0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc#code) recovers each claim signature with ECDSA and compares it with the stored signer.
- [A real claim](https://etherscan.io/tx/0xe57b4075066494759144bd6db7e55a1aaf13744e31a009f535a7d252e559cb34) to this contract succeeded.
- [The signer key](https://etherscan.io/address/0x8d283d4114f2e55f4b7f0bf8f084e93890d57eeb) has no code and holds the admin role, which can replace the signer with setSigner.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0xaa33…26dc. claim(uint256,bytes32,bytes) (selector 0x8127bcf2) requires the contract not paused, amount above zero and the order id not yet claimed, then calls an internal check with the caller, amount, order id and signature. That check requires a 65-byte signature, builds an EIP-712 digest, calls the ecrecover precompile with all remaining gas, and returns true only when the result equals the address in storage slot 1 (signer()) and is nonzero; otherwise claim reverts with 'Invalid signature'. On success it marks the order claimed and transfers the amount of USDT (slot 0, token()) to the caller. setSigner(address) (0x6c19e783) checks the default admin role (role 0x00) against msg.sender, refuses the zero address and writes slot 1. emergencyWithdraw(address) checks the same role and sends the whole USDT balance to the given address. At the block the signer is 0x8d28…7eeb, an account with no code that holds the default admin role; the contract is not paused and holds 6,301.26 USDT.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b), and the check only compares the recovered address with slot 1.
- Ruled out: a rated finding for vouchers relied on later: the signer key itself holds the admin role, so without migrating it can already void outstanding claims with setSigner or withdraw the whole balance with emergencyWithdraw; migrating adds nothing.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL); the dossier lists no replay, and the cited claim used 90,691 of its 111,093 gas limit.
- Ruled out: a paused or closed path: paused() is false at the block and claims were made through November 2026.
- Ruled out: the admin being unable to act: the admin role is checked against msg.sender, so the key's account can still call setSigner after it takes real code. Other holders of the admin role were not listed (that needs logs).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

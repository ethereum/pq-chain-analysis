---
id: contract-65005660-rotate-signer-before-migrating
format: 2
title: Admin must move the vault's withdraw role before the signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the withdraw signer moves to real code; the admin can give the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x650056604f2a252f4f2043f3c4ccccb71fbe1124'
  code: bytecode
  code_url: https://etherscan.io/address/0x650056604f2a252f4f2043f3c4ccccb71fbe1124#code
  proxy_of: '0xd1143e22508c2d6945aea6c0bb40a5008ecd2ed1'
  copies: 2
  family: e1b90f4ff11427452a2711cd0bcb92ed
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use the admin key to grant the withdraw role to a new key and revoke the old one before the signer's account
  takes real code.
evidence_level: bytecode
checks:
- id: impl-code
  code: '0xd1143e22508c2d6945aea6c0bb40a5008ecd2ed1'
  is: contract
  bytes: 5364
  says: the implementation behind the proxy has 5,364 bytes of code
  for:
  - notes
- id: ecr
  bytecode: '0xd1143e22508c2d6945aea6c0bb40a5008ecd2ed1'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: role
  bytecode: '0xd1143e22508c2d6945aea6c0bb40a5008ecd2ed1'
  has: 5b61080e7f5d8e12c39142ff96d79d04d15d1ba1269e4fe57bb9d26f43523628b34ba108ec8361060356
  says: the code checks a role membership for the WITHDRAW_ROLE constant
  for:
  - evidence-1
  - justification
  - what
- id: payout
  bytecode: '0xd1143e22508c2d6945aea6c0bb40a5008ecd2ed1'
  has: 5b60008a6001600160a01b03168a60405160006040518083038185875af1
  says: the code sends a value call with all remaining gas after the role check
  for:
  - what
- id: no1271
  selector: '0xd1143e22508c2d6945aea6c0bb40a5008ecd2ed1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0xd1143e22508c2d6945aea6c0bb40a5008ecd2ed1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - notes
- id: signer-role
  call: '0x650056604f2a252f4f2043f3c4ccccb71fbe1124'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5d8e12c39142ff96d79d04d15d1ba1269e4fe57bb9d26f43523628b34ba108ec'
  - '0x6332789e130a170069c10ad4183d9ff1dffa9f5b'
  is: true
  says: hasRole returns true for WITHDRAW_ROLE and 0x6332789e130a170069c10ad4183d9ff1dffa9f5b
  for:
  - what
- id: signer-code
  code: '0x6332789e130a170069c10ad4183d9ff1dffa9f5b'
  is: empty
  says: 0x6332789e130a170069c10ad4183d9ff1dffa9f5b has no code
  for:
  - notes
- id: admin-role
  call: '0x650056604f2a252f4f2043f3c4ccccb71fbe1124'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xce59505610ddeba4da9828f50cd39ce5e17ebb97'
  is: true
  says: hasRole returns true for DEFAULT_ADMIN_ROLE and 0xce59505610ddeba4da9828f50cd39ce5e17ebb97
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0xce59505610ddeba4da9828f50cd39ce5e17ebb97'
  is: empty
  says: 0xce59505610ddeba4da9828f50cd39ce5e17ebb97 has no code
  for:
  - notes
- id: role-admin
  call: '0x650056604f2a252f4f2043f3c4ccccb71fbe1124'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5d8e12c39142ff96d79d04d15d1ba1269e4fe57bb9d26f43523628b34ba108ec'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: getRoleAdmin returns DEFAULT_ADMIN_ROLE (zero) for WITHDRAW_ROLE
  for:
  - notes
- id: grant
  bytecode: '0xd1143e22508c2d6945aea6c0bb40a5008ecd2ed1'
  has: 5b61043282610407565b61043b81610915565b61044583836109cb56
  says: the code's grant routine reads the role's admin, checks the caller holds it, then writes the role
  for:
  - action
- id: revoke
  bytecode: '0xd1143e22508c2d6945aea6c0bb40a5008ecd2ed1'
  has: 5b61090282610407565b61090b81610915565b6104458383610a7056
  says: the code's revoke routine reads the role's admin, checks the caller holds it, then clears the role
  for:
  - action
- id: rotate-run
  call: '0x650056604f2a252f4f2043f3c4ccccb71fbe1124'
  data: '0xd547741f5d8e12c39142ff96d79d04d15d1ba1269e4fe57bb9d26f43523628b34ba108ec0000000000000000000000006332789e130a170069c10ad4183d9ff1dffa9f5b'
  from: '0xce59505610ddeba4da9828f50cd39ce5e17ebb97'
  is: ''
  says: revokeRole(WITHDRAW_ROLE, 0x6332789e130a170069c10ad4183d9ff1dffa9f5b) called from 0xce59505610ddeba4da9828f50cd39ce5e17ebb97
    does not revert
  for:
  - action
  - justification
  - what
- id: upgrade-auth
  bytecode: '0xd1143e22508c2d6945aea6c0bb40a5008ecd2ed1'
  has: 5b60006103b68161091556
  says: the code's upgrade authorisation checks the caller holds role zero
  for:
  - notes
- id: paused
  call: '0x650056604f2a252f4f2043f3c4ccccb71fbe1124'
  fn: paused()(bool)
  is: false
  says: paused returns false
  for:
  - notes
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x650056604f2a252f4f2043f3c4ccccb71fbe1124'
  is: 0
  says: the proxy's ETH balance is zero
  for:
  - what
- id: quiet
  logs: '0x650056604f2a252f4f2043f3c4ccccb71fbe1124'
  topic: '0x9b1bfa7fa9ee420a16e124f794c35ac9f90472acc99140eb2f6447c714cad8eb'
  from: 26437000
  to: 26438999
  count: 0
  says: the proxy emitted no payout event in blocks 26,437,000 to 26,438,999
  for:
  - evidence-2
  - what
- id: last-tx
  tx: '0x73035177f182567c3a904b066909944453cb81d0edf3b125879efd9dd1ae6398'
  to: '0x650056604f2a252f4f2043f3c4ccccb71fbe1124'
  ok: true
  says: this transaction to the proxy succeeded
  for:
  - evidence-2
- id: last-log
  logs: '0x650056604f2a252f4f2043f3c4ccccb71fbe1124'
  topic: '0x9b1bfa7fa9ee420a16e124f794c35ac9f90472acc99140eb2f6447c714cad8eb'
  from: 23987212
  to: 23987212
  count: 1
  says: the proxy emitted one payout event in block 23,987,212
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65005660, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: the signer cannot hand its role on (grantRole from it reverts); the title should say the
    admin must move the withdraw role to a new key before the signer''s account takes real code (the card was edited
    after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: vault pays ETH on one WITHDRAW_ROLE ECDSA signature;
    only the admin can move the role. Refuter''s one objection (title) was fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "888bc258d8cb0fd678fcfa1c744aacb58d8368c08c142a3f36f7bdeb60126d2f"
related: []
---

## What happens

This vault pays out ETH when one key holding its withdraw role signs with ECDSA. It is dormant: no ETH held, no payout in the last 2,000 blocks. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The admin can give the role to a new key.

## Evidence

- The [withdraw function](https://etherscan.io/address/0xd1143e22508c2d6945aea6c0bb40a5008ecd2ed1#code) recovers the signer with ECDSA and requires it to hold the withdraw role; there is no ERC-1271 path.
- A [payout in block 23,987,212](https://etherscan.io/tx/0x73035177f182567c3a904b066909944453cb81d0edf3b125879efd9dd1ae6398) went through this signed path; none followed in the last 2,000 blocks before the block.

## Reviewer notes

### Mechanism

Unverified UUPS implementation 0xd1143e22508c2d6945aea6c0bb40a5008ecd2ed1 behind a plain ERC-1967 proxy. Function 0xaa202ba4(address,address,uint256,uint256,bytes32,bytes) is whenNotPaused, marks an id used, recovers the signer of the eth-signed hash with ECDSA (precompile called with all gas), checks the hash against keccak of the parameters, chain id, msg.sender and this address, then requires hasRole(WITHDRAW_ROLE, signer) and sends ETH with all gas. WITHDRAW_ROLE's admin role is DEFAULT_ADMIN_ROLE; grantRole and revokeRole are checkRole(getRoleAdmin(role)) then the role write. DEFAULT_ADMIN_ROLE also gates claim(address), which sends the whole ETH balance, pause(bool) and the upgrade. At the block WITHDRAW_ROLE is held by 0x6332789e130a170069c10ad4183d9ff1dffa9f5b (no code, nonce 948) and 0xce59505610ddeba4da9828f50cd39ce5e17ebb97, which also holds DEFAULT_ADMIN_ROLE (no code); one key is enough on the signed path. The contract is not paused. Empty-calldata transfers in are accepted and logged as deposits.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation.
- Ruled out: A fixed gas amount: the precompile call passes GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: A signature rechecked later (rated): the observed payouts are signed and submitted by the withdraw key itself, the hash binds msg.sender, and the admin can revoke the role or sweep the balance without migrating.
- Ruled out: An unset key: the withdraw role is held by an account without code at the block, so no junk signature case arises.
- Ruled out: Dependents: the dossier lists none, and the contract has no isValidSignature function for another contract to rely on.
- Ruled out: A direct path for the withdraw key: 0x6332789e130a170069c10ad4183d9ff1dffa9f5b has no role-zero access, so it pays out only by signature; the admin 0xce59505610ddeba4da9828f50cd39ce5e17ebb97 can instead send the whole ETH balance with claim(address) without a signature (role-zero check at the claim entry).
- Ruled out: A second copy of this code exists (family of 2 addresses); this card covers only this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

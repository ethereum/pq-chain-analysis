---
id: celletf-cdbbfec8-signed-shortcut-lost
format: 2
title: CellETF holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Signed approval and delegation stop for holders whose accounts take real code; direct calls keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  name: CellETF
  project: celletf
  label: CellETF (CETF)
  code: bytecode
  code_url: https://etherscan.io/address/0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9#code
  copies: 2
  family: e2c571b5375839007eb74eabd8a342d9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to spend allowances or set delegation with direct approve and delegate calls before moving
  an account to real code.
evidence_level: executed
checks:
- id: is-contract
  code: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  is: contract
  bytes: 7181
  says: the address runs 7,181 bytes of its own code, not a delegation
  for:
  - notes
- id: no-proxy
  storage: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address is not a proxy'
  for:
  - notes
- id: no-admin
  storage: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: no-beacon
  storage: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the EIP-1967 beacon slot is empty
  for:
  - notes
- id: name-token
  call: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  fn: name()(string)
  is: CellETF
  says: the chain names the token CellETF, the project of celletf.io
  for:
  - evidence-2
  - name
  - project
- id: ds-const
  call: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xbc63fcdf5faa4d3d0e4adf4eefba7f1fa7924f7cf2fbac60dd9909a20712431f'
  says: DOMAIN_SEPARATOR returns the constant stored in the code, not a computed value
  for:
  - notes
- id: permit-ok
  call: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  data: '0xd505accf0000000000000000000000005779f1b951f13f7895045a15e248219b8c33f33d000000000000000000000000000000000000000000000000000000000000c0f1000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bb035e4504a50b083be1a8a73ff240e6bc88d7262bf97b0a1f74f73ea6749859629b755ebfc8090800ea4d347622f5b40fdf8a027a1c96009163df55d4d8fc55d'
  from: '0x5779f1b951f13f7895045a15e248219b8c33f33d'
  is: 0x
  says: 'a correctly signed permit succeeds: the signature verifies, the nonce is spent and the allowance is set'
  for:
  - justification
  - what
- id: permit-badsig
  call: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x5779f1b951f13f7895045a15e248219b8c33f33d'
  - '0x000000000000000000000000000000000000c0f1'
  - 1
  - 4102444800
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  from: '0x5779f1b951f13f7895045a15e248219b8c33f33d'
  reverts_with: 'CETF: invalid signature'
  says: a permit signature that recovers any other address than the owner is rejected
  for:
  - evidence-1
- id: dbsig-ok
  call: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000c0f1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b07434e3059928b4eb761c677a1100834087f9f48978f8194cf4b7ef391474d2d00c3ed8de813bd176290406d51e6dba738f0c479c0250d0b4bb72223a3626935'
  from: '0x5779f1b951f13f7895045a15e248219b8c33f33d'
  is: 0x
  says: 'a correctly signed delegateBySig succeeds: the delegation and its checkpoint are written'
  for:
  - justification
  - what
- id: dbsig-nonce
  call: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000c0f1'
  - 1
  - 4102444800
  - 28
  - '0xbf198f17500908da53157fa9da2b3eb0f2433abd0c125d3fc4dab33b0a4c6d7b'
  - '0x48bbf08921af8b7e2390623f691d301bbadd620babc22bae1ec43f23fe8660d3'
  from: '0x5779f1b951f13f7895045a15e248219b8c33f33d'
  reverts_with: 'delegateBySig: invalid nonce'
  says: the signed nonce must equal the stored nonce; a nonce of 1 against a stored 0 is rejected
  for:
  - notes
- id: dbsig-expired
  call: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000c0f1'
  - 0
  - 1700000000
  - 28
  - '0xfec609d8f267f465017bbdc7876c954ad012122047cf63d46d364f8175a8da90'
  - '0x5350ea3099dd9ba2617774ce87ead02054b694d7c4a1eb49c5fadc5fb45de6c6'
  from: '0x5779f1b951f13f7895045a15e248219b8c33f33d'
  reverts_with: 'delegateBySig: signature expired'
  says: a delegation signature past its expiry is rejected
  for:
  - notes
- id: dbsig-badsig
  call: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000c0f1'
  - 0
  - 4102444800
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  from: '0x5779f1b951f13f7895045a15e248219b8c33f33d'
  reverts_with: 'delegateBySig: invalid signature'
  says: a delegation signature that recovers nothing is rejected
  for:
  - evidence-1
- id: approve-ok
  call: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000c0f1'
  - 1
  from: '0x5779f1b951f13f7895045a15e248219b8c33f33d'
  is: true
  says: a direct approve call from the account itself succeeds
  for:
  - action
  - justification
  - what
- id: delegate-ok
  call: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000c0f1'
  from: '0x5779f1b951f13f7895045a15e248219b8c33f33d'
  is: 0x
  says: a direct delegate call from the account itself succeeds
  for:
  - action
  - justification
  - what
- id: gas-fwd
  bytecode: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  has: 855afa
  says: the ecrecover sites forward all gas to the precompile; no constant gas amount
  for:
  - evidence-1
  - what
- id: ec1271
  selector: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature, so it can never ask an account's own code
  for:
  - what
- id: supply
  call: '0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9'
  fn: totalSupply()(uint256)
  is: '999441792000000000000000000'
  says: 999,441,792 CETF are outstanding
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cdbbfec8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — both signed paths executed at the block and the refuter''s disassembly
    of the 7,181 bytes found exactly two gas-forwarded precompile staticcalls and no ERC-1271 selector of either
    flavor (closing the one selector gap in the author''s checks); direct approve/delegate work; the second same-code
    address and the 90-day call stay questions.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks re-ran clean at the block: both signed paths executed with their guards shown, the refuter closed the one selector gap by adding the canonical ERC-1271 bytes and its disassembly found exactly two gas-forwarded precompile staticcalls, direct approve and delegate succeed, and the name and project rest on the on-chain name call."
  claims: "85f7134e916b3a312503922fc7dfc32540b75edcd2cb79e38992dc870ea2f80e"
related: []
---

## What happens

The CETF token lets holders approve a spender or set their voting delegate with a message they sign. It verifies those signatures with ecrecover; the code has no ERC-1271 fallback. A holder whose account takes real code loses both signed paths; direct approve and delegate calls work.

## Evidence

- [Code](https://etherscan.io/address/0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9#code) recovers signatures with ecrecover inside permit and delegateBySig; a signature recovering any other address reverts.
- [Etherscan's token page](https://etherscan.io/token/0xcdbbfec8716e5818e46c9b9e1394ec4640e041b9) tracks the token as CellETF (CETF).

## Reviewer notes

### Mechanism

permit requires block.timestamp <= deadline ("CETF: expired deadline"). It reads nonces[owner] (slot 3), stores it incremented, and hashes keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, the old nonce, deadline)). The digest is keccak256 over 0x1901, DOMAIN_SEPARATOR and that hash (the 0x1901 shifted left 240 bits); DOMAIN_SEPARATOR() returns the code's constant. ecrecover runs through STATICCALL with all gas forwarded; zero or an address other than owner reverts "CETF: invalid signature", else it writes the allowance in slot 2 and logs Approval. delegateBySig hashes the same way over DELEGATION_TYPEHASH with (delegatee, nonce, expiry), requires the recovered signatory to be nonzero, the nonce argument to equal nonces[signatory] before its increment, and the expiry not passed (reverts "delegateBySig: invalid signature", "invalid nonce", or "signature expired"), then delegates and writes a checkpoint in slots 5 and 6. Executed at block 26,438,999: correctly signed permit and delegateBySig succeed; a different message, a nonce of 1 against a stored 0 and a past expiry each revert with that guard's reason; approve and delegate from the account itself succeed. The code has exactly two ecrecover sites, both forwarding all gas, no other static call and no ERC-1271 selector; the three EIP-1967 slots are empty. 999,441,792 CETF are outstanding; the study's tables count eight contracts referencing this address; one transaction called it in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas limit on the recovery: both ecrecover sites push GAS immediately before STATICCALL, and no other static call exists in the code, so no call to the precompile gets a constant amount of gas.
- Ruled out: An ERC-1271 path that would ask an account's own code: the isValidSignature selector appears nowhere in the 7,181 bytes.
- Ruled out: A proxy or upgrade path: the EIP-1967 implementation, admin and beacon slots are all zero at the block.
- Ruled out: A stored voucher checked on chain later: permit and delegateBySig take effect inside the same call that verifies the signature, so nothing is re-checked after the fact.

### Questions

- The study's tables count a second address running this same code, but the dossier does not name it. Which address is it, and is anything there different (its nonces and allowances are its own)?
- Which function did the one transaction that called this address in the 90 days to the block call? Whether the signed paths have ever been used needs the token's event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

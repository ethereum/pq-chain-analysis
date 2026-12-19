---
id: upcore-1b2b7af0-signed-shortcut-lost
format: 2
title: upCORE holders whose accounts take real code lose delegation by signature
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed shortcut; it can still delegate
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b2b7af0dfb154c6dce32937e40af803f2e8c122'
  name: upcore
  code: verified
  code_url: https://etherscan.io/address/0x1b2b7af0dfb154c6dce32937e40af803f2e8c122#code
  copies: 2
  family: 2cf9e39d017fa6e7de558b799487f952
  upgradeable: 'no'
  admin: '0xf7b90086554367d89dc2f37f75663698d4f47355'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call delegate from the holder's own address instead of signing delegateBySig once the account takes real
  code.
evidence_level: bytecode
checks:
- id: sel-dbs
  selector: '0x1b2b7af0dfb154c6dce32937e40af803f2e8c122'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches delegateBySig
  for:
  - what
- id: sel-delegate
  selector: '0x1b2b7af0dfb154c6dce32937e40af803f2e8c122'
  fn: delegate(address)
  says: the code dispatches delegate
  for:
  - action
  - evidence-2
- id: typehash
  bytecode: '0x1b2b7af0dfb154c6dce32937e40af803f2e8c122'
  has: 7fe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: the code pushes the Compound Delegation(address delegatee,uint256 nonce,uint256 expiry) type hash
  for:
  - what
- id: recover
  bytecode: '0x1b2b7af0dfb154c6dce32937e40af803f2e8c122'
  has: 600060018288888860405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa1580156135ac573d6000803e3d6000fd5b505050602060405103519050600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561363e57
  says: the signer is recovered by a STATICCALL to precompile 1 with all gas, and a zero result goes to the revert
  for:
  - evidence-1
  - justification
  - what
- id: msg-invalid
  bytecode: '0x1b2b7af0dfb154c6dce32937e40af803f2e8c122'
  has: 7570636f72653a3a64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert reason ''upcore::delegateBySig: invalid signature'''
  for:
  - evidence-1
  - name
  - what
- id: nonce-msg
  bytecode: '0x1b2b7af0dfb154c6dce32937e40af803f2e8c122'
  has: 7570636f72653a3a64656c656761746542795369673a20696e76616c6964206e6f6e6365
  says: 'the code holds the revert reason ''upcore::delegateBySig: invalid nonce'''
  for:
  - name
- id: nonce
  bytecode: '0x1b2b7af0dfb154c6dce32937e40af803f2e8c122'
  has: 5b601660008273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060008154809291906001019190505589146136e357
  says: nonces[signatory] is incremented and must equal the given nonce
  for:
  - what
- id: expiry
  bytecode: '0x1b2b7af0dfb154c6dce32937e40af803f2e8c122'
  has: 5b8742111561373c57
  says: the signature must not be past its expiry
  for:
  - what
- id: delegate-signer
  bytecode: '0x1b2b7af0dfb154c6dce32937e40af803f2e8c122'
  has: 5b613746818b6149c856
  says: delegateBySig then jumps to the internal delegate routine with the recovered signer
  for:
  - what
- id: direct
  bytecode: '0x1b2b7af0dfb154c6dce32937e40af803f2e8c122'
  has: 5b611cde33826149c856
  says: delegate(address) jumps to the same internal delegate routine with the caller as delegator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc1271
  selector: '0x1b2b7af0dfb154c6dce32937e40af803f2e8c122'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: token-name
  call: '0x1b2b7af0dfb154c6dce32937e40af803f2e8c122'
  fn: name()(string)
  is: UPCORE
  says: the token's name is UPCORE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b2b7af0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: code: the card shows ''Code: verified'' but the code at this address is unverified (dossier verified:
    false; Etherscan offers Verify and Publish); contract.code should be bytecode with the Etherscan bytecode page
    (the card was edited after this answer)'
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: upCORE delegateBySig is ECDSA-only, direct delegate open. The refuter''s
    one objection (code shown as verified) is the tool''s live read: Routescan serves source upcore.sol, Etherscan
    and Sourcify do not; every check is bytecode or a call. Left to an owner; stays a candidate.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "586b184a2e18c9a1671d8de40786cf163d2997212588f01e01228ba8cca06f8f"
related: []
---

## What happens

The upCORE token lets a holder delegate its votes by an ECDSA signature anyone submits, or by calling delegate itself. The signed path is open: it checks the signature, nonce and expiry, then delegates. A holder whose account takes real code can no longer sign; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x1b2b7af0dfb154c6dce32937e40af803f2e8c122#code) recovers the delegateBySig signer with ecrecover and reverts with "invalid signature" when none comes back.
- Its [delegate function](https://etherscan.io/address/0x1b2b7af0dfb154c6dce32937e40af803f2e8c122#code) delegates the caller's votes with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode (hash 0x25b00894…612b, matching the dossier). delegateBySig (selector 0xc3cda520) builds the EIP-712 digest with the Delegation(address delegatee,uint256 nonce,uint256 expiry) type hash, recovers the signer with a STATICCALL to the ecrecover precompile forwarding all gas, reverts with 'upcore::delegateBySig: invalid signature' when the result is zero, increments nonces[signatory] and requires it to equal the given nonce, requires block.timestamp <= expiry, then jumps to the internal _delegate(signatory, delegatee) at 0x49c8. delegate(address) (selector 0x5c19a95c) jumps to the same _delegate with CALLER as the delegator. Under EIP-8151 a holder whose account has real code recovers nothing, so delegateBySig reverts for it; delegate still works from that address.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the ERC-1271 selector 0x1626ba7e is absent from the code, and the recovery has no code-size branch.
- Ruled out: a fixed gas amount: the ecrecover STATICCALL takes its gas from GAS, so all gas is forwarded.
- Ruled out: permit: the EIP-2612 permit selector 0xd505accf is absent, so no token approval rests on a signature here.
- Ruled out: a rated issue: delegateBySig acts at once on a fresh signature; no signature another party holds is checked later.
- Ruled out: the other address of this code family runs different bytecode (hash 0x87604b54…) and was not identified; it is not described here.

### Questions

- When was delegateBySig last used on this token, and does any governor read its votes (getPriorVotes)? Only logs or traces can show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

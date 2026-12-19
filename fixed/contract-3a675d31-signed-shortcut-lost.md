---
id: contract-3a675d31-signed-shortcut-lost
format: 2
title: SPACE token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit fails for a holder whose account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a675d312c1a2bece385135d9bd2fb9e280a3e2b'
  code: bytecode
  code_url: https://etherscan.io/address/0x3a675d312c1a2bece385135d9bd2fb9e280a3e2b#code
  proxy_of: '0xe491792ff62286a6e5a4ef7910066301c41557eb'
  copies: 2
  family: 75f134df0b9944f454822bcb578ed300
  upgradeable: 'yes'
  admin: '0xbd22bde5c8d2ffa73e03faaf64ffd3401ef5d7fa'
value:
  usd: 173
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve from their own account once it takes real code; permit then stops working for
  them.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0xe491792ff62286a6e5a4ef7910066301c41557eb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code behind the proxy has permit
  for:
  - what
- id: sel-approve
  selector: '0xe491792ff62286a6e5a4ef7910066301c41557eb'
  fn: approve(address,uint256)
  says: the code behind the proxy has approve
  for:
  - action
- id: typehash
  call: '0x3a675d312c1a2bece385135d9bd2fb9e280a3e2b'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the token signs permits with the standard EIP-2612 Permit typehash
  for:
  - what
- id: ecrecover
  bytecode: '0xe491792ff62286a6e5a4ef7910066301c41557eb'
  has: '600181878787604051'
  says: permit calls the precompile at address 1 (ecrecover) with the digest, v, r and s
  for:
  - evidence-1
- id: recover-compare
  bytecode: '0xe491792ff62286a6e5a4ef7910066301c41557eb'
  has: 5afa15801561143a573d6000803e3d6000fd5b505050602060405103516001600160a01b03168a6001600160a01b03161461146157600080fd
  says: the precompile is called with all gas and permit reverts unless the recovered address equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  bytecode: '0xe491792ff62286a6e5a4ef7910066301c41557eb'
  has: 5b336000818152609f60
  says: approve writes the allowance of msg.sender (mapping 0x9f) with no signature
  for:
  - action
  - justification
  - what
- id: admin
  storage: '0x3a675d312c1a2bece385135d9bd2fb9e280a3e2b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000bd22bde5c8d2ffa73e03faaf64ffd3401ef5d7fa'
  says: the proxy's admin is the ProxyAdmin 0xbd22...d7fa
  for:
  - notes
- id: admin-owner
  call: '0xbd22bde5c8d2ffa73e03faaf64ffd3401ef5d7fa'
  fn: owner()(address)
  is: '0x82D18BFD3CA65464Ad1477fe032eA4FE2e1FF4F4'
  says: the ProxyAdmin is owned by the EOA 0x82d1...f4f4
  for:
  - notes
- id: owner-live
  nonce: '0x82d18bfd3ca65464ad1477fe032ea4fe2e1ff4f4'
  is: 190
  says: that owner key has sent transactions
  for:
  - notes
- id: supply
  call: '0x3a675d312c1a2bece385135d9bd2fb9e280a3e2b'
  fn: totalSupply()(uint256)
  is: '300000000000000000'
  says: the token is initialized with a supply of 300,000,000 (9 decimals)
  for:
  - notes
- id: owner-balance
  call: '0x3a675d312c1a2bece385135d9bd2fb9e280a3e2b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x82D18BFD3CA65464Ad1477fe032eA4FE2e1FF4F4'
  is: '294999801000000000'
  says: the owner holds almost all of the supply
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a675d31, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SPACE token proxy (unverified implementation 0xe491, bytecode): permit''s only signature path is
    ECDSA of the holder, no ERC-1271, no pause; approve writes the caller''s allowance directly. Holds about 9,927
    GRT; whose stays a question. Candidate (bytecode). PQ-19, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SPACE token proxy (unverified implementation 0xe491, bytecode): permit's only signature path is ECDSA of the holder, no ERC-1271, no pause; approve writes the caller's allowance directly. Holds abo..."
  claims: "2af1f1f7fd9a40310ac2cd5ebeb1a9f46548db1cf63d9626715886008fa538f8"
related: []
---

## What happens

The SPACE token lets a holder grant an allowance with an ECDSA-signed permit instead of calling approve. A holder whose account takes real code no longer passes the signature check; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- The [token's code](https://etherscan.io/address/0xe491792ff62286a6e5a4ef7910066301c41557eb#code) recovers the permit signer with ECDSA and reverts unless it is the owner named in the call.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation (unverified) is a 9-decimal token named SPACE. permit (selector 0xd505accf) requires the deadline not to have passed, builds the EIP-712 digest with the standard EIP-2612 Permit typehash and the owner's nonce (storage mapping 0xa0), calls the ecrecover precompile with all remaining gas, and reverts unless the recovered address equals the owner argument; it then increments the nonce and writes allowance[owner][spender] (mapping 0x9f). There is no ERC-1271 call: the only external call in the code is the one STATICCALL to the precompile. approve (0x095ea7b3) writes allowance[msg.sender][spender] with no signature. Guards on the signed path at the block: only the deadline and nonce; the code has no pause flag on permit. The proxy admin is a ProxyAdmin contract whose owner is the EOA 0x82d18bfd3ca65464ad1477fe032ea4fe2e1ff4f4 (nonce 190), which is also the token's owner() and holds 294,999,801 of the 300,000,000 supply, so the path is open and the code can be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the implementation makes one external call, the STATICCALL to the ecrecover precompile (no other CALL in the bytecode).
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an unused address: the proxy is initialized (name SPACE, total supply 300,000,000, owner set) and its owner holds almost all of the supply; the family's other copy is not listed in the dossier and was not examined.
- Ruled out: a closed or paused path: permit checks only the deadline, the nonce and the signature.

### Questions

- The implementation is unverified, so the card rests on bytecode; a second check (a review or a replay) is needed before it can be confirmed.
- The address holds about 9,927 GRT; whose they are (sent by mistake, or the team's) is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

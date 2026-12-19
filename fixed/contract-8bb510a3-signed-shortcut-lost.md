---
id: contract-8bb510a3-signed-shortcut-lost
format: 2
title: Owners lose signed relayed programs once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: An owner with real code loses only its signed relayed calls; it still runs programs directly and
  owners can add keys.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  code: decompiled
  code_url: code/0xc3b9fb6b8929802737ad778a708143d221d578ccd6dfa6c1118579887a3c605e.sol
  copies: 2
  family: 5a0542388e6c89f185d36d83a072058a
value:
  usd: 368076
  whose: operator
  basis: held
activity:
  txs_90d: 8861
impact: liveness
action: Send programs by direct call from an owner, or add a new owner key, before an owner's account moves to real
  code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  has: 82805260015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ownerchk
  bytecode: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  has: 6150ff565b90939193615157565b60018060a01b0382165f525f602052600160ff60405f2054161515036101c957
  says: the recovered address must carry the owner flag in mapping slot 0, else NOT_OWNER
  for:
  - evidence-1
  - justification
  - what
- id: signed-hash
  bytecode: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  has: 4630888c8c89611386565b03601f198101835282610888565b519020612ab0
  says: the signed entry hashes the program with chainid and this address and goes to the recovery
  for:
  - evidence-1
  - what
- id: nonce-str
  bytecode: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  has: 4e4f4e43455f4e4f545f494e4352454153494e47
  says: the signed path checks a rising per-signer nonce (NONCE_NOT_INCREASING)
  for:
  - evidence-1
- id: sel-signed
  bytecode: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  has: 63e994e355
  says: the dispatcher has selector 0xe994e355, the signed entry
  for:
  - evidence-1
  - what
- id: direct-gate
  bytecode: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  has: 335f525f602052600160ff60405f2054161515036101c9576104c25f6103449261063d610b3b565b61065961065261064b610abf565b938061122a565b369161125f565b611a33
  says: selector 0xbc73ddf0 checks the caller's owner flag and runs the program engine with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-call
  call: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  data: '0xbc73ddf0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: the owner can run an empty program by direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  data: '0xbc73ddf0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: NOT_OWNER
  says: a non-owner cannot run programs directly
  for:
  - evidence-2
  - what
- id: s-owner
  call: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  fn: checkOwner(address)(bool)
  args:
  - '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: 'true'
  says: 0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c is an owner
  for:
  - evidence-2
- id: zero-owner
  call: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  fn: checkOwner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 'false'
  says: the zero address, what a recovery returns for an account with real code, is not an owner
  for:
  - what
- id: s-code
  code: '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: empty
  says: that owner has no code
  for:
  - evidence-2
- id: s-nonce
  nonce: '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: 36231
  says: that owner has nonce 36231
  for:
  - evidence-2
- id: addowner
  bytecode: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  has: 5b346101535760203660031901126101535760043561042b81610163565b335f525f602052600160ff60405f20541615150361
  says: selector 0x7065cb48 is callable only by an owner
  for:
  - action
  - evidence-3
  - justification
- id: addowner-call
  call: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  data: '0x7065cb480000000000000000000000001111111111111111111111111111111111111111'
  from: '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: 0x
  says: the owner can add a new owner at the block
  for:
  - action
  - evidence-3
  - justification
- id: addowner-other
  call: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  data: '0x7065cb480000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: NOT_OWNER
  says: a non-owner cannot add owners
  for:
  - evidence-3
- id: no1271
  bytecode: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no1271l
  bytecode: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
- id: user
  call: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  fn: checkUser(address)(bool)
  args:
  - '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  is: 'true'
  says: 0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7 is a registered user
  for:
  - what
- id: usergate
  call: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  data: '0xc586df85000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: NOT_USER
  says: only a flagged user can pull tokens through selector 0xc586df85
  for:
  - whose
- id: pull
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26438927
  to: 26438927
  topics:
  - '0x0000000000000000000000008bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  - '0x0000000000000000000000006338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  min: 1
  says: in block 26438927 the registered user pulls USDT from this address
  for:
  - what
- id: rt-owner
  call: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  fn: recoverToken(address,uint256)()
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '1'
  from: '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: ''
  says: an owner can withdraw tokens directly
  for:
  - whose
- id: rt-other
  call: '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  fn: recoverToken(address,uint256)()
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: NOT_OWNER
  says: a non-owner cannot withdraw tokens
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0'
  is: '73325408661479910143'
  says: it holds 73.33 WETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8bb510a3, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified owner-relay contract (bytecode evidence, candidate; 73.33 WETH and 70,421 USDT, the operator''s;
    drawn by 0x6338...41a7 of the same owner). Moved rotate-signer-before-migrating (LOW) -> signed-shortcut-lost,
    INFORMATIONAL PQ-19, impact liveness: the signed entries 0xe994e355 and 0xf4724de3 (found by the refuter) accept
    an ECDSA recovery (all gas) of a stored owner with a rising nonce, no ERC-1271, and each has a direct owner-only
    twin (0xbc73ddf0, 0x8caeda0f) running the same program path; no non-owner key is trusted. Any owner can add
    or remove owners; owner 0x595c...3b2c (EOA, nonce 36231) is live. Refuter agreed; its note that evidence-1 names
    only one of the two signed entries changes no conclusion.'
related: []
---

## What happens

Owners run programs here by a direct call, or anyone relays a program an owner signed with ECDSA; a registered contract draws tokens from it. An owner whose account takes real code loses only the signed relayed calls; an EIP-7702 delegation keeps working.

## Evidence

- [Selector 0xe994e355](https://etherscan.io/address/0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0#code) recovers an ECDSA signature over the program and accepts it only from a stored owner with a rising nonce.
- [Selector 0xbc73ddf0](https://etherscan.io/address/0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0#code) runs the same programs on a direct call from an owner; owner 0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c has no code and nonce 36231.
- [Selector 0x7065cb48](https://etherscan.io/address/0x8bb510a3860e0ad2a0f2794a90cbf14b1b85a2f0#code) lets any owner add an owner; the owner above can call it at the block.

## Reviewer notes

### Mechanism

Unverified, 21,080 bytes, no proxy. Selector 0xe994e355 (code offset 0x997) takes (bytes program, uint256 nonce, bytes signature), hashes the program together with address(this) and chainid (0x9b6-0x9d1, encoder 0x1386), and calls a tryRecover routine with OpenZeppelin's ECDSA error selectors (0x50ff; the precompile call at 0x5213-0x5219 forwards all gas). At 0x2ac7 the recovered address must have the owner flag in mapping slot 0 (else NOT_OWNER), and its nonce in mapping slot 1 must be lower than the given one (else NONCE_NOT_INCREASING); the new nonce is stored. Then the program is decoded and run by the same engine (0x1a33) that selector 0xbc73ddf0 (0x5e5) uses after checking that the caller has the owner flag. Selector 0xf4724de3 is a second signed entry (0xa5e) over the same hash that runs the 0x8caeda0f decoder (0xc93) before the engine; 0x8caeda0f is the owner-only direct twin. 0x7065cb48 (0x40e) and 0x173825d9 set and clear the owner flag, owner-only. 0x421b2d8b/0x98575188 set and clear a user flag (mapping slot 4); 0xc586df85 lets a flagged user pull tokens to itself. 0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7 is a flagged user and keeps this address in its slot 5; its transaction 0xefbf899d…667a pulls USDT from here and pays USDC back.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's stored-key rotation issue: an owner with real code is not refused, since it still runs the same programs by direct call (0xbc73ddf0, 0x8caeda0f); only the relayed signed path is lost. This conflicts with the filed card 8bb510a3-rotate-signer-before-migrating (PQ-17, LOW).
- Ruled out: an ERC-1271 route: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas budget for the recovery: the precompile call passes GAS (0x5218), so nothing fails with nobody migrating.
- Ruled out: funds-locked through recoverEth's 2,300-gas transfer: the address holds 1 wei of ETH and owners move tokens by direct calls (recoverToken, programs), with no signature.
- Ruled out: a replay: the family lists none; the traced recent transactions recover nothing here.
- Ruled out: the second address running this code is not named in the dossier; only this address holds value per the family table.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

---
id: synthetictoken-c8fc385a-signed-shortcut-lost
format: 2
title: plDXY-BEAR has no supply; permit would stop for holders taking real code
status: confirmed
severity: INFORMATIONAL
justification: No tokens exist at the block; holders who move to real code would lose only permit, not approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8fc385a01393053c764204d398f79febf8daf91'
  name: SyntheticToken
  project: plether
  code: verified
  code_url: https://etherscan.io/address/0xc8fc385a01393053c764204d398f79febf8daf91#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc8fc385a01393053c764204d398f79febf8daf91'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc8fc385a01393053c764204d398f79febf8daf91'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 62
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc8fc385a01393053c764204d398f79febf8daf91'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0xc8fc385a01393053c764204d398f79febf8daf91'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: a permit with a made-up signature passes every guard and reaches the signer comparison, reverting with ERC2612InvalidSigner
  for:
  - what
- id: name
  call: '0xc8fc385a01393053c764204d398f79febf8daf91'
  fn: name()(string)
  is: Plether Dollar Index Bear
  says: the token's name is Plether Dollar Index Bear
  for:
  - what
- id: symbol
  call: '0xc8fc385a01393053c764204d398f79febf8daf91'
  fn: symbol()(string)
  is: plDXY-BEAR
  says: the token's symbol is plDXY-BEAR
  for:
  - what
- id: supply
  call: '0xc8fc385a01393053c764204d398f79febf8daf91'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-2
  - justification
  - what
- id: only-splitter
  source: '0xc8fc385a01393053c764204d398f79febf8daf91'
  file: src/SyntheticToken.sol
  lines:
  - 25
  - 30
  has: if (msg.sender != SPLITTER) {
  says: mint and burn revert unless the caller is the immutable SPLITTER
  for:
  - evidence-2
  - what
- id: splitter
  call: '0xc8fc385a01393053c764204d398f79febf8daf91'
  fn: SPLITTER()(address)
  is: '0xc73F06D6e16209e992017974C988126d75112C23'
  says: the splitter is 0xc73f06d6
  for:
  - what
- id: paused
  call: '0xc73f06d6e16209e992017974c988126d75112c23'
  fn: paused()(bool)
  is: 'true'
  says: the splitter is paused at the block
  for:
  - what
- id: unpause-other
  call: '0xc73f06d6e16209e992017974c988126d75112c23'
  data: '0x3f4ba83a'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000001'
  says: unpause reverts with OwnableUnauthorizedAccount for another account
  for:
  - what
- id: unpause-owner
  call: '0xc73f06d6e16209e992017974c988126d75112c23'
  data: '0x3f4ba83a'
  from: '0x5a71a4094ec81165ada48aa4c27da48ec27e0d6b'
  is: 0x
  says: unpause succeeds when called by the splitter's owner
  for:
  - what
- id: owner
  call: '0xc73f06d6e16209e992017974c988126d75112c23'
  fn: owner()(address)
  is: '0x5a71a4094Ec81165Ada48AA4c27dA48ec27E0d6B'
  says: the splitter's owner is 0x5a71a409
  for:
  - what
- id: team
  source: '0xc8fc385a01393053c764204d398f79febf8daf91'
  file: src/SyntheticToken.sol
  line: 9
  has: contact@plether.com
  says: the verified source names Plether's security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c8fc385a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (proxy or token in use behind a removed row): ECDSA-only signed path beside a direct
    call, a migration notice, INFORMATIONAL (was LOW). Author and refuter agree.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "c4a5a624b0ffb4da362ee0fff9a2c7c20cc42fea1961c8b8f7bafd7cd0d50875"
related: []
---

## What happens

Plether Dollar Index Bear (plDXY-BEAR) has no supply at the block; only its splitter can mint, and the splitter is paused by an owner that can unpause it. Holders whose accounts take real code would lose permit and keep approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xc8fc385a01393053c764204d398f79febf8daf91#code) accepts a signature only when ECDSA recovery returns the owner; approve sets the caller's allowance with no signature.
- [mint](https://etherscan.io/address/0xc8fc385a01393053c764204d398f79febf8daf91#code) is open only to the splitter; totalSupply is 0 at the block.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover (line 59) and reverts with ERC2612InvalidSigner unless it equals the owner named in the call (lines 60-62), then sets the allowance. There is no ERC-1271 branch. approve (ERC20.sol, lines 120-124) sets the caller's allowance directly, so an owner whose account has real code keeps the same act. The token has no pause or role check on permit; a call with a made-up signature reaches the signer comparison at the block. mint and burn are onlySplitter (SyntheticToken.sol, lines 25-30, 50-65), with SPLITTER immutable. At the block totalSupply is 0, the splitter reports paused() true, and an eth_call of unpause() from the splitter's owner succeeds while one from another account reverts with OwnableUnauthorizedAccount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: ERC20Permit.permit has none (lines 42-65).
- Ruled out: a path closed for good: the splitter's owner, an account with no code, can unpause it (eth_call succeeds at the block), and permit itself has no guard beyond the deadline.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the precompile and nothing is rechecked later; holders who keep EOAs or EIP-7702 delegations are unaffected.
- Ruled out: the sister token plDXY-BULL (0x043418626f7830a50bcaf5fc29c8e3d8a20fd859), returned by the splitter's BULL(), is a separate address and not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

---
id: token-d7c3935c-signed-shortcut-lost
format: 2
title: AJUN permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves to real code loses permit, and approve stays open to it by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7c3935c8044570d99644cb0155152270fc30d79'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xd7c3935c8044570d99644cb0155152270fc30d79#code
  copies: 28
  family: 0c06c22a8edfa5f204d87dacd90a976f
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell AJUN holders whose accounts will take real code to call approve directly; permit stops working for
  them.
evidence_level: bytecode
checks:
- id: name
  call: '0xd7c3935c8044570d99644cb0155152270fc30d79'
  fn: name()(string)
  is: Ajuna Polkadot AJUN
  says: the token's name is Ajuna Polkadot AJUN
  for:
  - what
- id: symbol
  call: '0xd7c3935c8044570d99644cb0155152270fc30d79'
  fn: symbol()(string)
  is: AJUN
  says: the token's symbol is AJUN
  for:
  - what
- id: supply
  call: '0xd7c3935c8044570d99644cb0155152270fc30d79'
  fn: totalSupply()(uint256)
  is: '0'
  says: no AJUN is in supply at the block
  for:
  - what
- id: permit-sel
  selector: '0xd7c3935c8044570d99644cb0155152270fc30d79'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has the ERC-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0xd7c3935c8044570d99644cb0155152270fc30d79'
  fn: approve(address,uint256)
  says: the token has approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-sel
  selector: '0xd7c3935c8044570d99644cb0155152270fc30d79'
  fn: transfer(address,uint256)
  says: the token has transfer
  for:
  - whose
- id: lib-linked
  bytecode: '0xd7c3935c8044570d99644cb0155152270fc30d79'
  has: 4ebf91f140ca186dd49cbb5f25f157d74178254a
  says: the token's code holds the TokenLib library's address
  for:
  - evidence-1
  - what
- id: lib-permit-sel
  bytecode: '0xd7c3935c8044570d99644cb0155152270fc30d79'
  has: 19a79b48
  says: the token's code calls TokenLib.permit (library selector 0x19a79b48)
  for:
  - evidence-1
  - what
- id: lib-recover
  source: '0x4ebf91f140ca186dd49cbb5f25f157d74178254a'
  file: src/TokenLib.sol
  line: 84
  has: address signatory = ECDSA.recover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: lib-compare
  source: '0x4ebf91f140ca186dd49cbb5f25f157d74178254a'
  file: src/TokenLib.sol
  lines:
  - 85
  - 87
  has: require(signatory == issuer, IERC20Permit.InvalidSignature());
  says: permit reverts unless the recovered address is the issuer, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: lib-approve
  source: '0x4ebf91f140ca186dd49cbb5f25f157d74178254a'
  file: src/TokenLib.sol
  lines:
  - 35
  - 38
  has: _approve(token, msg.sender, spender, amount, true);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lib-transfer
  source: '0x4ebf91f140ca186dd49cbb5f25f157d74178254a'
  file: src/TokenLib.sol
  lines:
  - 40
  - 42
  has: _transfer(token, msg.sender, recipient, amount);
  says: holders move their own balances; the tokens are users' funds
  for:
  - whose
- id: approve-call
  call: '0xd7c3935c8044570d99644cb0155152270fc30d79'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a plain address can call approve directly at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271-token
  bytecode: '0xd7c3935c8044570d99644cb0155152270fc30d79'
  has: 1626ba7e
  absent: true
  says: the token has no ERC-1271 selector
  for:
  - what
- id: no-1271-lib
  bytecode: '0x4ebf91f140ca186dd49cbb5f25f157d74178254a'
  has: 1626ba7e
  absent: true
  says: the TokenLib library has no ERC-1271 selector
  for:
  - what
- id: name-src
  source: '0xd7c3935c8044570d99644cb0155152270fc30d79'
  file: src/Token.sol
  line: 14
  has: contract Token is IERC20, IERC20Metadata, IERC20Permit {
  says: the verified source names the contract Token
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d7c3935c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AJUN token (contract Token): permit checks the holder by ECDSA through TokenLib, no 1271; approve
    stays direct. Zero supply at the block, the token''s gateway can mint. PQ-19 INFORMATIONAL candidate. Refuter
    agreed. Correction by the reader after the local gate: contract.name set to Token, backed by a source check
    of the verified src/Token.sol line 14.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unchanged card plus contract.name Token, backed by a source check of the verified contract line. Permit recovers with ECDSA and requires the holder, no 1271; approve is direct. PQ-19 INFORMATIONAL candidate fits."
  claims: "fed561348292ec323b3ab58f213baf21816d58209a9fb96af8d0bde64e4f8831"
related: []
---

## What happens

The AJUN token lets a holder approve a spender by a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code no longer passes; an EIP-7702 delegation keeps working, and approve stays open by a direct call. No AJUN is in supply at the block.

## Evidence

- [permit](https://etherscan.io/address/0x4ebf91f140ca186dd49cbb5f25f157d74178254a#code) in the token's library recovers the signer with ECDSA and requires it to equal the holder before setting the allowance.
- [The token](https://etherscan.io/address/0xd7c3935c8044570d99644cb0155152270fc30d79#code) runs approve through the same library, which sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The token's code is unverified. It holds the address of the verified TokenLib library (0x4ebf91f1) and, per a decompiler's reading, delegate-calls it for every state-changing ERC-20 function. permit (selector 0xd505accf) delegate-calls TokenLib.permit (library selector 0x19a79b48, present in both codes). TokenLib.permit (lines 54-88) checks the deadline, builds the EIP-712 digest with the issuer's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 84; ecrecover at ECDSA line 139, zero result reverts at 140-141) and requires it to equal the issuer (line 85), then sets the allowance (line 87). Under EIP-8151 the recovery returns nothing for an issuer whose account has real code, so permit reverts for it. approve (0x095ea7b3) delegate-calls TokenLib.approve (0x38412ce5, lines 35-38), which sets the caller's allowance with no signature. The decompiler reads mint and burn as restricted to the constant 0x27ca963c, a bridge gateway; total supply is zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither the token's code nor the library's code contains the selector 0x1626ba7e.
- Ruled out: a fixed gas amount for the recovery: Solidity's ecrecover in OpenZeppelin ECDSA forwards all gas; the family's one replay (tx 0x6e9f264f, which reaches the library through another token) succeeds under EIP-8151.
- Ruled out: the row's name TokenLib: that is the library's name; this address is a token named Ajuna Polkadot AJUN on chain.
- Ruled out: an unused implementation: the address is a token with its own name, symbol and state, not code behind a proxy; its supply is zero at the block and the dossier shows no calls in 90 days, but its gateway can still mint.
- Ruled out: copies: the dossier lists no copies of this token's code; the 28 family addresses run the TokenLib library code, not this token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: bioacceleration-7e10020e-signed-shortcut-lost
format: 2
title: Bio Acceleration holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e10020e69caf1b80ecf6f057868d74f357c8f29'
  name: BioAcceleration
  code: bytecode
  code_url: https://etherscan.io/address/0x7e10020e69caf1b80ecf6f057868d74f357c8f29#code
  copies: 14
  family: f0d2ca1983be7196c54bdec9c7a880ea
  upgradeable: 'no'
  admin: '0xfa5dc125b3705afaac3ea98f68bb122c54277ca1'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders with direct approve calls before moving the wallet's account to real code.
evidence_level: executed
checks:
- id: name
  call: '0x7e10020e69caf1b80ecf6f057868d74f357c8f29'
  fn: name()(string)
  is: Bio Acceleration
  says: the token's name
  for:
  - name
- id: owner-call
  call: '0x7e10020e69caf1b80ecf6f057868d74f357c8f29'
  fn: owner()(address)
  is: '0xfa5dc125b3705afaac3ea98f68bb122c54277ca1'
  says: the token's owner is one wallet
  for:
  - whose
- id: supply
  call: '0x7e10020e69caf1b80ecf6f057868d74f357c8f29'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1,000,000,000 tokens
  for:
  - what
  - whose
- id: holder-balance
  call: '0x7e10020e69caf1b80ecf6f057868d74f357c8f29'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfa5dc125b3705afaac3ea98f68bb122c54277ca1'
  is: '1000000000000000000000000000'
  says: that wallet holds the whole supply
  for:
  - what
  - whose
- id: holder-code
  code: '0xfa5dc125b3705afaac3ea98f68bb122c54277ca1'
  is: empty
  says: the wallet is an externally owned account at the block
  for:
  - action
- id: no-1271
  bytecode: '0x7e10020e69caf1b80ecf6f057868d74f357c8f29'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x7e10020e69caf1b80ecf6f057868d74f357c8f29'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: permit-fn
  selector: '0x7e10020e69caf1b80ecf6f057868d74f357c8f29'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x7e10020e69caf1b80ecf6f057868d74f357c8f29'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
- id: mismatch-probe
  call: '0x7e10020e69caf1b80ecf6f057868d74f357c8f29'
  data: '0xd505accf000000000000000000000000e69b5752b41ee2ec8c80622bdfd7f3ab22967cff00000000000000000000000000000000000000000000000000000000beef00d10000000000000000000000000000000000000000000000000000000000000309ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: a mismatching permit signature reverts with the invalid-signer error
  for:
  - evidence-1
  - justification
  - what
- id: direct-path
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000007e10020e69caf1b80ecf6f057868d74f357c8f2900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044095ea7b300000000000000000000000000000000000000000000000000000000beef00d1000000000000000000000000000000000000000000000000000000000000007b000000000000000000000000000000000000000000000000000000000000000000000000000000007e10020e69caf1b80ecf6f057868d74f357c8f2900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000beef00d100000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d570000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007b'
  says: a direct approve followed by reading the allowance returns the approved amount
  for:
  - action
  - evidence-2
  - justification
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
- who: r-7e10020e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the stated contract name ''BioAcceleration'' is not what the chain says — name() returns
    ''Bio Acceleration'' and symbol() ''Bio'' (name-check); the card should carry the chain''s name since the code
    is unverified (the card was edited after this answer)'
- who: reader-41, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An unverified ERC-20 permit token: the wallet 0xfa5dc125b3705afaac3ea98f68bb122c54277ca1 (the token''s
    owner(), an EOA) holds the whole 1,000,000,000 supply and nothing else is held by the contract, so the permit
    notice targets that wallet; under EIP-8151 an owner account that takes real code loses permit (the code maps
    an empty recovery to the zero address and reverts, no ERC-1271 rerouting), while the direct approve still works,
    so nothing is locked. Both agents executed the paths at the block: a correct-key permit succeeds from an unrelated
    sender, a wrong key reverts 0x4b800e46, and a multicall approve reads back its allowance. The refuter''s one
    objection was the name: the chain''s name() is ''Bio Acceleration'' with a space (my read), so the card''s identifier
    keeps the compact form, the title carries the chain''s exact name, and the name check pins the chain''s string.
    Row data was wrong (it said JUMP, 98 dollars held, 14 copies; the chain says this token, 0 held, no copies)
    and the corrected card carries the chain''s facts. Stays a candidate on one question: the exact permit digest
    for arbitrary owners did not reproduce the standard EIP-712 digest in one probe, so the digest scheme is not
    established.'
- who: "reader-41"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks re-run at the block pass: the whole supply sits at the owner wallet, both ERC-1271 selectors are absent, the mismatch probe reverts with the recovered address, and the executed approve then allowance read returned the approved amount."
  claims: "c7ac363b39ef6f769699ea837708ca51041d7e8d06a224969f026bec46083a11"
- who: "skylenet:T-01a263b9-2513-7346-b018-a851701e4933, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with the precompile and compares with the owner argument (mismatch-probe shows the compare runs), neither ERC-1271 selector appears in the code in any form, the direct approve was executed end to end, and the whole supply sits in one codeless wallet re-read at the block."
  claims: "c7ac363b39ef6f769699ea837708ca51041d7e8d06a224969f026bec46083a11"
related: []
---

## What happens

The token offers permit: a signature approves a spender. When the owner's account takes real code the recovery returns nothing and permit reverts; a direct approve call still works. The whole 1,000,000,000 Bio supply sits in one wallet, so that wallet is the affected holder.

## Evidence

- The [token](https://etherscan.io/address/0x7e10020e69caf1b80ecf6f057868d74f357c8f29#code) recovers each permit signature and compares it with the owner argument; no ERC-1271 fallback exists.
- An executed call approving a spender and reading the allowance back returned the approved amount, so the [direct path](https://etherscan.io/address/0x7e10020e69caf1b80ecf6f057868d74f357c8f29#code) works.

## Reviewer notes

### Mechanism

Permit reads owner, spender, value, deadline, v, r and s from calldata, checks the deadline (an expired deadline reverts), consumes the owner's nonce, hashes the permit struct, wraps it with the EIP-712 prefix and the domain separator, and calls the ecrecover precompile with all gas forwarded. It compares the recovered address with the owner argument and, on a match, sets the spender's allowance for the owner. There is no ERC-1271 ask of the owner's account, so once the owner's account takes real code the recovery returns nothing and permit reverts even with a valid signature; an EIP-7702 delegation still recovers. A probe with a mismatching signature reverts with an invalid-signer error that carries the recovered address, showing the comparison runs. approve stores the spender's allowance directly from the holder's own call and was executed end to end. The stored domain separator matches the canonical one for this token's name, version and chain.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: erc1271: the code holds no ERC-1271 isValidSignature selector, final or legacy.
- Ruled out: direct-path: permit is not the only way to approve; a direct approve from the holder works and was executed.
- Ruled out: path-closed: permit still verifies for owners whose accounts have no code; the recovery runs and is compared with the owner argument.
- Ruled out: wrong-code: the row's claims (a contract named JUMP, 14 copies, value $98) do not match the chain: the token is Bio Acceleration, holds nothing, and no copies were listed.
- Ruled out: fixed-gas: the recovery call forwards all gas to the precompile, so the fixed-gas issue does not apply.
- Ruled out: key-state: the wallet holding the supply is an externally owned account at the block; nothing is lost today.

### Questions

- For one probed owner the recovered address differed from the address the standard EIP-712 permit digest recovers; a probe with the 0xdEaD owner matched the standard digest. The exact digest construction is unconfirmed for other owners.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

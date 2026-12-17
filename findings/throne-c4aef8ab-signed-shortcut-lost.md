---
id: throne-c4aef8ab-signed-shortcut-lost
format: 2
title: Throne holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4aef8abf2f1232b5d4ad812db1466d0d178415f'
  name: Throne
  code: verified
  code_url: https://etherscan.io/address/0xc4aef8abf2f1232b5d4ad812db1466d0d178415f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x60f3c848129b61f09367d9d4c8095fdb9bc3b042'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not permit, once a holder's account takes real code.
evidence_level: source
checks:
- id: name
  call: '0xc4aef8abf2f1232b5d4ad812db1466d0d178415f'
  fn: name()(string)
  is: Throne Finance
  says: the token's name on chain is Throne Finance
  for:
  - what
- id: ecdsa
  source: '0xc4aef8abf2f1232b5d4ad812db1466d0d178415f'
  file: contracts/Throne.sol
  line: 3589
  has: require(owner == ecrecover(digest, v, r, s), "THRONE/invalid-permit");
  says: permit requires the ECDSA-recovered address to equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0xc4aef8abf2f1232b5d4ad812db1466d0d178415f'
  file: contracts/Throne.sol
  line: 3588
  has: require(owner != address(0), "THRONE/invalid-address-0");
  says: an empty recovery cannot match, because the holder must not be the zero address
  for:
  - what
- id: permit-sets
  source: '0xc4aef8abf2f1232b5d4ad812db1466d0d178415f'
  file: contracts/Throne.sol
  line: 3590
  has: _allowedFragments[owner][spender] = value;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
- id: approve
  source: '0xc4aef8abf2f1232b5d4ad812db1466d0d178415f'
  file: contracts/Throne.sol
  line: 3506
  has: _allowedFragments[msg.sender][spender] = value;
  says: approve sets the same allowance for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance
  source: '0xc4aef8abf2f1232b5d4ad812db1466d0d178415f'
  file: contracts/Throne.sol
  line: 3488
  has: return _allowedFragments[owner_][spender];
  says: allowance, which transferFrom spends, reads the entry both permit and approve write
  for:
  - action
- id: trading
  call: '0xc4aef8abf2f1232b5d4ad812db1466d0d178415f'
  fn: tradingOpen()(bool)
  is: true
  says: trading is open at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c4aef8ab, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "1c1a2e3708b85b609f3561ffc082f2e9e4c83556154a865a42fb7f69d5e5f57b"
related: []
---

## What happens

The Throne Finance token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit accepts only the key whose recovered address equals the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc4aef8abf2f1232b5d4ad812db1466d0d178415f#code) requires the ECDSA-recovered address to equal the holder; approve sets the same allowance from the caller.

## Reviewer notes

### Mechanism

permit (Throne.sol, lines 3560-3592) checks the deadline (line 3569), that owner is not zero (line 3588), and that ecrecover of the EIP-712 digest equals owner (line 3589); it then writes _allowedFragments[owner][spender] (line 3590). There is no pause flag, role or modifier on it. approve (line 3506) writes the same _allowedFragments entry for msg.sender, and allowance (line 3488) reads it, so transferFrom spends the same allowance either way. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, the equality at line 3589 fails and permit reverts; the direct approve stays open. The contract is not a proxy and has no upgrade function; trading is open at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 3560-3592).
- Ruled out: a fixed gas amount: permit calls ecrecover through Solidity's builtin, which forwards the available gas.
- Ruled out: a signature another party holds and acts on later: permit sets an allowance at once; the holder can change it with approve without migrating.
- Ruled out: a closed path: the deadline is per signature and no flag or role guards permit; tradingOpen() is true at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

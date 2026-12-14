---
id: contract-a0259008-signed-shortcut-lost
format: 2
title: Crossr token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit is ECDSA only; a holder with real code loses it but still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa025900825573feea4d1b99d8368c06d9b621c41'
  code: bytecode
  code_url: https://etherscan.io/address/0xa025900825573feea4d1b99d8368c06d9b621c41#code
  copies: 9
  family: c0b180698e7cc207f8f5b1b7f7b455e2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that approve called directly still
  works.
evidence_level: bytecode
checks:
- id: name
  call: '0xa025900825573feea4d1b99d8368c06d9b621c41'
  fn: name()(string)
  is: Crossr
  says: the token is named Crossr
  for:
  - what
- id: permit-sel
  selector: '0xa025900825573feea4d1b99d8368c06d9b621c41'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xa025900825573feea4d1b99d8368c06d9b621c41'
  has: 0152606082015282805260015afa156101e757
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-cmp
  bytecode: '0xa025900825573feea4d1b99d8368c06d9b621c41'
  has: 168481036103d757506103d593506114df565b005b84907f4b800e46
  says: permit compares the recovered address with the owner and reverts with ERC2612InvalidSigner on a mismatch,
    else approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa025900825573feea4d1b99d8368c06d9b621c41'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-oz
  bytecode: '0xa025900825573feea4d1b99d8368c06d9b621c41'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 selector either
  for:
  - evidence-2
  - justification
  - what
- id: approve
  call: '0xa025900825573feea4d1b99d8368c06d9b621c41'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: any account can approve a spender by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xa025900825573feea4d1b99d8368c06d9b621c41'
  fn: totalSupply()(uint256)
  is: '200000000000000000000000000'
  says: the supply is 200,000,000 tokens
  for:
  - what
- id: launchpad
  call: '0xa025900825573feea4d1b99d8368c06d9b621c41'
  fn: launchpad()(address)
  is: '0x5345957433af32f46b6da6b1d256bf3b6a5ce759'
  says: the token names its launchpad contract
  for:
  - what
- id: launchpad-bal
  call: '0xa025900825573feea4d1b99d8368c06d9b621c41'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5345957433af32f46b6da6b1d256bf3b6a5ce759'
  is: '200000000000000000000000000'
  says: the launchpad holds the whole supply
  for:
  - what
- id: launchpad-code
  code: '0x5345957433af32f46b6da6b1d256bf3b6a5ce759'
  is: contract
  says: the launchpad is a contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a0259008, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Crossr token (bytecode evidence, candidate): an OpenZeppelin-style permit that compares
    the recovered ECDSA signer with the holder, with all gas forwarded and no ERC-1271 selector in either form,
    beside a direct approve. A holder whose account takes real code loses only permit: a migration notice under
    PQ-19, INFORMATIONAL (re-rated from the study''s LOW). The launchpad 0x5345...e759 holds the whole 200M supply,
    but it lists the token for sale (not paused, about 142.9M left), so the token is in use. The refuter agreed
    on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ecrecover compared with owner, ERC2612InvalidSigner on mismatch; no 1626ba7e or 0b135d3f (absent:true); direct approve returns true; launchpad holds full supply"
  claims: "a5342b4d8b897093879fb5e2add51cbf43ecd1ff31ae77e1693ae328a3dc0817"
related: []
---

## What happens

The Crossr token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works. At the block the launchpad contract holds the whole supply.

## Evidence

- The [contract's code](https://etherscan.io/address/0xa025900825573feea4d1b99d8368c06d9b621c41#code) recovers the permit signer and reverts unless it is the owner named in the call.
- The [code](https://etherscan.io/address/0xa025900825573feea4d1b99d8368c06d9b621c41#code) has no ERC-1271 check, and its approve function needs no signature.

## Reviewer notes

### Mechanism

permit (0xd505accf) builds the EIP-712 digest (0x1901 prefix, domain separator, struct hash), recovers the signer through the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL), and compares it with the owner argument: on a mismatch it reverts with ERC2612InvalidSigner (0x4b800e46), else it calls the internal approve. This is the OpenZeppelin ERC20Permit layout; the code also carries ERC2612ExpiredSignature and the ECDSA error selectors. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; approve(address,uint256) by the holder itself is unaffected. The token also has launchpad(), bridge(), bridgeMint, bridgeBurn and burnFromLaunchpad functions; the launchpad holds the whole 200,000,000 supply at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor the shifted OpenZeppelin 5.6 form 0x0b135d3f appears in the code.
- Ruled out: a fixed gas amount to the precompile: the recovery passes GAS, so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: a proxy: the tool read no proxy and the address runs its own 6,060-byte code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

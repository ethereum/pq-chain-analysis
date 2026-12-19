---
id: bifkn314-ba8deefe-signed-shortcut-lost
format: 2
title: BIFKN314 permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba8deefe84adbfbad2278665e90237a819795bc9'
  name: BIFKN314
  code: verified
  code_url: https://etherscan.io/address/0xba8deefe84adbfbad2278665e90237a819795bc9#code
  copies: 3
  family: 4d1d2774e1d99598b5757961bc48cc9f
  admin: '0x5568938bf4188bb868dbf31614091062c4a44b1e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call instead of permit before moving your account to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xba8deefe84adbfbad2278665e90237a819795bc9'
  file: contracts/BIFKNERC20.sol
  lines:
  - 132
  - 134
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover and reverts unless it equals the named owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xba8deefe84adbfbad2278665e90237a819795bc9'
  file: contracts/ERC20.sol
  lines:
  - 133
  - 140
  has: address owner = _msgSender();
  says: approve sets an allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name-empty
  call: '0xba8deefe84adbfbad2278665e90237a819795bc9'
  fn: name()(string)
  args: []
  is: ''
  says: 'the token has no name: initialize has not run'
  for:
  - what
- id: supply-zero
  call: '0xba8deefe84adbfbad2278665e90237a819795bc9'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no tokens have been minted
  for:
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
- who: r-ba8deefe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BIFKN314 token: permit (BIFKNERC20.sol lines 132-134) accepts only an ecrecover signer, no ERC-1271;
    approve stays a direct path: migration notice, INFORMATIONAL (PQ-19), down from the study''s LOW. The token
    was never set up (empty name, zero supply) but its owner is a live EOA that can still initialize it, so it is
    filed, not removed. The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (BIFKNERC20.sol:132-134) reverts unless ecrecover equals owner; approve (ERC20.sol:133-140) uses msg.sender; name() empty and totalSupply() 0 back the never-set-up sentence"
  claims: "8ee337c15bbcd00cd31b7a076d9ae489a69821253077ad306ad9b049e603026c"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses the permit path; an EIP-7702 delegation keeps working. The token was never set up: it has no name and no supply, so nobody holds any yet.

## Evidence

- [permit](https://etherscan.io/address/0xba8deefe84adbfbad2278665e90237a819795bc9#code) recovers the signer with ecrecover and requires it to equal the named owner.
- [approve](https://etherscan.io/address/0xba8deefe84adbfbad2278665e90237a819795bc9#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (BIFKNERC20.sol, lines 104-138) builds the EIP-712 digest, recovers the signer with ecrecover and reverts unless it is non-zero and equals owner, then calls _approve(owner, spender, value). approve (ERC20.sol, lines 133-140) calls _approve with msg.sender as owner and takes no signature; BIFKN314 does not override either. At the block the token is not initialized: name() is empty, totalSupply() is 0 and DOMAIN_SEPARATOR is zero. initialize (BIFKN314.sol, lines 241-252) and setSupplyAndMint (lines 266-294) are owner-only and could still set it up; the owner at the block is an account without code that has sent 18 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (BIFKNERC20.sol, lines 132-135).
- Ruled out: a closed path: the token is dormant, but initialize and setSupplyAndMint have not run (totalSupply is 0, name is empty) and the owner account is live, so it can still be set up and minted.
- Ruled out: a gas amount fixed in the code: permit calls ecrecover through Solidity, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

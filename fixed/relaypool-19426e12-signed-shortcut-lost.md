---
id: relaypool-19426e12-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders moving to real code lose permit; the holder's direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19426e122e0988e1f6ad246af9b6553492c6d446'
  name: RelayPool
  code: verified
  code_url: https://etherscan.io/address/0x19426e122e0988e1f6ad246af9b6553492c6d446#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ed47efb9252e6fe586c8bda9af7bc67e97d4f2d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell permit users that a holder moving its account to real code must call approve itself instead of permit.
evidence_level: source
checks:
- id: contract
  source: '0x19426e122e0988e1f6ad246af9b6553492c6d446'
  file: contracts/RelayPool.sol
  has: contract RelayPool is ERC4626, Ownable
  says: the contract is declared RelayPool
  line: 65
  for:
  - what
- id: permit
  source: '0x19426e122e0988e1f6ad246af9b6553492c6d446'
  file: solmate/src/tokens/ERC20.sol
  has: recoveredAddress == owner
  says: the whole permit function compares the recovered address with the owner
  lines:
  - 116
  - 160
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x19426e122e0988e1f6ad246af9b6553492c6d446'
  file: solmate/src/tokens/ERC20.sol
  has: ecrecover(
  says: the whole permit function recovers with ecrecover
  lines:
  - 116
  - 160
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x19426e122e0988e1f6ad246af9b6553492c6d446'
  file: solmate/src/tokens/ERC20.sol
  has: deadline >= block.timestamp
  says: permit requires the deadline not to have passed
  line: 125
  for:
  - notes
- id: approve
  source: '0x19426e122e0988e1f6ad246af9b6553492c6d446'
  file: solmate/src/tokens/ERC20.sol
  has: function approve(address spender, uint256 amount)
  says: the direct approve function
  line: 68
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x19426e122e0988e1f6ad246af9b6553492c6d446'
  file: solmate/src/tokens/ERC20.sol
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance
  line: 69
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x19426e122e0988e1f6ad246af9b6553492c6d446'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - justification
  - what
- id: supply
  call: '0x19426e122e0988e1f6ad246af9b6553492c6d446'
  fn: totalSupply()(uint256)
  is: '41893999815720517417'
  says: total supply at the block
  for:
  - what
- id: permit-hdr
  source: '0x19426e122e0988e1f6ad246af9b6553492c6d446'
  file: solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: the permit function header
  for:
  - evidence-1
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
- who: r-0x19426e12, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Holders moving to real code lose permit; the holder''s direct approve call
    still works.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20.sol:116-160) has ecrecover( and recoveredAddress == owner, no1271 selector absent, approve sets allowance[msg.sender] (line 69); totalSupply read"
  claims: "7847812deac13911feee88fd95153816238e7cb994088786ec4a9929f1941805"
related: []
---

## What happens

RelayPool's permit recovers the signer with ecrecover and requires it to equal the owner. The code has no ERC-1271 selector, so a holder whose account takes real code loses permit. The holder's direct approve call still works. Total supply reads 41893999815720517417.

## Evidence

- [permit](https://etherscan.io/address/0x19426e122e0988e1f6ad246af9b6553492c6d446#code) recovers with ecrecover and requires the recovered address to equal the owner.
- [approve](https://etherscan.io/address/0x19426e122e0988e1f6ad246af9b6553492c6d446#code) sets the caller's allowance directly.

## Reviewer notes

### Mechanism

permit-hdr and permit show the permit function; recover shows ecrecover in it; the deadline check reads the deadline guard; approve and approve-act show the direct approve; no1271 shows the selector is absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: the ERC-1271 selector is absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

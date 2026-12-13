---
id: emt-eb7a9ad5-signed-shortcut-lost
format: 2
title: EMT permit and delegateBySig stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account moves to real code loses them, and approve and delegate stay open to
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  name: EMT
  code: verified
  code_url: https://etherscan.io/address/0xeb7a9ad524ca0bcad732e971339990d112c2002c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2150
impact: liveness
action: Tell EMT holders whose accounts will take real code to call approve and delegate directly; permit and delegateBySig
  stop for them.
evidence_level: source
checks:
- id: name
  call: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  fn: name()(string)
  is: EarthMeta
  says: the token's name is EarthMeta
  for:
  - what
- id: symbol
  call: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  fn: symbol()(string)
  is: EMT
  says: the token's symbol is EMT
  for:
  - what
- id: permit-recover
  source: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  line: 60
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's own allowance for the spender
  for:
  - evidence-1
  - what
  - whose
- id: deleg-recover
  source: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  file: npm/@openzeppelin/contracts@5.6.1/governance/utils/Votes.sol
  line: 155
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the delegator with ECDSA
  for:
  - action
  - evidence-2
  - what
  - whose
- id: deleg-apply
  source: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  file: npm/@openzeppelin/contracts@5.6.1/governance/utils/Votes.sol
  line: 162
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: approve
  source: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  file: npm/@openzeppelin/contracts@5.6.1/governance/utils/Votes.sol
  lines:
  - 136
  - 138
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a plain address can call approve directly at the block
  for:
  - justification
  - what
- id: delegate-call
  call: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  data: '0x5c19a95c0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can call delegate directly at the block without a revert
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xeb7a9ad524ca0bcad732e971339990d112c2002c'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-eb7a9ad5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EMT, an immutable OpenZeppelin 5.6.1 ERC20Permit/ERC20Votes token (verified): permit and delegateBySig
    check signatures with ECDSA only (no 0x1626ba7e or 0x20c13b0b in the runtime), with all gas to ecrecover; approve
    and delegate act for the caller with no signature. Re-rated LOW to INFORMATIONAL, PQ-19: only holders whose
    accounts take real code lose the signed shortcuts. No proxy, admin or owner; holds nothing; whose: users. Refuter
    agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok; claims match the source or bytecode and node reads; replays, where cited, from the study record"
  claims: "71d264ab9a494c4abed0b0f37b506893f42840c9dad738de0a91770d66e53d1a"
related: []
---

## What happens

The EarthMeta token lets a holder approve a spender with a signed permit and delegate its votes with delegateBySig, both checked with ECDSA. A holder whose account takes real code can no longer use them; an EIP-7702 delegation keeps working, and approve and delegate by a direct call still work.

## Evidence

- [permit](https://etherscan.io/address/0xeb7a9ad524ca0bcad732e971339990d112c2002c#code) recovers the signer with ECDSA and requires it to be the owner before it sets the allowance.
- [delegateBySig](https://etherscan.io/address/0xeb7a9ad524ca0bcad732e971339990d112c2002c#code) delegates the votes of the ECDSA-recovered signer; delegate does the same for the caller.

## Reviewer notes

### Mechanism

EMT (EMT.sol) is a fixed-supply ERC20 with OpenZeppelin 5.6.1 ERC20Permit and ERC20Votes, no owner and no upgrade path. permit (ERC20Permit.sol, lines 42-65) recovers the signer of the EIP-712 permit with ECDSA.recover (ecrecover, ECDSA.sol line 190) and reverts unless it equals owner, then calls _approve. delegateBySig (Votes.sol, lines 144-163) recovers the signer, consumes its nonce and delegates the signer's votes. Under EIP-8151 an account with real code recovers nothing, so ECDSA.recover reverts and neither path accepts that holder's signature. approve (ERC20.sol, lines 120-124) and delegate (Votes.sol, lines 136-139) act for msg.sender with no signature, so the holder keeps both rights.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has neither the ERC-1271 selector 0x1626ba7e nor the legacy 0x20c13b0b.
- Ruled out: a rated issue: no gas amount is fixed for the recovery, and no signature another party holds is re-checked later; a permit or delegation acts at once.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

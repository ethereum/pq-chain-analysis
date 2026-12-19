---
id: wrappedgovlst-33e4a7d1-signed-shortcut-lost
format: 2
title: Wrapped stOBOL holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit, a signed approval, stops for holders whose accounts take real code; approve by direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33e4a7d15de9923c680542cb10d76ea4868123fc'
  name: WrappedGovLst
  code: verified
  code_url: https://etherscan.io/address/0x33e4a7d15de9923c680542cb10d76ea4868123fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x42d201cc4d9c1e31c032397f54cace2f48c1fa72'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x33e4a7d15de9923c680542cb10d76ea4868123fc'
  fn: name()(string)
  is: Wrapped Staked Obol
  says: the token's name is Wrapped Staked Obol
  for:
  - what
- id: recover
  source: '0x33e4a7d15de9923c680542cb10d76ea4868123fc'
  file: lib/staker/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the holder, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0x33e4a7d15de9923c680542cb10d76ea4868123fc'
  file: lib/staker/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 44
  - 54
  has: if (block.timestamp > deadline) {
  says: the only condition permit checks before the signature is its deadline
  for:
  - evidence-1
  - what
- id: approve
  source: '0x33e4a7d15de9923c680542cb10d76ea4868123fc'
  file: lib/staker/lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 132
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve lets the holder set an allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unwrap
  source: '0x33e4a7d15de9923c680542cb10d76ea4868123fc'
  file: lib/stGOV/src/WrappedGovLst.sol
  lines:
  - 234
  - 242
  has: FIXED_LST.transfer(msg.sender, _wrappedAmount);
  says: unwrapToFixed burns the caller's wrapped tokens and sends it the same amount of fixed stOBOL
  for:
  - what
- id: backing
  call: '0x6590cbbccbe6b83ef3774ef1904d86a7b02c2fcc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33e4a7d15de9923c680542cb10d76ea4868123fc'
  is: '21716280837782033045924'
  says: the wrapper holds 21,716.28 fixed stOBOL
  for:
  - what
- id: supply
  call: '0x33e4a7d15de9923c680542cb10d76ea4868123fc'
  fn: totalSupply()(uint256)
  is: '21715280837782033045916'
  says: holders hold 21,715.28 wrapped tokens
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33e4a7d1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; whose
    empty at usd 0; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "eefad3bdbf294e75a429b878704b21bdf7e5498272f3a0a033f2513c3428d7d0"
related: []
---

## What happens

This token wraps staked OBOL, backed one to one by fixed stOBOL that holders unwrap. Its permit is live, with no pause, and accepts a signed approval only when ECDSA recovers the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x33e4a7d15de9923c680542cb10d76ea4868123fc#code) recovers the signer with ECDSA and requires it to equal the holder before it sets the allowance.
- [approve](https://etherscan.io/address/0x33e4a7d15de9923c680542cb10d76ea4868123fc#code) sets the same allowance when the holder calls it directly.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67) checks only the deadline, builds the EIP-712 hash with the holder's nonce, recovers the signer with ECDSA.recover and reverts unless it equals the holder, then calls _approve. There is no ERC-1271 branch. approve (ERC20.sol, line 132) sets the same allowance for msg.sender. WrappedGovLst adds no pause; its owner functions are setDelegatee and the Ownable ownership functions, none of which touch permit. The wrapper holds fixed stOBOL that unwrapToFixed sends back to holders as it burns their wrapped tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 44-67).
- Ruled out: a pause or kill switch on permit: WrappedGovLst and ERC20Permit have none; permit checks only the deadline (lines 52-54).
- Ruled out: a rated issue that breaks with nobody migrating: the recovery uses OpenZeppelin ECDSA.recover, which forwards all gas, and the dossier lists no replays.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

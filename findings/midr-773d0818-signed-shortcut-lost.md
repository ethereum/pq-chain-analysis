---
id: midr-773d0818-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x773d08183b710d1c0c2fbd84555346d699cfcb14'
  name: MIDR
  code: verified
  code_url: https://etherscan.io/address/0x26851f87e950c9ffaefc8678eae5ea2ee530f984#code
  proxy_of: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7b9c7b4f6e9540ded803a092b92129276ea25712'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders by a direct approve call before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 658
  has: contract MIDR is
  says: the contract declaration
  for:
  - name
- id: permit
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  lines:
  - 1141
  - 1183
  has: function permit(
  says: the whole permit function
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 1155
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 1179
  has: recoveredAddress == owner
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 1181
  has: _approve(recoveredAddress, spender, value);
  says: permit approves the spender
  for:
  - justification
  - what
- id: approve
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 860
  has: function approve(address spender, uint256 amount)
  says: the direct approve function
  for:
  - action
  - justification
  - what
- id: approveact
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 867
  has: _approve(_msgSender(), spender, amount);
  says: approve approves for the caller
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - justification
  - what
- id: paused
  call: '0x773d08183b710d1c0c2fbd84555346d699cfcb14'
  fn: paused()(bool)
  is: false
  says: paused reads false
  for:
  - action
  - what
- id: supply
  call: '0x773d08183b710d1c0c2fbd84555346d699cfcb14'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: gp
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 862
  has: whenNotPaused
  says: approve carries the whenNotPaused modifier
  for:
  - action
  - what
- id: gb1
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 863
  has: notBlacklisted(_msgSender())
  says: approve carries notBlacklisted for the caller
  for:
  - action
  - what
- id: gb2
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 864
  has: notBlacklisted(spender)
  says: approve carries notBlacklisted for the spender
  for:
  - action
  - what
- id: mp
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  lines:
  - 465
  - 468
  has: 'require(!paused(), "Pausable: paused");'
  says: the whenNotPaused modifier reverts while paused
  for:
  - what
- id: mb
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  lines:
  - 614
  - 619
  has: '!blacklisted[_account]'
  says: the notBlacklisted modifier reverts for a blacklisted account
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
- who: r-0x773d0818, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit; the direct approve
    call still works.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover (1155), requires recoveredAddress == owner (1179), approves (1181); no 1626ba7e selector; approve revert words backed by header and body checks; paused() false."
  claims: "60831a6ed3221a91f06b353ee83fdbdf82a6efa1994eac24f0b80984fcbee6d5"
related: []
---

## What happens

Its permit recovers the signer with ecrecover, requires it to equal the owner and approves the spender. Its code has no ERC-1271 selector. The holder's direct approve call reverts while paused or for a blacklisted holder or spender; paused reads false. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x26851f87e950c9ffaefc8678eae5ea2ee530f984#code) recovers the signer with ecrecover and compares it with the owner.

## Reviewer notes

### Mechanism

permit (permit) recovers with ecrecover (ecrecover), requires the result to equal the owner (cmp) and approves the spender (act). approve (approve, approveact) is the direct twin, with modifiers gp, gb1, gb2; paused reads false (paused); no1271 shows no 1626ba7e selector. Modifier bodies: mp, mb.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the whole permit body (permit) holds none, and the selector is absent (no1271).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

---
id: midr-f31e6624-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the holder's direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf31e6624a0271f0c675c72ea52ebe7d50c624d3b'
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
action: 'Holders who plan to move their account to real code: use approve instead of permit signatures, then migrate.'
evidence_level: source
checks:
- id: name
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 658
  has: contract MIDR is IERC20
  says: the contract declaration
  for:
  - name
- id: impl
  storage: '0xf31e6624a0271f0c675c72ea52ebe7d50c624d3b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000026851f87e950c9ffaefc8678eae5ea2ee530f984'
  says: the EIP-1967 implementation slot holds this implementation address
  for:
  - proxy_of
- id: permit
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  lines:
  - 1141
  - 1185
  has: function permit(
  says: the whole permit body recovers with ecrecover(
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 1155
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 1179
  has: recoveredAddress == owner
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - what
- id: act
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 1181
  has: _approve(recoveredAddress, spender, value);
  says: permit approves for the recovered address
  for:
  - what
- id: deadline
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 1150
  has: require(deadline >= block.timestamp
  says: permit requires an unexpired deadline
  for:
  - what
- id: approve
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 860
  has: function approve(address spender, uint256 amount)
  says: approve header
  for:
  - action
  - justification
  - what
- id: approveact
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 867
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance
  for:
  - action
  - justification
  - what
- id: noerc1271
  selector: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's runtime code holds no isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xf31e6624a0271f0c675c72ea52ebe7d50c624d3b'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0 through this address
  for:
  - notes
- id: approveguard
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  lines:
  - 860
  - 866
  has: whenNotPaused
  says: approve header carries whenNotPaused and notBlacklisted modifiers
  for:
  - what
- id: paused
  call: '0xf31e6624a0271f0c675c72ea52ebe7d50c624d3b'
  fn: paused()(bool)
  is: 'false'
  says: paused() reads false
  for:
  - what
- id: blhdr
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 863
  has: notBlacklisted(_msgSender())
  says: approve header carries notBlacklisted for the caller
  for:
  - what
- id: blhdr2
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 864
  has: notBlacklisted(spender)
  says: approve header carries notBlacklisted for the spender
  for:
  - what
- id: pausemod
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  line: 466
  has: 'require(!paused(), "Pausable: paused");'
  says: whenNotPaused reverts while paused
  for:
  - what
- id: blmod
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  lines:
  - 615
  - 618
  has: '!blacklisted[_account]'
  says: notBlacklisted reverts for a blacklisted account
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
- who: r-0xf31e6624, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit; the holder''s direct
    approve call still works.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (1155), requires recovered==owner (1179), no isValidSignature selector; approve header carries whenNotPaused/notBlacklisted, bodies (466, 615-618) revert; paused() false."
  claims: "3c80f99d43b8b42ce7afe5caf0d6d8432d2ce9b24f2b3b7bf01c86a780a45f95"
related: []
---

## What happens

permit sets an allowance only if ecrecover returns the owner, after a deadline check. An owner whose account takes real code is no longer recovered. The holder's direct approve sets an allowance, but reverts while paused or for a blacklisted holder or spender. paused() reads false.

## Evidence

- [permit](https://etherscan.io/address/0x26851f87e950c9ffaefc8678eae5ea2ee530f984#code) recovers the signer with ecrecover and compares it with the owner.

## Reviewer notes

### Mechanism

permit (checks permit, recover, cmp, act) recovers with ecrecover and sets the allowance for the recovered address; no isValidSignature selector (noerc1271). approve (checks approve, approveact) sets the caller's allowance. State read through the address: supply, paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch in permit: the permit check covers the whole body and noerc1271 reads no selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

---
id: yfcentraltoken-ff9f9210-signed-shortcut-lost
format: 2
title: YCTL holders whose accounts take real code lose delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed delegation, and only by moving its account to real code; delegate
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff9f9210c4aedaaa6221d591c364f4636921ca3b'
  name: YfcentralToken
  code: verified
  code_url: https://etherscan.io/address/0xff9f9210c4aedaaa6221d591c364f4636921ca3b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x73912a551f2a588652e0c2fc73d96f828e4d60cb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; calling delegate directly keeps
  working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xff9f9210c4aedaaa6221d591c364f4636921ca3b'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xff9f9210c4aedaaa6221d591c364f4636921ca3b'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
- id: dbs-body
  source: '0xff9f9210c4aedaaa6221d591c364f4636921ca3b'
  file: YfcentralToken.sol
  line: 867
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - evidence-1
  - what
- id: dbs-recover
  source: '0xff9f9210c4aedaaa6221d591c364f4636921ca3b'
  file: YfcentralToken.sol
  line: 903
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signatory
  for:
  - evidence-1
  - justification
  - what
- id: dbs-delegate
  source: '0xff9f9210c4aedaaa6221d591c364f4636921ca3b'
  file: YfcentralToken.sol
  line: 907
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates for the signatory
  for:
  - evidence-1
- id: delegate-body
  source: '0xff9f9210c4aedaaa6221d591c364f4636921ca3b'
  file: YfcentralToken.sol
  line: 854
  has: function delegate(address delegatee) external {
  says: delegate is a direct call
  for:
  - action
  - evidence-2
  - what
- id: delegate-owner
  source: '0xff9f9210c4aedaaa6221d591c364f4636921ca3b'
  file: YfcentralToken.sol
  line: 855
  has: return _delegate(msg.sender, delegatee);
  says: delegate acts for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xff9f9210c4aedaaa6221d591c364f4636921ca3b'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply at this address
  for:
  - notes
- id: symbol
  call: '0xff9f9210c4aedaaa6221d591c364f4636921ca3b'
  fn: symbol()(string)
  is: YCTL
  says: the symbol is YCTL
  for:
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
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
- who: r-ff9f9210, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YfcentralToken (YFCentral.finance, YCTL), used at its own address: delegateBySig (YfcentralToken.sol
    867) recovers the signatory with ecrecover (903) and delegates for the signatory (907); delegate (854) delegates
    for msg.sender (855), so a holder whose account takes real code loses only the signed delegation. No ERC-1271
    selector in the runtime code; not a proxy; totalSupply is 0 at block 26438999, and an idle address is filed
    like any other. INFORMATIONAL PQ-19 notice, not LOW. Draft written by the reader from the verified source; the
    refuter agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (YfcentralToken.sol 867) recovers the signatory with ecrecover (903) and delegates for the signatory (907); delegate (854) delegates for msg.sender (855), so a holder with real code loses only delegateBySig"
  claims: "056a23db480bdf29822a045c6df72b0eda82b63528c72d288860db0b635fa2e5"
related: []
---

## What happens

YFCentral.finance (YCTL) lets a holder set a delegate by delegateBySig, an ECDSA-signed delegation, or by calling delegate directly. A holder whose account takes real code loses delegateBySig, but can still call delegate; an EIP-7702 delegation keeps delegateBySig.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xff9f9210c4aedaaa6221d591c364f4636921ca3b#code) recovers the signatory with ecrecover and delegates that signatory's votes; the code never asks the holder's account.
- [delegate](https://etherscan.io/address/0xff9f9210c4aedaaa6221d591c364f4636921ca3b#code) delegates the caller's own votes, with no signature.

## Reviewer notes

### Mechanism

delegateBySig (YfcentralToken.sol, line 867) recovers the signatory with ecrecover (903), requires it to be nonzero (904) and checks its nonce (905), then delegates for the signatory (907). delegate (854) delegates for msg.sender (855). Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its delegateBySig is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: a proxy: the dossier finds no proxy and no DELEGATECALL; totalSupply is 0 at this address, and an idle address is filed like any other.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

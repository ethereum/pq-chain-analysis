---
id: bostoken-9705046d-signed-shortcut-lost
format: 2
title: BOS holders moving to real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder whose account takes real code; approve and delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9705046d26e92e42d42066067141e5b5569f9ff8'
  name: BosToken
  code: verified
  code_url: https://etherscan.io/address/0x9705046d26e92e42d42066067141e5b5569f9ff8#code
  copies: 2
  family: c49e1904a978bdf9bee40d985aeef57f
  upgradeable: 'no'
  admin: '0xa643e6aae94482a9ac5b513d2d3e238fc9fb93f0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders who move their accounts to real code to use approve and delegate directly; a permit is checked
  when used.
evidence_level: source
checks:
- id: symbol
  source: '0x9705046d26e92e42d42066067141e5b5569f9ff8'
  file: BosToken.sol
  line: 188
  has: string public constant symbol = "BOS";
  says: the token's symbol is BOS
  for:
  - what
- id: permit-recover
  source: '0x9705046d26e92e42d42066067141e5b5569f9ff8'
  file: BosToken.sol
  lines:
  - 308
  - 312
  has: address signatory = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover in the call that uses the signature
  for:
  - action
  - evidence-1
  - what
- id: permit-owner
  source: '0x9705046d26e92e42d42066067141e5b5569f9ff8'
  file: BosToken.sol
  line: 314
  has: 'require(signatory == owner, "Bos::permit: unauthorized");'
  says: permit requires the recovered signer to be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: dbs-recover
  source: '0x9705046d26e92e42d42066067141e5b5569f9ff8'
  file: BosToken.sol
  lines:
  - 384
  - 388
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates the votes of the recovered signer
  for:
  - what
- id: approve-direct
  source: '0x9705046d26e92e42d42066067141e5b5569f9ff8'
  file: BosToken.sol
  line: 292
  has: allowances[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  source: '0x9705046d26e92e42d42066067141e5b5569f9ff8'
  file: BosToken.sol
  line: 368
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-ctor
  source: '0x9705046d26e92e42d42066067141e5b5569f9ff8'
  file: BosToken.sol
  line: 134
  has: _owner = msgSender;
  says: the owner is set in the constructor, not by an initializer
  for:
  - notes
- id: supply
  call: '0x9705046d26e92e42d42066067141e5b5569f9ff8'
  fn: totalSupply()(uint256)
  is: '80761949107142857142857130'
  says: about 80.76 million BOS are in circulation at the block
  for:
  - what
- id: no-1271
  bytecode: '0x9705046d26e92e42d42066067141e5b5569f9ff8'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: permit-open
  source: '0x9705046d26e92e42d42066067141e5b5569f9ff8'
  file: BosToken.sol
  line: 308
  has: function permit(address owner, address spender, uint256 amount, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) external {
  says: 'permit has no modifier: no pause, role or phase guards it'
  for:
  - what
- id: dbs-open
  source: '0x9705046d26e92e42d42066067141e5b5569f9ff8'
  file: BosToken.sol
  line: 380
  has: function delegateBySig(address delegatee, uint256 nonce, uint256 expiry, uint8 v, bytes32 r, bytes32 s) external
    {
  says: 'delegateBySig has no modifier: no pause, role or phase guards it'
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
- who: r-9705046d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): BosToken''s permit and delegateBySig check
    ECDSA only; approve and delegate do the same directly. Live: no modifier or pause, with about 80.76 million
    BOS. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (BosToken.sol:308-320) and delegateBySig (380-389) recover by ecrecover with no modifier; approve (290-296) and delegate (367-369) do the same acts for msg.sender; no 1271; no other card"
  claims: "8fae8474342f652e13a5ff8fb81697e30953dbf6f1ffa9f5d3a6829541b35f8c"
related: []
---

## What happens

The BOS token lets a holder approve a spender or delegate votes by an ECDSA signature, or by a direct call. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working. About 80.8 million BOS circulate, and no pause guards either signed path.

## Evidence

- [permit](https://etherscan.io/address/0x9705046d26e92e42d42066067141e5b5569f9ff8#code) recovers the signer with ecrecover and requires it to equal the holder named in the call.
- [approve and delegate](https://etherscan.io/address/0x9705046d26e92e42d42066067141e5b5569f9ff8#code) do the same acts for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 308-320) recovers the signer with ecrecover (312), requires it non-zero and equal to the owner argument (313-314) and the deadline unpassed, then sets the allowance (317). delegateBySig (380-389) recovers the signer (384), checks its nonce and expiry and delegates its votes (388). approve (290-296) and delegate (367-369) do the same for msg.sender. Neither path has a pause, flag or phase; the only guards are the deadline or expiry, the nonce and the signer match.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: permit and delegateBySig call ecrecover directly and the runtime code has no isValidSignature selector.
- Ruled out: a proxy or implementation: the owner is set in the constructor (line 134) and the study's tables list no proxy or delegate running this code.
- Ruled out: PQ-17 or PQ-16: the recovered address is compared with the holder named in the call, and the holder keeps approve and delegate.
- Ruled out: a pause or phase on the signed paths: permit (308) and delegateBySig (380) carry no modifier; their only guards are the deadline or expiry, the nonce and the signer match.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

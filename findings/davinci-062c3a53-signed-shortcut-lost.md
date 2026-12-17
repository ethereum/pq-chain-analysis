---
id: davinci-062c3a53-signed-shortcut-lost
format: 2
title: DaVinci holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder only after it moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x062c3a53c533d1b4533d5bcd7fcfb452fc8e8fc7'
  name: DaVinci
  project: davinci
  code: verified
  code_url: https://etherscan.io/address/0x062c3a53c533d1b4533d5bcd7fcfb452fc8e8fc7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x88888df6731163ab2e306e9f759a5963bfc5201a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve spenders with approve or erc20Approve, not permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0x062c3a53c533d1b4533d5bcd7fcfb452fc8e8fc7'
  file: contracts/404Stuff/ERC404.sol
  line: 417
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the Permit digest with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x062c3a53c533d1b4533d5bcd7fcfb452fc8e8fc7'
  file: contracts/404Stuff/ERC404.sol
  lines:
  - 441
  - 445
  has: recoveredAddress != owner_
  says: the recovered address must equal the holder named in the call, whose allowance is then set
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x062c3a53c533d1b4533d5bcd7fcfb452fc8e8fc7'
  file: contracts/404Stuff/ERC404.sol
  lines:
  - 210
  - 220
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x062c3a53c533d1b4533d5bcd7fcfb452fc8e8fc7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - action
  - what
- id: trading
  call: '0x062c3a53c533d1b4533d5bcd7fcfb452fc8e8fc7'
  fn: tradingStarted()(bool)
  args: []
  is: true
  says: trading is open at the block
  for:
  - what
- id: team
  source: '0x062c3a53c533d1b4533d5bcd7fcfb452fc8e8fc7'
  file: contracts/404Stuff/DaVinci.sol
  line: 8
  has: https://davinci.wtf
  says: the verified source names the DaVinci project's site
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-062c3a53, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DaVinci (ERC404): permit accepts only an ECDSA signature recovering to the named holder, with no
    ERC-1271 path, beside direct erc20Approve and approve covering every value permit can set: PQ-19, INFORMATIONAL.
    Trading open at the block; not upgradeable. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover == owner_ with no 1271 path (ERC404.sol:417-445, selector absent); erc20Approve sets allowance[msg.sender] directly (210-220); tradingStarted true"
  claims: "e4b2be20e86c98af3c44996827557c8b139564dd25f7db7a764971f1d9c88adc"
related: []
---

## What happens

DaVinci, an ERC-404 token whose trading is open, sets a holder's ERC-20 allowance through permit when an ECDSA signature recovers to that holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and a direct approve call still sets the allowance.

## Evidence

- [permit](https://etherscan.io/address/0x062c3a53c533d1b4533d5bcd7fcfb452fc8e8fc7#code) recovers the signer with ecrecover and requires it to equal the holder named in the call.
- [erc20Approve](https://etherscan.io/address/0x062c3a53c533d1b4533d5bcd7fcfb452fc8e8fc7#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC404, lines 393-450) checks the deadline, refuses values in the ERC-721 id range and a zero spender, then recovers the EIP-712 Permit digest with ecrecover (line 417), requires the result to be non-zero and equal to owner_ (line 441), and writes allowance[recoveredAddress][spender_] (line 445). There is no ERC-1271 branch and the runtime code has no isValidSignature selector. erc20Approve (lines 210-226) writes allowance[msg.sender][spender_] directly, and approve routes values outside the ERC-721 id range to it. Approvals pass no trading guard; transfers check tradingStarted, which is true at the block. The contract is not a proxy and has no upgrade function, so only holders can act: by approving directly instead of signing a permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 417-445) and the isValidSignature(bytes32,bytes) selector is absent from the runtime code.
- Ruled out: a break with nobody migrating: permit forwards all gas to the precompile, no fixed gas amount appears in the recovery.
- Ruled out: a dormant token: tradingStarted() is true and erc20TotalSupply() is 8,888 tokens at the block; the 90-day call count is 0, so whether anyone uses permit now is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

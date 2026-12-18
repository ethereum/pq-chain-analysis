---
id: equity-37b50b2d-signed-shortcut-lost
format: 2
title: AFPS holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed way by moving its account to real code; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37b50b2df2efed431ff5b599a23944824d4c26b6'
  name: Equity
  code: verified
  code_url: https://etherscan.io/address/0x37b50b2df2efed431ff5b599a23944824d4c26b6#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell AFPS holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x37b50b2df2efed431ff5b599a23944824d4c26b6'
  file: ERC20PermitLight.sol
  line: 20
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x37b50b2df2efed431ff5b599a23944824d4c26b6'
  file: ERC20PermitLight.sol
  line: 25
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x37b50b2df2efed431ff5b599a23944824d4c26b6'
  file: ERC20PermitLight.sol
  line: 48
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x37b50b2df2efed431ff5b599a23944824d4c26b6'
  file: ERC20.sol
  lines:
  - 104
  - 105
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x37b50b2df2efed431ff5b599a23944824d4c26b6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: name
  call: '0x37b50b2df2efed431ff5b599a23944824d4c26b6'
  fn: name()(string)
  is: Arbi Franken Pool Share
  says: the token is named Arbi Franken Pool Share
  for:
  - what
- id: reserve
  call: '0xc8a800f684ed0e1085bb169e920b5539c6f84c45'
  fn: reserve()(address)
  is: '0x37b50B2df2EfEd431Ff5b599a23944824d4C26b6'
  says: the ACHF token names this address as its reserve
  for:
  - what
- id: supply
  call: '0x37b50b2df2efed431ff5b599a23944824d4c26b6'
  fn: totalSupply()(uint256)
  is: '0'
  says: no AFPS share exists at the block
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
- who: r-37b50b2d1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Arbi Franken Pool Share (AFPS), the reserve of ACHF: permit is ecrecover only, approve stays open:
    PQ-19 INFORMATIONAL notice. No AFPS at the block, but invest() can mint it. Refuter agreed. No correction by
    the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers by ecrecover and requires owner (ERC20PermitLight.sol:25,48), approve is the direct twin (ERC20.sol:104); totalSupply 0 states the path dormant until invest"
  claims: "eefd46cc77db10202fd259968462d324d0e7e5a4e5ab7f23b54cef0c35472638"
related: []
---

## What happens

The Arbi Franken Pool Share (AFPS) token, the reserve of the ACHF stablecoin, lets a holder approve a spender by ECDSA permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No AFPS exists at this block.

## Evidence

- [permit](https://etherscan.io/address/0x37b50b2df2efed431ff5b599a23944824d4c26b6#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x37b50b2df2efed431ff5b599a23944824d4c26b6#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitLight.sol, line 20) builds an EIP-712 digest and recovers the signer with ecrecover on line 25; line 48 requires the recovered address to equal owner before _approve. approve (ERC20.sol, line 104) sets the caller's own allowance. No ERC-1271 selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder's permit is refused; a delegated account still recovers. The address is the reserve that ArbiFranken 0xc8a800f6 created in its constructor (ArbiFranken.sol line 67) and still names in reserve(). totalSupply is 0 at the block: shares are minted by invest(), which takes at least 1000 ACHF of equity, so permit has no holder today but opens to anyone who invests.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the isValidSignature(bytes32,bytes) selector is absent from the code.
- Ruled out: another signed function: ecrecover appears once in the verified sources, in permit; delegateVoteTo acts on msg.sender.
- Ruled out: an unused implementation: ArbiFranken's reserve() returns this address, and the study's run table lists no proxy or delegate-caller for it.
- Ruled out: a rated issue that breaks by itself: permit forwards all gas to the recovery and no replay exists for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

---
id: harambe-d0185951-signed-shortcut-lost
format: 2
title: HARAMBE holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  name: harambe
  code: verified
  code_url: https://etherscan.io/address/0xd0185951d8e38867975257ead6fc658b01f7def8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x46269e7486f899d033c50bc6d3094e1b969729b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  fn: symbol()(string)
  is: HARAMBE
  says: the token's symbol is HARAMBE
  for:
  - what
- id: supply
  call: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000
  says: the token's full supply of 1,000,000 tokens exists at this address
  for:
  - what
- id: trading
  call: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  fn: tradingStarted()(bool)
  is: true
  says: trading is on at the block, so the token is not dormant
  for:
  - what
- id: self-code
  code: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  is: contract
  bytes: 12263
  says: the address holds its own contract code (not empty, not an EIP-7702 delegation)
  for:
  - notes
- id: permit-fn
  selector: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  file: ERC404.sol
  line: 393
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  file: ERC404.sol
  line: 417
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  file: ERC404.sol
  line: 441
  has: recoveredAddress == address(0) || recoveredAddress != owner_
  says: the recovered address must be the holder named in the call; a zero recovery reverts
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  file: ERC404.sol
  line: 445
  has: allowance[recoveredAddress][spender_] = value_;
  says: permit sets that holder's allowance
  for:
  - notes
- id: approve-direct
  source: '0xd0185951d8e38867975257ead6fc658b01f7def8'
  file: ERC404.sol
  line: 220
  has: allowance[msg.sender][spender_] = value_;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d0185951, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HARAMBE, a live ERC404: its only signed path, ERC-2612 permit, recovers the holder with raw ecrecover
    (ERC404.sol 417, 441-445) beside a direct approve; no ERC-1271 branch. Trading on, full 1M supply minted, contract
    holds nothing. PQ-19 migration notice, INFORMATIONAL, confirmed, no open questions. Refuter agreed (15 checks).'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card is clear, complete and factually correct."
  claims: "6033b979d323d4bb6a3af8e0f13ce396d41ca7e6808d5ec0a9993c855415b87e"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: all facts and checks re-ran clean on the node at the block, the pattern and rating match the rules, and no other card covers the same issue"
  claims: "6033b979d323d4bb6a3af8e0f13ce396d41ca7e6808d5ec0a9993c855415b87e"
related: []
---

## What happens

The HARAMBE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Trading is on and the full supply is minted.

## Evidence

- [permit](https://etherscan.io/address/0xd0185951d8e38867975257ead6fc658b01f7def8#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xd0185951d8e38867975257ead6fc658b01f7def8#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC404.sol, line 393) builds its EIP-712 digest and recovers the signer with ecrecover on line 417; the recovered address must equal the owner named in the call (line 441), which reverts otherwise, and the allowance is set for that holder (line 445). approve (line 178) acts for the caller: a value that is not a token id goes to erc20Approve, which sets the caller's own allowance (line 220) and needs no signature. Nothing in the code calls the holder's account: neither isValidSignature selector (final or legacy) is in the deployed code, and no other function in the verified source recovers a signature. Under EIP-8151 ecrecover returns no address for an account with real code, so that holder's permit reverts; an account holding an EIP-7702 delegation still recovers, and a direct approve keeps working for everyone.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the deployed code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: the verified source has one ecrecover, in permit (ERC404.sol line 417); no other function recovers a signature.
- Ruled out: an idle or retired copy: totalSupply() at this address is 1,000,000 tokens, trading is on, and the address holds its own contract code (not a delegation, not a proxy).
- Ruled out: a fixed gas amount for the recovery (the other rated root issue): permit calls the precompile the Solidity way, with all the gas left, and no replay of this row's transactions is on record.
- Ruled out: the guards of permit (deadline not passed, value not a token id, spender not zero) do not depend on who the holder is, and the trading gate guards transfers only, not permit or approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

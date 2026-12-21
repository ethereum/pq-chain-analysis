---
id: tokenmerchant-0000e768-signed-shortcut-lost
format: 2
title: USDC Merchant permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000e7680559c9e9e1693d9f1de451d20a4f0000'
  name: TokenMerchant
  code: verified
  code_url: https://etherscan.io/address/0x0000e7680559c9e9e1693d9f1de451d20a4f0000#code
  copies: 1
  upgradeable: 'no'
  admin: '0xde9863f2189debc218b62115e601c69613db1001'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code, and to call approve directly instead.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x0000e7680559c9e9e1693d9f1de451d20a4f0000'
  file: project/contracts/MerchantToken.sol
  lines:
  - 255
  - 256
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, ERC20InvalidSignature());
  says: these lines call ecrecover and require the recovered address to be non-zero and equal to owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x0000e7680559c9e9e1693d9f1de451d20a4f0000'
  file: project/contracts/MerchantToken.sol
  lines:
  - 249
  - 258
  has: require(deadline >= block.timestamp, ERC20Expired(deadline));
  says: lines 249-258 contain the deadline check require(deadline >= block.timestamp)
  for:
  - what
- id: approve
  source: '0x0000e7680559c9e9e1693d9f1de451d20a4f0000'
  file: project/contracts/MerchantToken.sol
  lines:
  - 203
  - 207
  has: _allowances[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-credit
  source: '0x0000e7680559c9e9e1693d9f1de451d20a4f0000'
  file: project/contracts/MerchantToken.sol
  lines:
  - 525
  - 540
  has: _underlying.safeTransferFrom(msg.sender, address(this), assets);
  says: deposit pulls the depositor's underlying and credits the receiver's balance
  for:
  - whose
- id: supply
  call: '0x0000e7680559c9e9e1693d9f1de451d20a4f0000'
  fn: totalSupply()(uint256)
  is: '13501'
  says: totalSupply returns 13501
  for:
  - whose
- id: asset
  call: '0x0000e7680559c9e9e1693d9f1de451d20a4f0000'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: asset returns the USDC token address
  for:
  - what
- id: no-pause
  selector: '0x0000e7680559c9e9e1693d9f1de451d20a4f0000'
  fn: pause()
  absent: true
  says: the runtime code has no pause() selector
  for:
  - what
- id: no-paused
  selector: '0x0000e7680559c9e9e1693d9f1de451d20a4f0000'
  fn: paused()
  absent: true
  says: the runtime code has no paused() selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0000e768, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''Permit is live'' rests only on no pause existing, while the card counts 0 transactions
    in 90 days; say ''Permit can still be called: nothing pauses it and it checks only the deadline and signature.'';
    check deadline: its says claims the deadline check comes before the signature check, which a source check of
    a text in lines 249-258 does not read (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: TokenMerchant permit is ECDSA-only, approve stays open. Refuter''s
    objections (live wording; a check''s says) were fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "019ea4ce13a11f1cf4febf7639179f67c7b64bb54b9a1d57e792dd5ccb26663d"
related: []
---

## What happens

This USDC vault token lets a holder set an allowance by an ECDSA-signed permit or by calling approve. Permit can still be called: nothing pauses it and it checks only the deadline and signature. A holder whose account takes real code loses permit and keeps approve; EIP-7702 delegations keep working.

## Evidence

- [permit](https://etherscan.io/address/0x0000e7680559c9e9e1693d9f1de451d20a4f0000#code) accepts only an ECDSA signature whose recovered address is the owner; approve needs none.

## Reviewer notes

### Mechanism

permit (MerchantToken.sol, lines 249-258) checks the deadline, builds the EIP-712 digest with the owner's nonce, calls ecrecover and requires the result to be non-zero and equal to owner, then sets the allowance. There is no ERC-1271 branch. approve (lines 203-207) sets the caller's own allowance with no signature, so the same act stays open by a direct call. The contract has no pause; the only guards on permit are the deadline and the signature. The owner at the block is 0xde9863f2189debc218b62115e601c69613db1001; admin is unset; sanctionsList is unset. The vault's underlying is USDC (0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48); deposits credit the receiver's balance (lines 525-540); totalSupply is 13,501 base units at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 249-258).
- Ruled out: a fixed gas amount: permit calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: depositWithPermit and depositWithAffiliateAndPermit call USDC's own permit inside try/catch and fall back to an existing allowance (lines 601-612); that signature is USDC's, not this contract's.
- Ruled out: a signature held and relied on later by another party: permit uses the signature in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

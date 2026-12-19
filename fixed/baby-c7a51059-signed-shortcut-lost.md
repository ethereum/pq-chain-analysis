---
id: baby-c7a51059-signed-shortcut-lost
format: 2
title: Baby SPX6900 permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop, for holders who move to real code; approve still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7a51059a51182c5346bdadc1fbfae5345b418a0'
  name: BABY
  code: verified
  code_url: https://etherscan.io/address/0xc7a51059a51182c5346bdadc1fbfae5345b418a0#code
  copies: 3
  family: 85fb0de190719c728de29ca3475bf335
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders with approve, not permit, from any holder account that moves to real code, the deployer's
  included.
evidence_level: source
checks:
- id: recover
  source: '0xc7a51059a51182c5346bdadc1fbfae5345b418a0'
  file: BABY.sol
  line: 143
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc7a51059a51182c5346bdadc1fbfae5345b418a0'
  file: BABY.sol
  lines:
  - 144
  - 146
  has: if (signer == address(0) || signer != owner) revert InvalidSignature();
  says: permit reverts on a zero recovery or one that is not the owner, and only then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc7a51059a51182c5346bdadc1fbfae5345b418a0'
  file: BABY.sol
  lines:
  - 104
  - 107
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply-fixed
  source: '0xc7a51059a51182c5346bdadc1fbfae5345b418a0'
  file: BABY.sol
  lines:
  - 71
  - 72
  has: _balances[msg.sender] = _totalSupply;
  says: the constructor gives the fixed supply to the deployer
  for:
  - what
  - whose
- id: token-name
  call: '0xc7a51059a51182c5346bdadc1fbfae5345b418a0'
  fn: name()(string)
  is: Baby SPX6900
  says: the token's name is Baby SPX6900
  for:
  - what
- id: token-symbol
  call: '0xc7a51059a51182c5346bdadc1fbfae5345b418a0'
  fn: symbol()(string)
  is: BABYSPX
  says: the token's symbol is BABYSPX
  for:
  - what
- id: supply
  call: '0xc7a51059a51182c5346bdadc1fbfae5345b418a0'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 tokens exist
  for:
  - what
  - whose
- id: mint-log
  logs: '0xc7a51059a51182c5346bdadc1fbfae5345b418a0'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000034e3b85db6ae8c505c94f1ad350f8d104d03f5de'
  from: 22939637
  to: 22939637
  count: 1
  has: 033b2e3c9fd0803ce8000000
  says: in its creation block 22,939,637 the token minted all 1,000,000,000 tokens to 0x34e3...f5de
  for:
  - what
- id: deployer-balance
  call: '0xc7a51059a51182c5346bdadc1fbfae5345b418a0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x34e3b85db6ae8c505c94f1ad350f8d104d03f5de'
  is: '1000000000000000000000000000'
  says: the deployer holds the whole supply
  for:
  - what
  - whose
- id: deployer-eoa
  code: '0x34e3b85db6ae8c505c94f1ad350f8d104d03f5de'
  is: empty
  says: the deployer is an account with no code
  for:
  - what
  - whose
- id: deployer-nonce-before
  nonce: '0x34e3b85db6ae8c505c94f1ad350f8d104d03f5de'
  at: 22966451
  is: 3
  says: the deployer had sent 3 transactions before block 22,966,452
  for:
  - what
- id: deployer-nonce-at
  nonce: '0x34e3b85db6ae8c505c94f1ad350f8d104d03f5de'
  at: 22966452
  is: 4
  says: its 4th transaction is in block 22,966,452
  for:
  - what
- id: deployer-nonce
  nonce: '0x34e3b85db6ae8c505c94f1ad350f8d104d03f5de'
  is: 4
  says: the deployer has sent nothing since block 22,966,452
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
- who: r-c7a51059, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BABY (Baby SPX6900, BABYSPX) at 0xc7a51059: plain ERC-20, not a proxy, no owner, no pause, no
    mint. permit calls ecrecover directly and reverts unless the result is nonzero and equals owner; there is no
    ERC-1271 branch. approve sets the same allowance by a direct call, so a holder whose account takes real code
    loses only permit (an EIP-7702 delegation keeps working). Nobody can change this. The contract was created at
    block 22,939,637 and minted the fixed 1e9 supply to deployer 0x34e3...f5de, an account with no code that still
    holds all of it at block 26,438,999 and has sent nothing since block 22,966,452. permit is live (deployer''s
    permit nonce is 0). Rated INFORMATIONAL PQ-19 signed-shortcut-lost, liveness; whose = operator. The refuter
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: BABY.sol:124-146 confirms live ECDSA-only permit; approve preserves the same act. Pinned checks establish supply, holder code and inactivity; no duplicate exists."
  claims: "967c169fe2745104a1671a686cee690ccc53f76bd8194ef5e298af7a0cb38de2"
related: []
---

## What happens

Baby SPX6900 (BABYSPX) lets holders approve spenders by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its deployer, a plain account idle since block 22,966,452, holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0xc7a51059a51182c5346bdadc1fbfae5345b418a0#code) calls ecrecover and reverts unless it returns the owner named in the call; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 124-147) checks the deadline, builds the EIP-712 digest with the owner's nonce, calls the ecrecover precompile directly (line 143) and reverts with InvalidSignature when the result is zero or differs from owner (line 144); only then does it set the allowance. There is no ERC-1271 branch. Under EIP-8151 ecrecover returns zero for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (lines 104-107) sets the same allowance for msg.sender with no signature, so the holder keeps the act by a direct call. The contract has no owner, no pause and no mint: the constructor gives the fixed supply of 1,000,000,000 tokens to the deployer (lines 71-72), and at the block the deployer, an account with no code, still holds all of it.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 124-147).
- Ruled out: a rated issue: ecrecover is called with all remaining gas and a permit is spent when submitted, so nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no pause or owner guard, so a holder with a key can still sign one.
- Ruled out: an unused implementation: the token is set up in its constructor and is not a proxy; its deployer holds the supply.
- Ruled out: users' money: the deployer's balance equals totalSupply at the block, so no other account holds the token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

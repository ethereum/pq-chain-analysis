---
id: coin-32e255ed-signed-shortcut-lost
format: 2
title: 'RAI-named token with no supply: permit stops for accounts with real code'
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32e255ed9e9f703563118ab5211ace4f80ce6279'
  name: Coin
  code: verified
  code_url: https://etherscan.io/address/0x32e255ed9e9f703563118ab5211ace4f80ce6279#code
  copies: 4
  family: 26c480eaa8d38285b73c997634aace85
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell any future holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: source
checks:
- id: supply
  call: '0x32e255ed9e9f703563118ab5211ace4f80ce6279'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at this block
  for:
  - action
  - evidence-3
  - what
- id: name
  call: '0x32e255ed9e9f703563118ab5211ace4f80ce6279'
  fn: name()(string)
  is: Rai Reflex Index
  says: the token's name on chain is Rai Reflex Index
  for:
  - what
- id: symbol
  call: '0x32e255ed9e9f703563118ab5211ace4f80ce6279'
  fn: symbol()(string)
  is: RAI
  says: the token's symbol on chain is RAI
  for:
  - what
- id: permit-fn
  selector: '0x32e255ed9e9f703563118ab5211ace4f80ce6279'
  fn: permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)
  says: the code has the DAI-style permit function
  for:
  - what
- id: approve-fn
  selector: '0x32e255ed9e9f703563118ab5211ace4f80ce6279'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: no-1271
  bytecode: '0x32e255ed9e9f703563118ab5211ace4f80ce6279'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x32e255ed9e9f703563118ab5211ace4f80ce6279'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x32e255ed9e9f703563118ab5211ace4f80ce6279'
  file: Coin.sol
  line: 138
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x32e255ed9e9f703563118ab5211ace4f80ce6279'
  file: Coin.sol
  line: 162
  has: require(holder == ecrecover(digest, v, r, s), "Coin/invalid-permit");
  says: permit requires the address recovered with ECDSA to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x32e255ed9e9f703563118ab5211ace4f80ce6279'
  file: Coin.sol
  lines:
  - 120
  - 121
  has: allowance[msg.sender][usr] = amount;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32e255ed, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x32e255ed runs the RAI Coin code (verified): permit accepts only holder == ecrecover (line 162),
    with no ERC-1271 path, so a holder whose account takes real code loses permit; approve (lines 120-121) stays
    open. Supply is 0 and nothing called it in 90 days. PQ-19, INFORMATIONAL (re-rated from LOW), candidate: which
    accounts can still mint needs the authorization logs; if none, it may be a retired copy. Refuter agrees; no
    corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit needs holder==ecrecover with no 1271 path (Coin.sol:162, selectors absent) beside direct approve (Coin.sol:120); node confirms supply 0, name RAI at block \u2014 PQ-19 fits"
  claims: "73946a47603b87fff123d54c5dd52f953c8831708bcd0d68eb4ff4c00c573365"
related: []
---

## What happens

This token, named Rai Reflex Index (RAI), has no supply at this block: nobody holds any. A holder can approve a spender with an ECDSA-signed permit or with a direct approve call. An account that takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x32e255ed9e9f703563118ab5211ace4f80ce6279#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x32e255ed9e9f703563118ab5211ace4f80ce6279#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0x32e255ed9e9f703563118ab5211ace4f80ce6279#readContract) is zero at this block.

## Reviewer notes

### Mechanism

permit (Coin.sol, lines 138-168) builds an EIP-712 digest and requires the holder to equal ecrecover(digest, v, r, s) (line 162) before it sets the allowance to all or nothing. approve (lines 120-124) sets the caller's own allowance with no signature. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The address runs the same code as the RAI token at 0x03ab458634910aad20ef5f1c8ee96f1d6ac54919 but its own totalSupply is 0 at the block (also 0 at blocks 12,000,000 to 26,000,000 sampled); minting is open only to authorized accounts (mint, line 105).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code and permit has no such branch (lines 138-168).
- Ruled out: a rated issue from the family's replay (0xb2ca86ce...a511): that transaction calls 0xbee162fa5ae892be74f3f3e01c23da89adbccccc and its recovered signer belongs to the RAI token at 0x03ab458634910aad20ef5f1c8ee96f1d6ac54919, not to this address; it is not cited here.
- Ruled out: a fixed gas amount: permit calls ecrecover in Solidity 0.6.7 with all remaining gas (line 162).
- Ruled out: this card standing for the in-use copy: the RAI token at 0x03ab458634910aad20ef5f1c8ee96f1d6ac54919 runs the same code with its own supply and is its own row.

### Questions

- Which accounts hold authorizedAccounts = 1 at this address at block 26,438,999 (AddAuthorization/RemoveAuthorization logs)? If none remains, nothing can ever be minted and the address may be a retired copy that is not affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

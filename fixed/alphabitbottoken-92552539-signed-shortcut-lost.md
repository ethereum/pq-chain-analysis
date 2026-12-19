---
id: alphabitbottoken-92552539-signed-shortcut-lost
format: 2
title: Token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses permit and keeps approve; nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9255253930a271704ec8fd987ce103146a85e73a'
  name: AlphaBitBotToken
  code: verified
  code_url: https://etherscan.io/address/0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f#code
  proxy_of: '0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f'
  copies: 3
  family: 153ed4d498f5fb6f55bb748a342aa9e8
  upgradeable: 'yes'
  admin: '0x2346378fb52589561bcae995c82ae167884dd464'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders who move their accounts to real code to call approve directly; permit stops working for them.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x9255253930a271704ec8fd987ce103146a85e73a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b583edb12253c6c6bbe6630b2edba0259a1a5b1f'
  says: the proxy runs the AlphaBitBotToken code at 0xb583edb1
  for:
  - evidence-3
  - what
- id: permit-ecdsa
  source: '0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f'
  file: AlphaBitBotToken.sol
  lines:
  - 2774
  - 2776
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f'
  file: AlphaBitBotToken.sol
  lines:
  - 2757
  - 2780
  has: ) public virtual {
  says: permit has no modifier; its only guards are the deadline, the owner's nonce and the signature, then _approve
  for:
  - what
- id: ecrecover-all-gas
  source: '0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f'
  file: AlphaBitBotToken.sol
  line: 2674
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call with no fixed gas
  for:
  - notes
- id: approve-internal
  source: '0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f'
  file: AlphaBitBotToken.sol
  lines:
  - 1254
  - 1266
  has: $._allowances[owner][spender] = value;
  says: _approve only rejects zero addresses and writes the allowance; no pause check
  for:
  - evidence-2
  - what
- id: approve-direct
  source: '0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f'
  file: AlphaBitBotToken.sol
  lines:
  - 1101
  - 1105
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-on-transfers
  source: '0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f'
  file: AlphaBitBotToken.sol
  line: 1468
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause guards balance updates, not approvals
  for:
  - what
- id: no-pause-fn
  selector: '0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f'
  fn: pause()
  absent: true
  says: the code exposes no pause function
  for:
  - what
- id: no-unpause-fn
  selector: '0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f'
  fn: unpause()
  absent: true
  says: the code exposes no unpause function
  for:
  - what
- id: no-1271
  bytecode: '0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f'
  has: 0b135d3f
  absent: true
  says: nor the selector in its shifted compiled form
  for:
  - evidence-1
  - what
- id: init-mint
  source: '0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f'
  file: AlphaBitBotToken.sol
  lines:
  - 2875
  - 2876
  has: _mint(address(this), 19_000_000 * 10**18);
  says: initialize mints 19 million to the token and 1 million to the caller
  for:
  - notes
- id: supply
  call: '0x9255253930a271704ec8fd987ce103146a85e73a'
  fn: totalSupply()(uint256)
  args: []
  is: '20000000000000000000000000'
  says: 'the proxy was initialized: 20 million tokens exist'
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
- who: r-92552539, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this AlphaBitBot token proxy''s permit
    checks ECDSA only against the holder; approve does the same directly. Live: no pause, with 20,000,000 tokens.
    The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (AlphaBitBotToken.sol:2757-2780) recovers with ECDSA only and has no modifier; approve (1101-1105) does the same act directly; brief.md checks all pass and no other card exists"
  claims: "2dfac0836bd99f8897bbc09dc7067e53f15ce6c7fac5a273af1f4372c5f51332"
related: []
---

## What happens

This token lets a holder approve a spender by calling approve or by signing a permit with ECDSA. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps permit working. Permit has no pause or other switch and is open at the block.

## Evidence

- [permit](https://etherscan.io/address/0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f#code) recovers the signer with ECDSA and requires it to equal the owner; it does not ask the owner's account.
- [approve](https://etherscan.io/address/0xb583edb12253c6c6bbe6630b2edba0259a1a5b1f#code) sets the caller's own allowance with no signature.
- The [token](https://etherscan.io/address/0x9255253930a271704ec8fd987ce103146a85e73a#code) is a proxy whose implementation slot points at that code.

## Reviewer notes

### Mechanism

The address is a transparent proxy; its implementation slot points at AlphaBitBotToken. permit (lines 2757-2780) checks the deadline, uses the owner's nonce, recovers the signer of the EIP-712 digest with ECDSA.recover and reverts unless it equals owner, then calls _approve. _approve (lines 1254-1266) only rejects zero addresses and writes the allowance. No modifier and no flag sit on this path; the pause in _update (line 1468) guards transfers, not approvals, and the code exposes no pause function. approve (lines 1101-1105) does the same act for the caller with no signature. Under EIP-8151 a holder whose account has real code recovers to nothing and permit reverts; approve still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit calls ECDSA.recover only (line 2774), and the implementation's code has neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a pause or switch on permit: the function has no modifier (lines 2757-2780); whenNotPaused sits on _update only (line 1468), and the code has no pause() or unpause() selector.
- Ruled out: a rated issue: no fixed gas reaches the precompile (ECDSA.recover calls ecrecover with all gas, line 2674), and no other party relies on a permit later: it is checked in the call that uses it.
- Ruled out: a not-in-use address: totalSupply through the proxy is 20 million tokens, which initialize mints (lines 2875-2876), so the token was set up at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

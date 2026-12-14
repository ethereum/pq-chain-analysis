---
id: badgerhrencrvplus-d929f4d3-signed-shortcut-lost
format: 2
title: BadgerHrenCrvPlus permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approval is lost when a holder moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd929f4d3acbd19107bc416685e7f6559dc07f3f5'
  name: BadgerHrenCrvPlus
  code: verified
  code_url: https://etherscan.io/address/0x24affdc1e5fbf0ba0c2ea692ea263d6c3e6aae58#code
  proxy_of: '0x24affdc1e5fbf0ba0c2ea692ea263d6c3e6aae58'
  copies: 1
  upgradeable: 'yes'
  admin: '0x03c7cf9a445a6fb7bd9340659f2b5f4c7c746814'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0x24affdc1e5fbf0ba0c2ea692ea263d6c3e6aae58'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 244
  has: address _recoveredAddress = ecrecover(_digest, _v, _r, _s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x24affdc1e5fbf0ba0c2ea692ea263d6c3e6aae58'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  lines:
  - 245
  - 246
  has: require(_recoveredAddress != address(0) && _recoveredAddress == _owner, 'invalid signature');
  says: permit requires the recovered address to equal the owner, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x24affdc1e5fbf0ba0c2ea692ea263d6c3e6aae58'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 135
  - 136
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x24affdc1e5fbf0ba0c2ea692ea263d6c3e6aae58'
  has: 1626ba7e
  absent: true
  says: the implementation's code never uses the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: initialized
  call: '0xd929f4d3acbd19107bc416685e7f6559dc07f3f5'
  fn: token()(address)
  is: '0xaf5a1decfa95baf63e0084a35c62592b774a2a87'
  says: initialize ran at the proxy and set the Badger hrenCrv vault as its token
  for:
  - what
- id: mint-open
  call: '0xd929f4d3acbd19107bc416685e7f6559dc07f3f5'
  fn: mintPaused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - what
- id: supply
  call: '0xd929f4d3acbd19107bc416685e7f6559dc07f3f5'
  fn: totalSupply()(uint256)
  is: '217495369909664'
  says: the token's whole supply at the block, in base units
  for:
  - what
- id: decimals18
  source: '0x24affdc1e5fbf0ba0c2ea692ea263d6c3e6aae58'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 90
  - 91
  has: return 18;
  says: the token uses 18 decimals
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d929f4d3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: the token''s on-chain symbol is bSupercrvRenWBTC+, not bhrenCrv+; the title should use
    bSupercrvRenWBTC+ (or the contract name BadgerHrenCrvPlus) (the card was edited after this answer)'
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BadgerHrenCrvPlus proxy: permit is ECDSA only, beside approve for the caller; minting open. Re-rated
    from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter disagreed: the title named the
    token bhrenCrv+, a name from source comments, while its on-chain symbol is bSupercrvRenWBTC+. Correction by
    the reader: the title now uses the contract name BadgerHrenCrvPlus.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and must equal the owner, no ERC-1271 (permit-ecrecover, permit-match, no1271); approve direct (approve); mint open (mint-open)"
  claims: "fabd24b7b0193442229ebd4a815e39d1947cbbc1c93e6b3b255e7d94bcdf2590"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA permit signature or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. Minting is open at the block. Its supply at the block is about 0.0002 tokens.

## Evidence

- [permit](https://etherscan.io/address/0x24affdc1e5fbf0ba0c2ea692ea263d6c3e6aae58#code) recovers the signer with ecrecover and requires it to equal the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x24affdc1e5fbf0ba0c2ea692ea263d6c3e6aae58#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy running BadgerHrenCrvPlus. permit (Plus.sol, lines 235-247) checks the deadline, builds the EIP-712 digest with the owner's next nonce, recovers it with ecrecover and requires the result to be non-zero and equal to _owner, then calls _approve. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable, lines 135-138) sets the allowance for msg.sender with no signature, so the same act stays open by a direct call. Holders deposit the Badger hrenCrv vault token through mint (SinglePlus.sol, lines 77-85), which setMintPaused (strategist only) can pause, and redeem through redeem; neither takes a signature. token() at the proxy names the Badger hrenCrv vault, so initialize ran here. At the block minting is not paused and the supply is 217,495,369,909,664 base units (18 decimals), about 0.0002 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation's code holds no 0x1626ba7e selector, and permit has no code-size branch (Plus.sol, lines 244-245).
- Ruled out: a rated issue: ecrecover is called inline with all forwarded gas, no fixed gas amount; no signature held by another party is checked later; permit is the only recovery in the source.
- Ruled out: implementation code unused on its own: this row is the proxy users call, and token() at the proxy shows that initialize ran here.
- Ruled out: the implementation address 0x24affdc1 itself: it is not the address users call and is not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

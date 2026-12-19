---
id: badgersbtccrvplus-b346d6fc-signed-shortcut-lost
format: 2
title: BadgerSBTCCrvPlus permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approval is lost when a holder moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb346d6fcea1f328b64cf5f1fe5108841607a7fef'
  name: BadgerSBTCCrvPlus
  project: nutsfinance
  code: verified
  code_url: https://etherscan.io/address/0x674fb8cbd83c5555bccb36e46231b8788f14c120#code
  proxy_of: '0x674fb8cbd83c5555bccb36e46231b8788f14c120'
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
  source: '0x674fb8cbd83c5555bccb36e46231b8788f14c120'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 244
  has: address _recoveredAddress = ecrecover(_digest, _v, _r, _s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x674fb8cbd83c5555bccb36e46231b8788f14c120'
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
  source: '0x674fb8cbd83c5555bccb36e46231b8788f14c120'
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
- id: team
  ref: https://github.com/nutsfinance/BTC-Plus/blob/457a4ff842c4c7f7fe4967a83d2d2b92b6854940/README.md#L24
  says: the BTC-Plus repository lists this address as its bsbtcCrv deployment
  for:
  - project
- id: no1271
  bytecode: '0x674fb8cbd83c5555bccb36e46231b8788f14c120'
  has: 1626ba7e
  absent: true
  says: the implementation's code never uses the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x674fb8cbd83c5555bccb36e46231b8788f14c120'
  has: 20c13b0b
  absent: true
  says: the implementation's code never uses the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: initialized
  call: '0xb346d6fcea1f328b64cf5f1fe5108841607a7fef'
  fn: token()(address)
  is: '0xd04c48a53c111300ad41190d63681ed3dad998ec'
  says: initialize ran at the proxy and set the Badger sBTCCrv vault as its token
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
- who: r-b346d6fc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BadgerSBTCCrvPlus (BTC+ bsbtcCrv) proxy: permit is ECDSA only, beside approve for the caller;
    initialized. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed;
    no correction by the reader.'
- who: "reader-95"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only the ecrecover result equal to the owner, no ERC-1271 (permit-ecrecover, permit-match, no1271); approve direct (approve); project from the team's README at a commit naming this address (team)"
  claims: "293d3572c7a2a02fe7c42b145cd7042a13fe604f8e7f9e8c1fa7019b68253a17"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA permit signature or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x674fb8cbd83c5555bccb36e46231b8788f14c120#code) recovers the signer with ecrecover and requires it to equal the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x674fb8cbd83c5555bccb36e46231b8788f14c120#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy (ERC20Proxy) running BadgerSBTCCrvPlus. permit (Plus.sol, lines 235-247) checks the deadline, builds the EIP-712 digest with the owner's next nonce, recovers it with ecrecover and requires the result to be non-zero and equal to _owner, then calls _approve. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable, lines 135-138) sets the allowance for msg.sender with no signature, so the same act stays open by a direct call. No flag, pause or phase guards permit: its only guards are the deadline the signer chooses and the owner's nonce. token() at the proxy names the Badger sBTCCrv vault (the BADGER_SBTCCRV constant), so initialize ran here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation's code holds neither the 0x1626ba7e nor the legacy 0x20c13b0b selector, and permit has no code-size branch (Plus.sol, lines 244-245).
- Ruled out: a rated issue: ecrecover is called inline with all forwarded gas, so no fixed gas amount; no signature held by another party is checked later; permit is the only recovery in the source.
- Ruled out: implementation code unused on its own: this row is the proxy users call, and token() at the proxy shows initialize ran here. The implementation 0x674fb8cb itself is not this card.
- Ruled out: a pause on permit: mintPaused guards mint only (SinglePlus.sol, line 79), not permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

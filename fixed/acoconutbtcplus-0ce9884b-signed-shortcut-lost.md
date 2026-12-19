---
id: acoconutbtcplus-0ce9884b-signed-shortcut-lost
format: 2
title: ACoconutBTCPlus holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ce9884b5d395655f5db697598fd95d0dc19e776'
  name: ACoconutBTCPlus
  code: verified
  code_url: https://etherscan.io/address/0x5d988b3e0ee69bbfbc9e9bf2a829872d47e994c8#code
  proxy_of: '0x5d988b3e0ee69bbfbc9e9bf2a829872d47e994c8'
  copies: 3
  family: 43f29f69a94f8fa2452da1414c71e1d1
  upgradeable: 'yes'
  admin: '0x03c7cf9a445a6fb7bd9340659f2b5f4c7c746814'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: supply
  call: '0x0ce9884b5d395655f5db697598fd95d0dc19e776'
  fn: totalSupply()(uint256)
  is: '87547466330967598'
  says: 'plus tokens exist at this address at the block: it is in use'
  for:
  - what
- id: no1271
  bytecode: '0x5d988b3e0ee69bbfbc9e9bf2a829872d47e994c8'
  has: 1626ba7e
  absent: true
  says: the implementation never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no1271shift
  bytecode: '0x5d988b3e0ee69bbfbc9e9bf2a829872d47e994c8'
  has: 2c4d74fc
  absent: true
  says: nor the selector in its shifted compiled form
  for:
  - evidence-1
  - what
- id: permit
  source: '0x5d988b3e0ee69bbfbc9e9bf2a829872d47e994c8'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 235
  has: function permit(address _owner, address _spender, uint256 _value, uint256 _deadline, uint8 _v, bytes32 _r,
    bytes32 _s) external {
  says: permit takes the holder, spender, value, deadline and an ECDSA signature, with no pause modifier
  for:
  - what
- id: recover
  source: '0x5d988b3e0ee69bbfbc9e9bf2a829872d47e994c8'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 244
  has: address _recoveredAddress = ecrecover(_digest, _v, _r, _s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x5d988b3e0ee69bbfbc9e9bf2a829872d47e994c8'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 245
  has: require(_recoveredAddress != address(0) && _recoveredAddress == _owner, 'invalid signature');
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5d988b3e0ee69bbfbc9e9bf2a829872d47e994c8'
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
- id: deadline
  source: '0x5d988b3e0ee69bbfbc9e9bf2a829872d47e994c8'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 236
  has: require(_deadline >= block.timestamp, 'expired');
  says: permit's only guard before the recovery is the deadline the signer chose
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0ce9884b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running ACoconutBTCPlus (supply about 8.75e16 base units): permit recovers with ecrecover
    and must equal the holder, approve the direct twin; only the deadline guards it. PQ-19 migration notice, INFORMATIONAL
    (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and must equal the holder (244-245), approve direct; no ERC-1271 selector; supply read"
  claims: "2e29650a0c5712526a56351552ba7614660251f563e704cc15b5944733f30ff5"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x5d988b3e0ee69bbfbc9e9bf2a829872d47e994c8#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x5d988b3e0ee69bbfbc9e9bf2a829872d47e994c8#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy running ACoconutBTCPlus. permit (Plus.sol, lines 235-247) checks the signer's deadline (line 236), builds the EIP-712 digest with the holder's nonce, recovers the signer with ecrecover (line 244) and requires it to be non-zero and equal to the holder (line 245) before setting the allowance. No pause, window or cap guards permit or approve (mintPaused gates only mint), so the signed path is live at the block, where plus tokens exist. approve (ERC20Upgradeable.sol, lines 135-136) sets the caller's own allowance. Under EIP-8151 the recovery returns nothing for an account with real code, so that holder's permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor its shifted form 0x2c4d74fc is in the implementation's code, and permit has no such branch (lines 235-247).
- Ruled out: another recovery: permit is the only function in the implementation's source that recovers a signature.
- Ruled out: a break with nobody migrating: ecrecover gets all remaining gas, no fixed amount.
- Ruled out: a dormant path: permit's only guard is the signer's own deadline (line 236); no flag, window or cap.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

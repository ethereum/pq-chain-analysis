---
id: renerc20logicv1-eb4c2781-signed-shortcut-lost
format: 2
title: renBTC holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only by moving its account to real code; approve and transfer still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  name: RenERC20LogicV1
  code: verified
  code_url: https://etherscan.io/address/0xe2d6ccac3ee3a21abf7bedbe2e107ffc0c037e80#code
  proxy_of: '0xe2d6ccac3ee3a21abf7bedbe2e107ffc0c037e80'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdf1d8ed27c54bbe5833320cf5a19fd9e73530145'
value:
  usd: 1998
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; approve and transfer keep working.
evidence_level: source
checks:
- id: impl
  storage: '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e2d6ccac3ee3a21abf7bedbe2e107ffc0c037e80'
  says: the proxy runs RenERC20LogicV1 0xe2d6ccac...7e80
  for:
  - what
- id: name
  call: '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  fn: name()(string)
  is: renBTC
  says: the token's name is renBTC
  for:
  - what
- id: supply
  call: '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  fn: totalSupply()(uint256)
  is: '30202621734'
  says: 302.03 renBTC (8 decimals) are outstanding
  for:
  - what
- id: transfers
  logs: '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 7
  says: 'seven Transfer events in the last 2,000 blocks before the block: holders still move it'
  for:
  - what
- id: permit-match
  source: '0xe2d6ccac3ee3a21abf7bedbe2e107ffc0c037e80'
  file: RenERC20LogicV1.sol
  lines:
  - 808
  - 811
  has: holder == ecrecover(digest, v, r, s),
  says: permit requires the plain ecrecover result to equal the holder named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xe2d6ccac3ee3a21abf7bedbe2e107ffc0c037e80'
  file: RenERC20LogicV1.sol
  line: 818
  has: _approve(holder, spender, amount);
  says: a valid permit sets the holder's allowance to unlimited or zero
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xe2d6ccac3ee3a21abf7bedbe2e107ffc0c037e80'
  file: RenERC20LogicV1.sol
  line: 442
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0xe2d6ccac3ee3a21abf7bedbe2e107ffc0c037e80'
  file: RenERC20LogicV1.sol
  line: 431
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xe2d6ccac3ee3a21abf7bedbe2e107ffc0c037e80'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xe2d6ccac3ee3a21abf7bedbe2e107ffc0c037e80'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0xe2d6ccac3ee3a21abf7bedbe2e107ffc0c037e80'
  fn: permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)
  says: the deployed code has the DAI-style permit
  for:
  - what
- id: upgrade
  source: '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  file: RenBTC.sol
  line: 262
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can replace the implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb4c2781, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (renBTC proxy, the Ren logic family''s richest): DAI-style permit holder
    == ecrecover, no ERC-1271, beside approve; 302.03 renBTC, transfers in the last 2,000 blocks. INFORMATIONAL
    PQ-19, liveness. Refuter agreed; the reader unset whose because the $1,998 is USDT stuck at the token address
    (owner-recoverable), not holders'' money, and resubmitted ACCEPTED.'
related: []
---

## What happens

renBTC has 302.03 tokens outstanding, still moved by holders, who approve a spender by ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe2d6ccac3ee3a21abf7bedbe2e107ffc0c037e80#code) requires the ecrecover result to equal the holder named and never asks the holder's account.
- [approve and transfer](https://etherscan.io/address/0xe2d6ccac3ee3a21abf7bedbe2e107ffc0c037e80#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

The address is an InitializableAdminUpgradeabilityProxy (RenBTC) whose EIP-1967 implementation slot holds RenERC20LogicV1 0xe2d6ccac...7e80. Its DAI-style permit (lines 780-819) builds the EIP-712 digest of holder, spender, nonce, expiry and allowed, requires holder == ecrecover(digest, v, r, s) (lines 808-811), checks expiry and nonce, and sets the allowance to unlimited or zero (line 818). The code has no ERC-1271 selector. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for such a holder; an EIP-7702 delegation still recovers. approve (line 442) and transfer (line 431) act for msg.sender with no signature. The proxy admin (ProxyAdmin 0xdf1d8ed2...0145) can upgrade (upgradeTo, RenBTC.sol line 262).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route: the implementation holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a fixed gas amount on the recovery: permit uses Solidity's plain ecrecover.
- Ruled out: a signature checked again later: permit sets the allowance in the same call; nobody relies on the signature afterwards.
- Ruled out: the held value as the exposure: the address itself holds about $1,998 of priced tokens; the holders' balances make up the 302.03 renBTC supply, and nothing of theirs locks since approve and transfer stay open.
- Ruled out: other signed paths: mint and burn are owner-only and take no signature; permit is the only recovery in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.

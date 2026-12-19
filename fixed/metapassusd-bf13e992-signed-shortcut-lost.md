---
id: metapassusd-bf13e992-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the holder's own approve call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf13e99292bc7cdfa67068c5c3beba977593d3e5'
  name: MetapassUSD
  code: verified
  code_url: https://etherscan.io/address/0x2250a71a30ed1de92037383da49df30deebaf3af#code
  proxy_of: '0x2250a71a30ed1de92037383da49df30deebaf3af'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with the approve call from the holder's account before moving that account to real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xbf13e99292bc7cdfa67068c5c3beba977593d3e5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002250a71a30ed1de92037383da49df30deebaf3af'
  says: the proxy holds the implementation address in its EIP-1967 slot
  for:
  - proxy_of
- id: name
  source: '0x2250a71a30ed1de92037383da49df30deebaf3af'
  file: MetapassUSD.sol
  line: 2600
  has: contract MetapassUSD is
  says: the implementation's contract is declared with this name
  for:
  - name
- id: permit-head
  source: '0x2250a71a30ed1de92037383da49df30deebaf3af'
  file: MetapassUSD.sol
  line: 2479
  has: function permit(
  says: the signed function is permit
  for:
  - what
- id: permit-body
  source: '0x2250a71a30ed1de92037383da49df30deebaf3af'
  file: MetapassUSD.sol
  lines:
  - 2479
  - 2498
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: the whole permit body recovers the signer with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2250a71a30ed1de92037383da49df30deebaf3af'
  file: MetapassUSD.sol
  line: 507
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with ecrecover
  for:
  - what
- id: compare
  source: '0x2250a71a30ed1de92037383da49df30deebaf3af'
  file: MetapassUSD.sol
  line: 2495
  has: require(signer == owner,
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0x2250a71a30ed1de92037383da49df30deebaf3af'
  file: MetapassUSD.sol
  line: 2497
  has: _approve(owner, spender, value);
  says: a matching signature approves the spender
  for:
  - what
- id: no1271
  selector: '0x2250a71a30ed1de92037383da49df30deebaf3af'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code has no ERC-1271 selector
  for:
  - what
- id: approve-head
  source: '0x2250a71a30ed1de92037383da49df30deebaf3af'
  file: MetapassUSD.sol
  line: 2167
  has: function approve(
  says: the direct function is approve
  for:
  - action
  - what
- id: approve-act
  source: '0x2250a71a30ed1de92037383da49df30deebaf3af'
  file: MetapassUSD.sol
  lines:
  - 2167
  - 2171
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance for the spender
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xbf13e99292bc7cdfa67068c5c3beba977593d3e5'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0 through the proxy
  for:
  - what
- id: paused
  call: '0xbf13e99292bc7cdfa67068c5c3beba977593d3e5'
  fn: paused()(bool)
  is: 'false'
  says: paused() reads false through the proxy
  for:
  - what
- id: approve-caller
  source: '0x2250a71a30ed1de92037383da49df30deebaf3af'
  file: MetapassUSD.sol
  line: 2168
  has: address owner = _msgSender();
  says: approve takes the owner from the caller
  for:
  - action
  - justification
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
- who: r-0xbf13e992, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit; the holder''s own approve
    call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSAUpgradeable.recover (ecrecover, line 507), requires signer == owner (2495), no 1271 selector; approve uses _msgSender() (2168); supply 0, paused false read."
  claims: "640577f2088cc6fc641a2d6d8b6713ba829bc01f7b7a7f19b764e991ce67aa76"
related: []
---

## What happens

The permit function recovers the signer with ECDSA and requires it to equal the owner, then approves. It has no ERC-1271 branch, so an owner whose account takes real code can no longer sign a permit. The holder's own approve call sets the allowance. Total supply reads 0 and paused() reads false.

## Evidence

- [permit](https://etherscan.io/address/0x2250a71a30ed1de92037383da49df30deebaf3af#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

permit-body shows the recovery by ecrecover in a library line and the comparison with the owner, then the approving line. approve-act shows the direct call. no1271 reads the implementation code. impl-slot shows the proxy runs that implementation. supply and paused are read through the proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 call in permit: permit-body has none and no1271 finds no selector in the implementation's code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

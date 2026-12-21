---
id: xoledelegator-e194002b-signed-shortcut-lost
format: 2
title: Vote delegation by signature stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the off-chain signed delegation is lost; a direct delegate call from the holder stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  name: XOLEDelegator
  code: verified
  code_url: https://etherscan.io/address/0x6bd395902b2d18bc955d1a41c6b7ddf7b301930a#code
  proxy_of: '0x6bd395902b2d18bc955d1a41c6b7ddf7b301930a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2645252e2155c12e2726d0ccd5fc0d1cccfe07e6'
value:
  usd: 48
  basis: held
activity: {}
impact: liveness
action: Holders delegate their votes with a direct delegate call, not a signature, before moving their account to
  real code.
evidence_level: source
checks:
- id: sig
  source: '0x6bd395902b2d18bc955d1a41c6b7ddf7b301930a'
  file: contracts/XOLE.sol
  line: 410
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: who
  source: '0x6bd395902b2d18bc955d1a41c6b7ddf7b301930a'
  file: contracts/XOLE.sol
  lines:
  - 411
  - 414
  has: _delegate(signatory, delegatee);
  says: the recovered address is the one whose votes are delegated, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: direct
  source: '0x6bd395902b2d18bc955d1a41c6b7ddf7b301930a'
  file: contracts/XOLE.sol
  lines:
  - 377
  - 380
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fwd
  source: '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  file: contracts/DelegatorInterface.sol
  line: 77
  has: implementation.delegatecall(msg.data);
  says: the address delegatecalls calls to its stored implementation
  for:
  - proxy_of
  - what
- id: implslot
  storage: '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  slot: '0x0'
  is: '0x0000000000000000000000006bd395902b2d18bc955d1a41c6b7ddf7b301930a'
  says: slot 0 holds the implementation address
  for:
  - proxy_of
  - what
- id: adminslot
  storage: '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  slot: '0x1'
  is: '0x0000000000000000000000002645252e2155c12e2726d0ccd5fc0d1cccfe07e6'
  says: slot 1 holds the admin address
  for:
  - upgradeable
- id: setimpl
  source: '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  file: contracts/XOLEDelegator.sol
  line: 43
  has: function setImplementation(address implementation_) public override onlyAdmin {
  says: the admin can replace the implementation
  for:
  - upgradeable
- id: supply0
  call: '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  fn: totalSupply()(uint256)
  is: '0'
  says: the total supply read through the proxy is zero
  for:
  - what
- id: locked0
  call: '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  fn: totalLocked()(uint256)
  is: '0'
  says: the total locked read through the proxy is zero
  for:
  - what
- id: sigint
  source: '0x6bd395902b2d18bc955d1a41c6b7ddf7b301930a'
  file: contracts/XOLE.sol
  line: 390
  has: delegateBySigInternal(delegatee, nonce, expiry, v, r, s);
  says: delegateBySig only calls the internal function that recovers the signer
  for:
  - notes
- id: expiry
  source: '0x6bd395902b2d18bc955d1a41c6b7ddf7b301930a'
  file: contracts/XOLE.sol
  line: 405
  has: 'require(block.timestamp <= expiry, "delegateBySig: signature expired");'
  says: the signed path rejects an expired signature
  for:
  - notes
- id: batch
  source: '0x6bd395902b2d18bc955d1a41c6b7ddf7b301930a'
  file: contracts/XOLE.sol
  line: 397
  has: abi.encodeWithSelector(XOLE(address(this)).delegateBySig.selector
  says: delegateBySigs calls delegateBySig for each entry, so it recovers the same way
  for:
  - notes
- id: b-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  is: '33513274'
  says: the proxy holds this much USDT (raw units)
  for:
  - evidence-3
- id: b-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  is: '780947'
  says: the proxy holds this much USDC (raw units)
  for:
  - evidence-3
- id: b-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  is: '2640000000000'
  says: the proxy holds this much WETH (raw units)
  for:
  - evidence-3
- id: b-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  is: '9250'
  says: the proxy holds this much WBTC (raw units)
  for:
  - evidence-3
- id: b-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  is: '11055000000000000'
  says: the proxy holds this much DAI (raw units)
  for:
  - evidence-3
- id: b-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  is: '1333460968574100220'
  says: the proxy holds this much UNI (raw units)
  for:
  - evidence-3
- id: b-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  is: '272687431666918143549734'
  says: the proxy holds this much SHIB (raw units)
  for:
  - evidence-3
- id: b-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe194002badd717b1e4d9f160b681f1d7c2e45776'
  is: '0'
  says: the proxy holds no ETH
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-e194002b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: xOLE totalSupply and totalLocked are 0, so no user funds are held; card says users; what
    happens: dormancy (nothing locked, no supply) is not stated (the card was edited after this answer)'
- who: reader-43, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: delegateBySig recovers the signer with ecrecover only; delegate
    stays a direct call; supply and locked totals are 0 at the block, so the contract is dormant as read; the refuter''s
    objection (users'' funds) is corrected.'
- who: "reader-43"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover (XOLE.sol:410) with no ERC-1271 path; delegate(msg.sender) at 377-380 stays; guards, admin slot and supply/locked 0 are read at the block."
  claims: "e0c92568997b3c1e73311da74083fc4db4391b702aadbb76e41541f98572481b"
related: []
---

## What happens

This proxy lets a holder delegate votes by ECDSA signature. A holder whose account takes real code is no longer recovered, so that signed delegation fails. A direct delegate call still works. The supply and locked total are zero, so the signed path has no votes to move.

## Evidence

- [delegateBySig](https://sourcify.dev/server/repo-ui/1/0x6Bd395902b2D18Bc955d1a41C6b7ddF7b301930A) recovers the signer with ecrecover and delegates that signer's votes.
- [delegate](https://sourcify.dev/server/repo-ui/1/0x6Bd395902b2D18Bc955d1a41C6b7ddF7b301930A) delegates the caller's own votes with no signature.
- [Holdings](https://etherscan.io/address/0xe194002badd717b1e4d9f160b681f1d7c2e45776#tokentxns): 33.51 USDT, 0.78 USDC and five other priced tokens in small amounts, no ETH.

## Reviewer notes

### Mechanism

The address delegatecalls calls to the implementation stored in slot 0. In the implementation, delegateBySig (line 389) calls delegateBySigInternal, which recovers the signer with ecrecover (line 410) and delegates that signer's votes (line 414). Its other guards are a nonzero delegatee, an unexpired signature and a matching nonce. delegate (lines 377-380) does the same for msg.sender with no signature. After EIP-8151 a signer whose account has real code recovers nothing, so only the signed path fails. Slot 1 holds the admin and setImplementation is onlyAdmin. At the block totalSupply() and totalLocked() through the proxy are both 0, so no votes exist to delegate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: delegateBySigs (batch, line 397) calls delegateBySig for each entry, so it has the same recovery and no other signed path.
- Ruled out: A direct delegate call from the holder is open (lines 377-380), so the holder can still delegate.
- Ruled out: The card states only what its checks read: zero supply and locked total, the holdings listed, the admin slot; whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

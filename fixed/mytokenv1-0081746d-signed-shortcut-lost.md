---
id: mytokenv1-0081746d-signed-shortcut-lost
format: 2
title: TEST2 token holders lose signed permits once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut stops, for a holder who moves to real code; direct transfer and approve
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0081746d202a715e915e6576a6978769c3c65b47'
  name: MyTokenV1
  code: verified
  code_url: https://etherscan.io/address/0x16fc333b837625a8b897ad09cb061f97f7e34014#code
  proxy_of: '0x16fc333b837625a8b897ad09cb061f97f7e34014'
  copies: 2
  family: 9045c6377549eb39dd7cf5dff3bfbd2c
  upgradeable: 'yes'
  admin: '0x6ba00129241dae053a54659fe220011fcb828475'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Move tokens with transfer or approve from the account itself once it takes real code; signed permits stop
  working for it.
evidence_level: source
checks:
- id: permit-recover
  source: '0x16fc333b837625a8b897ad09cb061f97f7e34014'
  file: MyTokenV1.sol
  lines:
  - 355
  - 356
  has: require(signer == owner, "Invalid signature");
  says: permit approves only when the ECDSA-recovered signer is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-recover
  source: '0x16fc333b837625a8b897ad09cb061f97f7e34014'
  file: MyTokenV1.sol
  line: 403
  has: require(_recover(_cachedDomainSeparatorV4, v, r, s, data) == from, "Invalid signature");
  says: transferWithAuthorization moves tokens only when the recovered signer is the sender
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x16fc333b837625a8b897ad09cb061f97f7e34014'
  file: MyTokenV1.sol
  line: 511
  has: address recovered = ecrecover(digest, v, r, s);
  says: _recover uses the ecrecover precompile
  for:
  - notes
- id: direct
  source: '0x16fc333b837625a8b897ad09cb061f97f7e34014'
  file: MyTokenV1.sol
  lines:
  - 309
  - 322
  has: _approve(msg.sender, spender, amount);
  says: transfer and approve act for the caller and take no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowlist
  source: '0x16fc333b837625a8b897ad09cb061f97f7e34014'
  file: MyTokenV1.sol
  line: 255
  has: require(isRegulatedAccount(from) && isRegulatedAccount(to), "Address not in allowlist");
  says: transfers and permits are limited to allowlisted accounts
  for:
  - what
- id: supply
  call: '0x0081746d202a715e915e6576a6978769c3c65b47'
  fn: totalSupply()(uint256)
  is: '1200000000'
  says: the total supply is 1,200 tokens of 6 decimals
  for:
  - evidence-2
  - what
  - whose
- id: owner-balance
  call: '0x0081746d202a715e915e6576a6978769c3c65b47'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6ba00129241dae053a54659fe220011fcb828475'
  is: '1200000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
- id: owner
  call: '0x0081746d202a715e915e6576a6978769c3c65b47'
  fn: owner()(address)
  is: '0x6ba00129241dae053a54659fe220011fcb828475'
  says: the owner is 0x6ba0...8475
  for:
  - admin
  - upgradeable
  - what
  - whose
- id: owner-slot
  storage: '0x0081746d202a715e915e6576a6978769c3c65b47'
  slot: '0x0'
  is: '0x0000000000000000000000006ba00129241dae053a54659fe220011fcb828475'
  says: the proxy's own owner in slot 0 is 0x6ba0...8475
  for:
  - admin
- id: owner-code
  code: '0x6ba00129241dae053a54659fe220011fcb828475'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: upgrade
  source: '0x0081746d202a715e915e6576a6978769c3c65b47'
  file: MyProxy.sol
  lines:
  - 60
  - 72
  has: function upgradeImplementation(address newImplementation_, bytes calldata data_) external onlyOwner {
  says: the proxy owner can replace the implementation
  for:
  - admin
  - upgradeable
- id: init-tx
  tx: '0xb75ac476f87219f2e71e4d78829c300423a7281bbb878552bba81ab30e76d383'
  to: '0x0081746d202a715e915e6576a6978769c3c65b47'
  ok: true
  says: the initializing transaction called this proxy and succeeded
  for:
  - evidence-2
- id: mint-log
  logs: '0x0081746d202a715e915e6576a6978769c3c65b47'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 24168244
  to: 24168244
  count: 1
  has: 6ba00129241dae053a54659fe220011fcb828475
  says: one Transfer in that block, a mint to the owner
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0081746d, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MyTokenV1 behind an owner-upgradeable proxy: ECDSA-only permit and signed transfers. PQ-19, INFORMATIONAL.
    The owner holds the whole supply. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and the authorization transfers recover with ecrecover only; transfer and approve need no signature; the owner holds the whole supply: PQ-19."
  claims: "b0fc0921350df6e5762b764487a90365213723edf1f7addabc8616dd7ef261b4"
related: []
---

## What happens

TEST2 is an allowlist token; its owner, an account without code, holds all 1,200 tokens. Its permit and signed transfers count only if ECDSA recovers the holder, so they stop for a holder whose account takes real code. An EIP-7702 delegation keeps working. Direct transfer and approve still work.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0x16fc333b837625a8b897ad09cb061f97f7e34014#code) require that ecrecover returns the holder; transfer and approve take no signature.
- [The initializing transaction](https://etherscan.io/tx/0xb75ac476f87219f2e71e4d78829c300423a7281bbb878552bba81ab30e76d383) mints the whole supply to the owner.

## Reviewer notes

### Mechanism

The proxy delegates every call it does not define to MyTokenV1. permit (lines 340-358) builds an EIP-712 digest, recovers it with ECDSAUpgradeable.recover (ecrecover, line 162) and requires signer == owner. transferWithAuthorization, receiveWithAuthorization and cancelAuthorization use _recover (ecrecover, line 511) and require the result to equal from or the authorizer. No ERC-1271 path exists. Under EIP-8151 ecrecover returns nothing for an account with real code, so these four functions fail for such a holder; transfer, approve and transferFrom (lines 309-331) take no signature. Every transfer is limited to allowlisted accounts. The proxy owner (slot 0, 0x6ba0...8475, an account without code) can replace the implementation with upgradeImplementation (MyProxy lines 60-72).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: permit and _recover call ecrecover only (lines 355-356, 511-513).
- Ruled out: a fixed gas amount: ecrecover is called with all gas through Solidity's built-in, so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and the contract rechecks later: a permit or authorization is used once at submission, and the holder can move its tokens directly, so this is a notice, not a rated issue.
- Ruled out: unused implementation: this address is the proxy itself, initialized in transaction 0xb75ac476...d383 with a minted supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.

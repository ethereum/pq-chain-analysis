---
id: vibetokenproxy-8e591830-signed-shortcut-lost
format: 2
title: Token T holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way is lost, and only by moving to real code; direct approve and delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e591830a3818a232c4ba87745a3194f46318d85'
  name: VibeTokenProxy
  code: verified
  code_url: https://etherscan.io/address/0x39c8aed92b135b7218117d8486f55c5ae2d1d650#code
  proxy_of: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa1cdd052b5caf354c44c3983b670778bdbe3a232'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell T holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: name
  call: '0x8e591830a3818a232c4ba87745a3194f46318d85'
  fn: name()(string)
  is: T
  says: the token's name is T
  for:
  - what
- id: supply
  call: '0x8e591830a3818a232c4ba87745a3194f46318d85'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1e9 T
  for:
  - what
  - whose
- id: t-delegatecall
  bytecode: '0x8e591830a3818a232c4ba87745a3194f46318d85'
  has: 635c60da1b60e01b81526020816004817f000000000000000000000000a1cdd052b5caf354c44c3983b670778bdbe3a232
  says: the token's code asks factory 0xa1cdd052 for implementation() and delegates the call there
  for:
  - proxy_of
  - upgradeable
  - what
- id: impl
  call: '0xa1cdd052b5caf354c44c3983b670778bdbe3a232'
  fn: implementation()(address)
  is: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  says: the factory names 0x39c8aed9 as the token implementation
  for:
  - proxy_of
  - what
- id: init
  storage: '0x8e591830a3818a232c4ba87745a3194f46318d85'
  slot: '0x0'
  is: '0x1'
  says: the token was initialized in its own storage
  for:
  - notes
- id: t-owner
  call: '0x8e591830a3818a232c4ba87745a3194f46318d85'
  fn: owner()(address)
  is: '0xa1cdd052b5caf354c44c3983b670778bdbe3a232'
  says: the token's owner is the factory
  for:
  - whose
- id: set-impl
  source: '0xf7c87887502329f378a3bcd8b09cb7e497d5318b'
  file: contracts/vibe-token/VibeTokenFactory.sol
  lines:
  - 101
  - 103
  has: function setImplementation(address _implementation) external onlyOwner {
  says: the factory's owner can set the implementation that its tokens run
  for:
  - upgradeable
- id: f-proxy
  storage: '0xa1cdd052b5caf354c44c3983b670778bdbe3a232'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xf7c87887502329f378a3bcd8b09cb7e497d5318b'
  says: the factory runs VibeTokenFactory code at 0xf7c87887
  for:
  - notes
- id: f-owner
  call: '0xa1cdd052b5caf354c44c3983b670778bdbe3a232'
  fn: owner()(address)
  is: '0xb7c48f89f1231d81bf555bca59d09ddf393d8d1a'
  says: the factory's owner is 0xb7c48f89
  for:
  - upgradeable
- id: f-owner-eoa
  code: '0xb7c48f89f1231d81bf555bca59d09ddf393d8d1a'
  is: empty
  says: the factory's owner is an account without code
  for:
  - upgradeable
- id: meta
  call: '0xa1cdd052b5caf354c44c3983b670778bdbe3a232'
  fn: tokenMetadata(address)(address,address,uint24,uint256)
  args:
  - '0x8e591830a3818a232c4ba87745a3194f46318d85'
  is:
  - '0xb7c48f89f1231d81bf555bca59d09ddf393d8d1a'
  - '0xb12b0b4a122835b8f815d1b0492c9d4286b1c425'
  - 10000
  - 970888
  says: the factory records pool 0xb12b0b4a and liquidity position 970888 for this token
  for:
  - what
  - whose
- id: pool-bal
  call: '0x8e591830a3818a232c4ba87745a3194f46318d85'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb12b0b4a122835b8f815d1b0492c9d4286b1c425'
  is: '1000000000000000000000000000'
  says: the pool holds the whole supply
  for:
  - what
  - whose
- id: pool-token0
  call: '0xb12b0b4a122835b8f815d1b0492c9d4286b1c425'
  fn: token0()(address)
  is: '0x8e591830a3818a232c4ba87745a3194f46318d85'
  says: the pool trades this token
  for:
  - what
  - whose
- id: pool-factory
  call: '0xb12b0b4a122835b8f815d1b0492c9d4286b1c425'
  fn: factory()(address)
  is: '0x1f98431c8ad98523631ae4a59f267346ea31f984'
  says: the pool was created by the Uniswap V3 factory
  for:
  - what
- id: nft-owner
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: ownerOf(uint256)(address)
  args:
  - 970888
  is: '0xa1cdd052b5caf354c44c3983b670778bdbe3a232'
  says: the factory owns liquidity position 970888
  for:
  - whose
- id: permit-recover
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 72
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder, then sets that holder's allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-recover
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 182
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 188
  - 189
  has: _delegate(signer, delegatee);
  says: delegateBySig consumes the signer's nonce and delegates the signer's votes
  for:
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 166
  - 167
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero-recovery
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - what
- id: no-1271
  selector: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the token code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: t1-factory
  call: '0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0'
  fn: factory()(address)
  is: '0xa1cdd052b5caf354c44c3983b670778bdbe3a232'
  says: token 0x5b61e5b7 uses the same factory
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
- who: r-8e591830, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VibeTokenProxy 0x8e591830 (token T, supply 1e9) delegate-calls the implementation() of factory
    0xa1cdd052, which at block 26438999 is 0x39c8aed9: OZ 4.9 ERC20 with permit and votes. permit and delegateBySig
    recover the signer with ECDSA and have no ERC-1271 path. A zero recovery reverts with ''ECDSA: invalid signature'',
    so a holder whose account takes real code loses both. approve and delegate still do the same acts by direct
    call. Initialized in its own storage (slot0=1). Owner is the factory, and the factory''s owner 0xb7c48f89 (no
    code) can switch the code with setImplementation. Its Uniswap V3 pool 0xb12b0b4a holds the whole supply, in
    liquidity position 970888 owned by the factory. Live: no pause. Rated INFORMATIONAL, PQ-19 migration notice;
    whose=operator. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned checks and verified source establish live ECDSA-only permit and delegateBySig paths, surviving direct calls, proxy use and pool holdings; no duplicate is listed."
  claims: "24b6857abf309387b7ca43ed07ae8c2a2670592001bd6af2c2d0ae01d35e06b1"
related: []
---

## What happens

Token T lets holders approve and delegate votes by ECDSA signature or by direct approve and delegate calls. A holder whose account takes real code loses permit and delegateBySig; an EIP-7702 delegation keeps working. Its Uniswap pool holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x39c8aed92b135b7218117d8486f55c5ae2d1d650#code) sets an allowance only when ECDSA recovery returns the holder; approve sets the caller's allowance with no signature.
- [delegateBySig](https://etherscan.io/address/0x39c8aed92b135b7218117d8486f55c5ae2d1d650#code) delegates the votes of the ECDSA-recovered signer; delegate does the same for the caller with no signature.

## Reviewer notes

### Mechanism

The address is a VibeTokenProxy: every call asks factory 0xa1cdd052b5caf354c44c3983b670778bdbe3a232 for implementation() and delegate-calls it; the factory names 0x39c8aed92b135b7218117d8486f55c5ae2d1d650, an OpenZeppelin 4.9 upgradeable ERC20 with permit and votes. Its initializer ran in this address's storage (version 1). permit (ERC20PermitUpgradeable, lines 71-74) recovers the signer of the EIP-712 digest with ECDSA.recover, requires it to equal the holder and sets the allowance. delegateBySig (ERC20VotesUpgradeable, lines 182-189) recovers the signer, consumes its nonce and delegates that signer's votes. Under EIP-8151 ecrecover returns zero for an account with real code; tryRecover reports a zero result as InvalidSignature (ECDSA lines 139-142) and recover reverts with 'ECDSA: invalid signature' (line 27), so neither function accepts such a holder's signature. approve (ERC20Upgradeable, lines 141-143) and delegate (ERC20VotesUpgradeable, lines 166-167) do the same acts for the caller with no signature. The token's owner is the factory. The factory's owner, an account without code, can change the code this token runs with setImplementation. The whole supply sits in the token's Uniswap V3 pool, whose liquidity position NFT the factory owns.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code; permit and delegateBySig recover with ECDSA only.
- Ruled out: a rated issue: the recovery forwards all gas to the precompile, and no other party holds a signature this token checks later.
- Ruled out: an unused implementation: this address is the initialized proxy; its initializer version is 1 in its own storage and its supply is minted.
- Ruled out: a closed path: permit and delegateBySig have no pause or switch; only the deadline and the per-holder nonce guard them.
- Ruled out: another copy: token 0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0 runs the same code through the same factory with its own state and has its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

---
id: vibetokenproxy-5b61e5b7-signed-shortcut-lost
format: 2
title: T token holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving to real code; direct approve and delegate calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0'
  name: VibeTokenProxy
  code: verified
  code_url: https://etherscan.io/address/0x39c8aed92b135b7218117d8486f55c5ae2d1d650#code
  proxy_of: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa1cdd052b5caf354c44c3983b670778bdbe3a232'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  calls keep working.
evidence_level: source
checks:
- id: t-factory
  call: '0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0'
  fn: factory()(address)
  is: '0xa1cdd052b5caf354c44c3983b670778bdbe3a232'
  says: this token names 0xa1cdd052 as its factory
  for:
  - proxy_of
  - what
- id: t-delegatecall
  bytecode: '0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0'
  has: 635c60da1b60e01b81526020816004817f000000000000000000000000a1cdd052b5caf354c44c3983b670778bdbe3a232
  says: this token's code asks 0xa1cdd052 for implementation() and delegates every call there
  for:
  - proxy_of
  - upgradeable
  - what
- id: impl
  call: '0xa1cdd052b5caf354c44c3983b670778bdbe3a232'
  fn: implementation()(address)
  is: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  says: the factory names 0x39c8aed9 (VibeToken) as the token code
  for:
  - proxy_of
  - what
- id: t-init
  storage: '0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0'
  slot: '0x0'
  is: '0x1'
  says: the token was initialized in its own storage
  for:
  - notes
- id: domain
  call: '0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - T
  - '1'
  - '1'
  - '0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the signing domain names this address as the verifying contract
  for:
  - notes
- id: symbol
  call: '0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0'
  fn: symbol()(string)
  is: T
  says: the token's symbol is T
  for:
  - what
- id: supply
  call: '0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token's supply is 1e9 T
  for:
  - what
- id: pool-bal
  call: '0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51ece60fa9d4e953b089f83ddf39c5bfd44a1ed6'
  is: '1000000000000000000000000000'
  says: the Uniswap V3 pool 0x51ece60f holds the whole supply
  for:
  - what
- id: pool-token0
  call: '0x51ece60fa9d4e953b089f83ddf39c5bfd44a1ed6'
  fn: token0()(address)
  is: '0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0'
  says: the pool trades this token
  for:
  - what
- id: pool-factory
  call: '0x51ece60fa9d4e953b089f83ddf39c5bfd44a1ed6'
  fn: factory()(address)
  is: '0x1F98431c8aD98523631AE4a59f267346ea31F984'
  says: the pool belongs to the Uniswap V3 factory
  for:
  - what
- id: permit-fn
  selector: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token code has permit
  for:
  - what
- id: dbs-fn
  selector: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token code has delegateBySig
  for:
  - what
- id: approve-fn
  selector: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  fn: approve(address,uint256)
  says: the token code has a direct approve
  for:
  - evidence-2
  - what
- id: delegate-fn
  selector: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  fn: delegate(address)
  says: the token code has a direct delegate
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 56
  - 75
  has: function permit(
  says: permit checks the deadline, recovers the signer and sets the allowance
  for:
  - notes
- id: recover
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: dbs-recover
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 173
  - 190
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates the signer's votes
  for:
  - action
  - evidence-1
  - what
- id: dbs-apply
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 189
  has: _delegate(signer, delegatee);
  says: the recovered address is the account whose votes move
  for:
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature
  for:
  - what
- id: zero-throw
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts
  for:
  - what
- id: approve-body
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 166
  - 168
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  has: 1626ba7e
  absent: true
  says: the token code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x39c8aed92b135b7218117d8486f55c5ae2d1d650'
  has: 20c13b0b
  absent: true
  says: the token code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: set-impl
  source: '0xf7c87887502329f378a3bcd8b09cb7e497d5318b'
  file: contracts/vibe-token/VibeTokenFactory.sol
  lines:
  - 101
  - 106
  has: function setImplementation(address _implementation) external onlyOwner {
  says: the factory owner can replace the token code
  for:
  - upgradeable
- id: f-impl-slot
  storage: '0xa1cdd052b5caf354c44c3983b670778bdbe3a232'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f7c87887502329f378a3bcd8b09cb7e497d5318b'
  says: the factory runs code 0xf7c87887
  for:
  - upgradeable
- id: f-owner
  call: '0xa1cdd052b5caf354c44c3983b670778bdbe3a232'
  fn: owner()(address)
  is: '0xB7c48f89f1231d81bF555bCa59D09Ddf393D8d1A'
  says: the factory's owner is 0xb7c48f89
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5b61e5b7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VibeTokenProxy 0x5b61e5b7 (token T) delegates every call to the code its factory 0xa1cdd052 names
    through implementation(). At block 26438999 that code is VibeToken 0x39c8aed9. The token was initialized in
    its own storage (slot 0 = 1). permit and delegateBySig recover the signer with OZ 4.x ECDSA. permit requires
    the signer to be the holder; delegateBySig moves the signer''s votes. A zero recovery reverts, and the code
    has no ERC-1271 path. Direct approve and delegate do the same acts without a signature. The factory owner, EOA
    0xb7c48f89, can replace the code with setImplementation. The token is live and has no guard before the recovery.
    Its supply is 1e9 T, and the Uniswap V3 pool 0x51ece60f holds all of it. Rated INFORMATIONAL as PQ-19, signed-shortcut-lost.
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned checks and verified source confirm active ECDSA permit/delegateBySig paths, surviving direct calls, pool holdings and upgrade control; no duplicate covers this address."
  claims: "ae16bb6695592bc8b6a212f416821db492dd661586d1ad0ba1b1a315237c74ea"
related: []
---

## What happens

The T token lets a holder approve a spender or delegate votes with an ECDSA signature, or by a direct call. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. At the block its Uniswap pool holds the whole supply.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0#code) recover the signer with ECDSA and never ask the holder's account.
- [approve and delegate](https://etherscan.io/address/0x5b61e5b7ea4d79877115ff6e1a8e3515c5e175d0#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

This token delegates every call to the code its factory 0xa1cdd052 names through implementation(), at the block VibeToken at 0x39c8aed9; the token was initialized in its own storage. permit (ERC20PermitUpgradeable, lines 56-75) checks the deadline, recovers the signer with ECDSA (line 71), requires it to equal the holder (line 72) and sets the allowance. delegateBySig (ERC20VotesUpgradeable, lines 173-190) recovers the signer and moves that signer's votes (line 189). Under EIP-8151 the recovery returns zero for an account with real code; the ECDSA library treats zero as an invalid signature and reverts (lines 139-141, 26-27), so such a holder's signatures fail. approve and delegate do the same acts for the caller with no signature. Neither isValidSignature selector is in the code. The factory, which runs 0xf7c87887 behind its own proxy, lets its owner 0xb7c48f89 replace the token code with setImplementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with real code: neither isValidSignature selector is in the token code, and permit and delegateBySig have no such branch.
- Ruled out: an unused copy: this address was initialized in its own storage and has a supply of 1e9 T, all held by its Uniswap V3 pool at the block.
- Ruled out: a closed path: permit and delegateBySig have no guard on stored state before the recovery.
- Ruled out: the implementation 0x39c8aed9 is not this card: it was never initialized there and runs behind this token and 0x8e591830, each with its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

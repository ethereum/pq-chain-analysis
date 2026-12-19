---
id: basedtoken-6f8df124-signed-shortcut-lost
format: 2
title: 'Never-started BasedToken: permit stops for holders moving to real code'
status: confirmed
severity: INFORMATIONAL
justification: Only permit is lost, and only for a holder moving to real code; approve stays. The token has no supply
  yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  name: BasedToken
  project: based-bid
  code: verified
  code_url: https://etherscan.io/address/0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If the token is ever started, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  file: src/utils/BasedERC20.sol
  line: 94
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  file: src/utils/BasedERC20.sol
  line: 95
  has: if (signer != owner) revert ERC2612InvalidSigner(signer, owner);
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  file: src/utils/BasedERC20.sol
  lines:
  - 87
  - 97
  has: _approve(owner, spender, value);
  says: permit checks the deadline and signature, then sets the holder's allowance
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve from an ordinary address succeeds at the block
  for:
  - action
  - what
- id: zero-recovery
  source: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery from ecrecover is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 166
  - 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: init-false
  call: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  fn: initialized()(bool)
  is: false
  says: initialize has never run at this address
  for:
  - evidence-2
  - what
- id: supply
  call: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - justification
  - what
- id: name
  call: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  fn: name()(string)
  is: ''
  says: the token has no name yet
  for:
  - notes
- id: owner
  call: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  fn: owner()(address)
  is: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  says: the owner is 0x4e59b448…956c
  for:
  - notes
- id: owner-code
  code: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  is: contract
  bytes: 69
  says: the owner is a 69-byte contract
  for:
  - notes
- id: ctor
  source: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  file: src/RewardTokens/Flash/DividendTokenWithCooldown.sol
  line: 209
  has: constructor() Ownable(msg.sender) {}
  says: the constructor makes its deployer the owner
  for:
  - notes
- id: code-before
  code: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  is: empty
  at: 25832340
  says: the address had no code at block 25,832,340
  for:
  - notes
- id: code-at
  code: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  is: contract
  bytes: 21047
  at: 25832341
  says: the code is in place at block 25,832,341
  for:
  - notes
- id: init-guard
  source: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  file: src/utils/InitOnce.sol
  line: 18
  has: if (_initialized) revert AlreadyInitialized();
  says: the one-shot flag is the only guard on initialize
  for:
  - evidence-2
  - what
- id: init-open
  call: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  data: '0xc23c6bea00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000015800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000158000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: initialize succeeds at the block when called from an arbitrary address
  for:
  - action
  - evidence-2
  - what
- id: init-mints
  source: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  file: src/RewardTokens/Flash/DividendTokenWithCooldown.sol
  lines:
  - 227
  - 256
  has: _mint(msg.sender, _totalSupply);
  says: initialize makes the caller the owner and mints the whole supply to it
  for:
  - notes
- id: no-proxy
  storage: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: ecrecover-gas
  source: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover with no fixed gas amount
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  is: 0
  says: the address holds 0 ETH
  for:
  - notes
- id: team
  source: '0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c'
  file: src/RewardTokens/Flash/DividendTokenWithCooldown.sol
  line: 2
  has: //Created on based.bid
  says: the verified source names based.bid as its launchpad
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6f8df124, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BasedToken 0x6f8df124 (based.bid launchpad, dividend variant with cooldown, verified, not a proxy).
    permit recovers the signer with OZ ECDSA.recover and approves only if it equals the named holder; there is no
    ERC-1271 path. Under EIP-8151 a holder with real code recovers zero, so ECDSA.recover reverts and permit fails;
    approve works without a signature, and an EIP-7702 delegation still recovers. Code is present from block 25,832,341
    (empty at 25,832,340). At block 26,438,999 the token is dormant: initialized() is false, totalSupply 0, name
    empty, holds 0 ETH, and owner() is the 69-byte CREATE2 factory 0x4e59b448. initialize is guarded only by a one-shot
    flag, so any caller can start it, become owner and receive the supply; an eth_call from 0x...dEaD succeeds.
    Rated INFORMATIONAL, signed-shortcut-lost (PQ-19), dormant. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks confirm ECDSA-only permit, surviving direct approve, and an uninitialized token that anyone can start; PQ-19 fits and no duplicate is listed."
  claims: "2196024fff2f4da65bf0d46eb33d2ce8b23c8868c5133c81850d9d48ae6361fd"
related: []
---

## What happens

This BasedToken lets a holder approve a spender by direct call or by an ECDSA-signed permit. It was never initialized and has no supply; anyone can still initialize it. A holder whose account takes real code loses permit; approve and an EIP-7702 delegation keep working.

## Evidence

- [permit](https://etherscan.io/address/0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c#code) approves only when ECDSA recovers the named holder, with no ERC-1271 check; approve sets it directly.
- [initialize](https://etherscan.io/address/0x6f8df1240bad9ff82bdbe50104b91c2dacbb705c#code) has only a one-shot flag, still unset; a call from 0x…dEaD succeeds at the block.

## Reviewer notes

### Mechanism

permit (BasedERC20, lines 78-98) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover and approves only when the recovered address is the holder named in the call. ECDSA.recover calls ecrecover with all remaining gas; a zero recovery returns InvalidSignature (ECDSA lines 142-144) and recover reverts with ECDSAInvalidSignature (lines 166-167). Under EIP-8151 a holder whose account has real code recovers zero, so its permit reverts there; an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the code. approve (ERC20, lines 132-136) sets the same allowance for its caller without a signature; a call from 0x…dEaD returns true at the block. The code appeared at block 25,832,341 (empty at 25,832,340). At block 26,438,999 initialized() is false, totalSupply is 0, name is empty and owner() is the 69-byte contract 0x4e59b448…956c, which the constructor made owner as deployer (DividendTokenWithCooldown line 209). initialize (lines 217-257) is guarded only by the one-shot flag (InitOnce line 18); it makes its caller owner and mints it the whole supply, and an eth_call from 0x…dEaD succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: initialize is open to any caller at the block (an eth_call from 0x…dEaD returns success), so the token can still be started at this address.
- Ruled out: unused implementation: the EIP-1967 implementation slot is empty, the dossier lists no proxy, copy or dependent, and initialize starts the token at this address itself.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount (ECDSA line 142).
- Ruled out: ETH at stake: the address holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

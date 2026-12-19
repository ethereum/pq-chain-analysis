---
id: erc4626deposittoken-4f05a04b-signed-shortcut-lost
format: 2
title: Ammalgam WETH deposit share holders with real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f05a04b81f7a3ff4d9a13061f0c5da3653d126b'
  name: ERC4626DepositToken
  project: ammalgam
  code: verified
  code_url: https://etherscan.io/address/0x4f05a04b81f7a3ff4d9a13061f0c5da3653d126b#code
  copies: 20
  family: 574426a31955fcfa32eff302b645407d
  upgradeable: 'no'
  admin: '0xd3496181d29e5b40fde508e63db9fe19f8221cd5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x4f05a04b81f7a3ff4d9a13061f0c5da3653d126b'
  file: lib/core-v1/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 63
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x4f05a04b81f7a3ff4d9a13061f0c5da3653d126b'
  file: lib/core-v1/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x4f05a04b81f7a3ff4d9a13061f0c5da3653d126b'
  file: lib/core-v1/lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 131
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x4f05a04b81f7a3ff4d9a13061f0c5da3653d126b'
  file: lib/core-v1/contracts/tokens/ERC4626DepositToken.sol
  lines:
  - 52
  - 53
  has: IAmmalgamPair(address(pair)).deposit(receiver);
  says: a deposit sends the depositor's WETH to the pair and credits the receiver
  for:
  - whose
- id: mint
  source: '0x4f05a04b81f7a3ff4d9a13061f0c5da3653d126b'
  file: lib/core-v1/contracts/tokens/ERC4626DepositToken.sol
  line: 27
  has: _mint(to, shares);
  says: shares are minted to the depositor's receiver
  for:
  - whose
- id: name
  call: '0x4f05a04b81f7a3ff4d9a13061f0c5da3653d126b'
  fn: name()(string)
  is: Ammalgam Deposited WETH
  says: the token names itself an Ammalgam deposit of WETH
  for:
  - project
  - what
- id: supply
  call: '0x4f05a04b81f7a3ff4d9a13061f0c5da3653d126b'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares are outstanding at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-4f05a04b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ammalgam WETH deposit token (AMG-WETH, owner the Ammalgam pair): permit uses plain ecrecover
    with no ERC-1271 branch, beside an unrestricted direct approve. Re-rated LOW to INFORMATIONAL, PQ-19: only a
    holder whose account takes real code loses permit. Supply 0 and $0 held at the block, so the card describes
    a dormant token; project slug from on-chain name() and source paths. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol 61-63 recover and compare with owner, no 1271; ERC20.approve 127-131 direct; name Ammalgam Deposited WETH, supply 0"
  claims: "70b7d001ebf3ddf971cbe454b7baa7ca7fe0e00a4783a3a682fbcedcab0866a7"
related: []
---

## What happens

This Ammalgam deposit token for WETH lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No shares are outstanding at this date.

## Evidence

- [permit](https://etherscan.io/address/0x4f05a04b81f7a3ff4d9a13061f0c5da3653d126b#code) recovers the signer with ECDSA and requires it to be the owner; approve takes no signature.

## Reviewer notes

### Mechanism

ERC4626DepositToken inherits ERC20Base, which inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol, lines 44-67) builds the EIP-712 hash, calls ECDSA.recover (ECDSA.sol line 148, ecrecover) and reverts unless the recovered address equals owner, then calls _approve. There is no ERC-1271 branch. ERC20.approve (lines 127-131) sets the same allowance for msg.sender with no signature, so a holder with real code keeps the act through a direct call or its own transaction. Shares are minted by the pair (the owner) through ownerMint to depositors; totalSupply reads the pair's share count for token type 2 (DEPOSIT_Y) and is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: ERC20Permit.permit has none (lines 44-67), and no isValidSignature appears in the verified source.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover through Solidity with all gas (ECDSA.sol line 148).
- Ruled out: a rated issue: nothing else in this token recovers a signature; nothing is locked when permit stops for one holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

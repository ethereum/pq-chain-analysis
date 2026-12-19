---
id: truthcoin-64f48905-signed-shortcut-lost
format: 2
title: TruthCoin permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop, for holders who move to real code; approve still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64f48905c598f62aa86050e94b8b76583dd5d491'
  name: TruthCoin
  code: verified
  code_url: https://etherscan.io/address/0x64f48905c598f62aa86050e94b8b76583dd5d491#code
  copies: 1
  upgradeable: 'no'
  admin: '0x318f08103d304db7e1e34b6b54016ac0bdea1c0c'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve, not permit, from any holder account that moves to real code, the owner's
  included.
evidence_level: source
checks:
- id: permit-recover
  source: '0x64f48905c598f62aa86050e94b8b76583dd5d491'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x64f48905c598f62aa86050e94b8b76583dd5d491'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: a zero recovery becomes InvalidSignature, which recover turns into the ECDSAInvalidSignature revert
  for:
  - justification
  - what
- id: zero-throw
  source: '0x64f48905c598f62aa86050e94b8b76583dd5d491'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: InvalidSignature reverts with ECDSAInvalidSignature
  for:
  - notes
- id: approve
  source: '0x64f48905c598f62aa86050e94b8b76583dd5d491'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 131
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: contract
  source: '0x64f48905c598f62aa86050e94b8b76583dd5d491'
  file: contracts/TruthCoin.sol
  lines:
  - 9
  - 16
  has: _mint(msg.sender, 100000000 * 10 ** decimals());
  says: the token mints its whole supply in the constructor
  for:
  - notes
- id: token-name
  call: '0x64f48905c598f62aa86050e94b8b76583dd5d491'
  fn: name()(string)
  is: TruthCoin
  says: the token's name is TruthCoin
  for:
  - what
- id: supply
  call: '0x64f48905c598f62aa86050e94b8b76583dd5d491'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 100,000,000 TRUTH exist
  for:
  - what
  - whose
- id: owner
  call: '0x64f48905c598f62aa86050e94b8b76583dd5d491'
  fn: owner()(address)
  is: '0x318f08103d304db7e1e34b6b54016ac0bdea1c0c'
  says: the token's owner is 0x318f...1c0c
  for:
  - what
- id: owner-eoa
  code: '0x318f08103d304db7e1e34b6b54016ac0bdea1c0c'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: owner-balance
  call: '0x64f48905c598f62aa86050e94b8b76583dd5d491'
  fn: balanceOf(address)(uint256)
  args:
  - '0x318f08103d304db7e1e34b6b54016ac0bdea1c0c'
  is: '141320315604297630186509'
  says: the owner holds 141,320 TRUTH directly
  for:
  - whose
- id: pool-balance
  call: '0x64f48905c598f62aa86050e94b8b76583dd5d491'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0a373b07ec0807344d3a56be9619b3ed28f024f3'
  is: '94525000000000000000000034'
  says: the Uniswap V3 pool holds 94,525,000 TRUTH, 94.5% of the supply
  for:
  - what
  - whose
- id: pool-slot0
  call: '0x0a373b07ec0807344d3a56be9619b3ed28f024f3'
  fn: slot0()(uint160,int24,uint16,uint16,uint16,uint8,bool)
  is:
  - '3984776849067268810482680324'
  - '-59800'
  - '0'
  - '1'
  - '1'
  - '102'
  - 'true'
  says: the pool's current tick is -59,800, the lower bound of position 986,913
  for:
  - what
  - whose
- id: pool-liquidity
  call: '0x0a373b07ec0807344d3a56be9619b3ed28f024f3'
  fn: liquidity()(uint128)
  is: '4754130598324416024334902'
  says: the pool's in-range liquidity equals that of position 986,913
  for:
  - what
  - whose
- id: position
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: positions(uint256)(uint96,address,address,address,uint24,int24,int24,uint128,uint256,uint256,uint128,uint128)
  args:
  - '986913'
  is:
  - '0'
  - '0x0000000000000000000000000000000000000000'
  - '0x64f48905c598f62aa86050e94b8b76583dd5d491'
  - '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  - '10000'
  - '-59800'
  - '887200'
  - '4754130598324416024334902'
  - '12257077667389615646865721864566695660'
  - '36823757521283530655912634515067980'
  - '0'
  - '0'
  says: position 986,913 is TRUTH/USD1 from tick -59,800 up, with the pool's whole in-range liquidity
  for:
  - what
  - whose
- id: nft-owner
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: ownerOf(uint256)(address)
  args:
  - '986913'
  is: '0xfd235968e65b0990584585763f837a5b5330e6de'
  says: UNCX's V3 locker holds position 986,913
  for:
  - evidence-2
  - what
- id: lock
  call: '0xfd235968e65b0990584585763f837a5b5330e6de'
  fn: getLock(uint256)((uint256,address,address,uint256,address,address,address,address,uint256,uint16,uint256))
  args:
  - '904'
  is:
  - '904'
  - '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  - '0x0a373b07ec0807344d3a56be9619b3ed28f024f3'
  - '986913'
  - '0x318f08103d304db7e1e34b6b54016ac0bdea1c0c'
  - '0x0000000000000000000000000000000000000000'
  - '0x318f08103d304db7e1e34b6b54016ac0bdea1c0c'
  - '0x318f08103d304db7e1e34b6b54016ac0bdea1c0c'
  - '1778626205'
  - '239'
  - '200'
  says: lock 904 holds position 986,913 of that pool for TruthCoin's owner, who also collects its fees
  for:
  - evidence-2
  - what
  - whose
- id: collect-tx
  tx: '0x7e89a6e567ad225ae2dade937d85437c60895218b59e5ab5e61b6950768780e5'
  to: '0xfd235968e65b0990584585763f837a5b5330e6de'
  ok: true
  says: the owner's fee collection through the locker succeeded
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
- who: r-64f48905, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TruthCoin (TRUTH), OZ 5 ERC20Permit: permit is ECDSA only (no ERC-1271); approve stays open;
    no pause, so live. 94.5% of the supply sits in one Uniswap V3 TRUTH/USD1 position, held by the UNCX locker under
    a lock for the token owner (EOA), who also holds 141,320 TRUTH (whose = operator). LOW -> INFORMATIONAL PQ-19,
    liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code establish PQ-19 with a live signed path; brief.md confirms balances, position ownership and collection, and lists no duplicate."
  claims: "8c43db9116e0b63ccd6886c1e43ebdd57638faa86a4f748e65f73d56c6ee07c2"
related: []
---

## What happens

TruthCoin lets holders approve spenders by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Most of its supply sits in a Uniswap pool position that a locker holds for its owner, a plain account.

## Evidence

- [permit](https://etherscan.io/address/0x64f48905c598f62aa86050e94b8b76583dd5d491#code) accepts a signature only when ECDSA recovers the owner; approve sets the caller's allowance with no signature.
- The owner's [fee collection](https://etherscan.io/tx/0x7e89a6e567ad225ae2dade937d85437c60895218b59e5ab5e61b6950768780e5) went through the locker that holds the pool position.

## Reviewer notes

### Mechanism

TruthCoin is a plain OpenZeppelin 5 ERC20 with ERC20Permit and Ownable; the constructor minted 100,000,000 TRUTH to the deployer, and no function mints, pauses or upgrades. permit (ERC20Permit lines 44-67) builds the EIP-712 digest, calls ECDSA.recover and requires the result to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; ECDSA.tryRecover maps a zero recovery to InvalidSignature and recover reverts with ECDSAInvalidSignature() (ECDSA lines 148-151, 172-173). There is no ERC-1271 branch. approve (ERC20 lines 127-131) sets the same allowance for msg.sender with no signature. The path is live: nothing gates permit, and holders have balances. At the block 94,525,000 TRUTH sit in the TRUTH/USD1 Uniswap V3 pool 0x0a37...24f3 (fee 1%). Its only in-range liquidity is position 986,913 (liquidity equal to the pool's), range from tick -59,800 (the current tick) up, so it is all TRUTH, and its liquidity over that range comes to the pool's 94,525,000 TRUTH; UNCX's V3 locker 0xfd23...e6de holds that NFT under lock 904, whose owner and collector are TruthCoin's owner 0x318f...1c0c, an account with no code that also holds 141,320 TRUTH directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit lines 61-64).
- Ruled out: a rated issue: ECDSA.recover calls ecrecover with all remaining gas, and a permit is spent when submitted, so nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no pause or other gate, and holders hold balances at the block, so it is live.
- Ruled out: an implementation for proxies: the constructor sets name, owner and supply at this address, which is the token itself.
- Ruled out: users' money: the pool's TRUTH is in-range liquidity of the position the locker holds for the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

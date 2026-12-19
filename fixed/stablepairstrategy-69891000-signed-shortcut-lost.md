---
id: stablepairstrategy-69891000-signed-shortcut-lost
format: 2
title: Strategy shareholders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by its account having or taking real code; the direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69891000912e94afaf3503f4835e5e4ce43c301b'
  name: StablePairStrategy
  code: verified
  code_url: https://etherscan.io/address/0xdcd5e03a123dc27f295be773475c0b3c4f9427bb#code
  proxy_of: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell SPS holders that permit stops once their account has or takes real code; a direct approve call keeps
  working.
evidence_level: source
checks:
- id: proxy-code
  code: '0x69891000912e94afaf3503f4835e5e4ce43c301b'
  is: contract
  bytes: 82
  says: the address users call runs 82 bytes of code, a minimal beacon proxy
  for:
  - notes
- id: beacon-slot
  storage: '0x69891000912e94afaf3503f4835e5e4ce43c301b'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x000000000000000000000000d1671a8a6b59873148db723ea3d3766324fd1bfa'
  says: its beacon slot names the beacon
  for:
  - notes
- id: beacon-impl
  call: '0xd1671a8a6b59873148db723ea3d3766324fd1bfa'
  fn: implementation()(address)
  is: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  says: the beacon serves the StablePairStrategy implementation
  for:
  - notes
- id: permit-sel
  selector: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code holds the permit function
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  fn: approve(address,uint256)
  says: the deployed code holds a direct approve
  for:
  - evidence-2
  - what
- id: permit-ecrecover
  source: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signature with the ecrecover precompile, passing it all its gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 457
  has: if iszero(eq(mload(returndatasize()), owner))
  says: permit reverts unless the recovered address equals the holder
  for:
  - action
  - evidence-1
  - what
- id: approve-fn
  source: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - what
- id: approve-caller
  source: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 202
  - 203
  has: mstore(0x00, caller())
  says: approve stores the allowance under the caller's own address, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: no-erc1271
  bytecode: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  has: 1626ba7e
  absent: true
  says: the deployed code holds no final isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-erc1271-legacy
  bytecode: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  has: 20c13b0b
  absent: true
  says: the deployed code holds no legacy isValidSignature selector
  for:
  - notes
- id: mint-shares
  source: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  file: src/StablePairStrategy.sol
  lines:
  - 177
  - 183
  has: _mint(msg.sender, shares)
  says: a deposit mints share tokens
  for:
  - what
- id: positions
  call: '0x69891000912e94afaf3503f4835e5e4ce43c301b'
  fn: positionsContract()(address)
  is: '0x8e0a8e0cf1cde9845d426678e6139194fb442e6e'
  says: the strategy holds its liquidity position through this positions contract
  for:
  - what
- id: lending
  call: '0x69891000912e94afaf3503f4835e5e4ce43c301b'
  fn: lendingModule()(address)
  is: '0xe9f1c0e618b615bb3af5f9dab6e197d2dca0bc01'
  says: the strategy lends through this module
  for:
  - what
- id: net-assets
  call: '0x69891000912e94afaf3503f4835e5e4ce43c301b'
  fn: getNetAssets()(int256,int256)
  is:
  - '2326520691364069780805'
  - '-676815044'
  says: 'the strategy''s net position at the block: assets in token0 and net debt in token1'
  for:
  - what
- id: supply
  call: '0x69891000912e94afaf3503f4835e5e4ce43c301b'
  fn: totalSupply()(uint256)
  is: '8107548233059785117'
  says: the share token has 8,107,548,233,059,785,117 raw units outstanding
  for:
  - evidence-3
- id: balance-agent
  call: '0x69891000912e94afaf3503f4835e5e4ce43c301b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa90f96b5fcd5bdc0aae788c0485786b0e546d950'
  is: '7999602865474461023'
  says: the account holding most of the shares holds 7,999,602,865,474,461,023 raw units
  for:
  - evidence-3
- id: agent-code
  code: '0xa90f96b5fcd5bdc0aae788c0485786b0e546d950'
  is: contract
  says: the largest holder's account runs real code, a 100-byte forwarding agent
  for:
  - evidence-3
- id: balance-operator
  call: '0x69891000912e94afaf3503f4835e5e4ce43c301b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
  is: '107945367585324094'
  says: the other holder holds 107,945,367,585,324,094 raw units
  for:
  - evidence-3
- id: operator-delegation
  code: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
  is: delegation
  target: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  says: the other holder's account holds an EIP-7702 delegation
  for:
  - evidence-3
  - what
- id: initial-deposit
  logs: '0x69891000912e94afaf3503f4835e5e4ce43c301b'
  topic: '0x268c2c6d010a7b0a0c1bfa0c35fd165097626036f72cd52f416fbf0f84236940'
  from: 25995482
  to: 25997481
  count: 1
  says: the strategy's first deposit happened in this window, on 2026-09-17
  for:
  - notes
- id: mint-user
  logs: '0x69891000912e94afaf3503f4835e5e4ce43c301b'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 25997482
  to: 25999481
  count: 1
  says: the deposit minting the larger holding landed in this window, on 2026-09-17
  for:
  - evidence-3
- id: last-rebalance
  logs: '0x69891000912e94afaf3503f4835e5e4ce43c301b'
  topic: '0x497a8dbbbd3cd9b798e5665bc28902a6d4d9ada290a0072f4e90ab1ff06262e8'
  from: 26435482
  to: 26437481
  count: 2
  says: the manager rebalanced the position twice in the hours before the block
  for:
  - notes
- id: deposit-tx
  tx: '0xd3d29a4c9218fe6f4ff03b47e2cdca2afa9bb6f7f5d510948b90e635170b8783'
  to: '0xa90f96b5fcd5bdc0aae788c0485786b0e546d950'
  ok: true
  says: the depositor's transaction reached its agent and succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-69891000, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: the share token''s permit recovers with raw ecrecover and compares to the named holder, no
    ERC-1271 path exists, and the direct approve beside it takes no signature, so the PQ-19 migration notice stands
    (INFORMATIONAL); refuter agreed after re-reading the claims at the block.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-19 fits: permit recovers the signature with the raw ecrecover precompile and reverts unless the recovered address equals the named holder (ERC20.sol 448, 454-457), no ERC-1271 selector exists in the deployed code, and a direct approve of the same act stores the allowance under caller() with no signature. A holder whose account takes real code loses the signed path and keeps the direct one, so the migration-notice INFORMATIONAL rating is right. Every check in the folder re-ran ok at the block, the header facts matched, and the largest holders (an agent with real code and a 7702-delegated account) match the evidence."
  claims: "6cc40a013ec15b1f4a2353b4734cc293bb2582e020341ef4ee8f42332d1a5c1d"
related: []
---

## What happens

The vault mints share tokens (SPS) on deposits; its assets sit in an Ekubo position and a lending module. A holder approves a spender with a signed permit or a direct call. At the fork, permit stops for an account with real code; approve keeps working, and a 7702 delegation still recovers.

## Evidence

- [permit](https://etherscan.io/address/0xdcd5e03a123dc27f295be773475c0b3c4f9427bb#code) recovers the signature with the ecrecover precompile and requires the recovered address to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xdcd5e03a123dc27f295be773475c0b3c4f9427bb#code) sets the caller's own allowance without a signature.
- The 8.108 SPS outstanding were minted on 2026-09-17 ([deposit](https://etherscan.io/tx/0xd3d29a4c9218fe6f4ff03b47e2cdca2afa9bb6f7f5d510948b90e635170b8783)): about 8.0 sit with an agent contract (real code) and 0.108 with an EIP-7702-delegated account.

## Reviewer notes

### Mechanism

Users call a minimal 82-byte beacon proxy: its beacon slot names beacon 0xd1671a8a6b59873148db723ea3d3766324fd1bfa, which serves the StablePairStrategy implementation 0xdcd5e03a123dc27f295be773475c0b3c4f9427bb. Deposits go through the router (onlyRouter); deposit mints share tokens (StablePairStrategy.sol lines 177-183), and initialDeposit (lines 141-167) opened the strategy on 2026-09-17. The shares are Solady's ERC20. permit (ERC20.sol lines 389-465) calls the ecrecover precompile with all remaining gas (line 448) and reverts InvalidPermit unless the recovered address equals the owner argument (lines 454-457); it never asks the holder's account, and no isValidSignature selector is in the deployed code. approve (lines 186-209) stores the allowance under caller() with no signature. Under EIP-8151 the recovery returns nothing when the recovered account has real code, so permit reverts for such a holder; an EIP-7702 delegation still recovers. The strategy's owner is the manager behind the beacon, which rebalanced the position 155 times, the last about 5 hours before the block. At the block 8,107,548,233,059,785,117 raw share units are outstanding: 7,999,602,865,474,461,023 with 0xa90f96b5fcd5bdc0aae788c0485786b0e546d950 (a 100-byte forwarding agent, real code) and 107,945,367,585,324,094 with 0x89c56bd7ed04a22d87f9532eee457afedc74a26f (an account holding an EIP-7702 delegation). getNetAssets reads 2,326.52 of token0 and -676.82 of token1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another signed path: a search over the verified source finds the ecrecover precompile only in the share token's permit; no other function takes a signature
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the deployed code, and permit has no such branch (lines 389-465)
- Ruled out: a fixed 3,000-gas recovery: permit calls the precompile with all its remaining gas (line 448), so a fixed gas amount is not the fault here
- Ruled out: the implementation address itself: its constructor disables initializers (StablePairStrategy.sol line 88), it has no owner, router or shares, and users call the beacon proxies; its own row settled not affected
- Ruled out: a second copy: the same beacon also serves proxy 0xb4d23551f93bc9aa8bc7cddb5aa19aa2c3ed490e (same manager as owner, same router, its own shares); it has its own row
- Ruled out: a closed or dormant path: the strategy is live (first deposit and a larger deposit on 2026-09-17, 155 manager rebalances, the last hours before the block), and permit is open to any holder
- Ruled out: a withdrawal changing the holdings: the token's whole event history read in 2,000-block windows from 25,993,482 to the block holds two mints and no withdrawal, and the two balances sum to the supply

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

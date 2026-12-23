---
id: tokenizedstrategy-470e0e04-signed-shortcut-lost
format: 2
title: Yearn stETH Accumulator permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x470e0e048f85cfd72eef325895e02c8d297e7435'
  name: TokenizedStrategy
  project: yearn-finance
  code: verified
  code_url: https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code
  proxy_of: '0xd377919fa87120584b21279a491f82d5265a139c'
  copies: 1
  upgradeable: 'no'
value:
  usd: 4997868
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly; a 7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x470e0e048f85cfd72eef325895e02c8d297e7435'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d377919fa87120584b21279a491f82d5265a139c'
  says: the strategy records TokenizedStrategy 0xd377919f as its implementation
  for:
  - upgradeable
- id: const-impl
  source: '0x470e0e048f85cfd72eef325895e02c8d297e7435'
  file: lib/tokenized-strategy/src/BaseStrategy.sol
  lines:
  - 100
  - 101
  has: 0xD377919FA87120584B21279a491F82D5265A139c;
  says: the implementation address is a constant in the code
  for:
  - upgradeable
- id: fallback
  source: '0x470e0e048f85cfd72eef325895e02c8d297e7435'
  file: lib/tokenized-strategy/src/BaseStrategy.sol
  lines:
  - 485
  - 499
  has: _tokenizedStrategyAddress,
  says: the fallback delegatecalls the constant TokenizedStrategy for every other function
  for:
  - upgradeable
  - what
- id: permit-fn
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  line: 3297
  has: function permit(
  says: permit is defined in TokenizedStrategy
  for:
  - what
- id: permit-recover
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  line: 3311
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  lines:
  - 3335
  - 3338
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be non-zero and equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  line: 3340
  has: _approve(_strategyStorage(), recoveredAddress, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - notes
- id: approve
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  lines:
  - 3080
  - 3082
  has: _approve(_strategyStorage(), msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-permit
  selector: '0xd377919fa87120584b21279a491f82d5265a139c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation
  for:
  - notes
- id: sel-approve
  selector: '0xd377919fa87120584b21279a491f82d5265a139c'
  fn: approve(address,uint256)
  says: approve is in the deployed implementation
  for:
  - notes
- id: no-1271
  bytecode: '0xd377919fa87120584b21279a491f82d5265a139c'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd377919fa87120584b21279a491f82d5265a139c'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: name
  call: '0x470e0e048f85cfd72eef325895e02c8d297e7435'
  fn: name()(string)
  is: stETH Accumulator
  says: the strategy is named stETH Accumulator
  for:
  - notes
- id: not-shutdown
  call: '0x470e0e048f85cfd72eef325895e02c8d297e7435'
  fn: isShutdown()(bool)
  is: false
  says: the strategy is not shut down
  for:
  - notes
- id: supply
  call: '0x470e0e048f85cfd72eef325895e02c8d297e7435'
  fn: totalSupply()(uint256)
  is: '2730804674981936886101'
  says: 2,730.80 shares exist
  for:
  - what
  - whose
- id: assets
  call: '0x470e0e048f85cfd72eef325895e02c8d297e7435'
  fn: totalAssets()(uint256)
  is: '2782628832984742577610'
  says: the shares are backed by 2,782.63 WETH of assets
  for:
  - notes
- id: steth-held
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x470e0e048f85cfd72eef325895e02c8d297e7435'
  is: '2782970516205109117390'
  says: the strategy holds 2,782.97 stETH
  for:
  - whose
- id: vault-shares
  call: '0x470e0e048f85cfd72eef325895e02c8d297e7435'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc56413869c6cdf96496f2b1ef801fedbdfa7ddb0'
  is: '2730704674981936886101'
  says: the WETH-1 yVault holds 2,730.70 of the shares
  for:
  - what
  - whose
- id: vault-name
  call: '0xc56413869c6cdf96496f2b1ef801fedbdfa7ddb0'
  fn: name()(string)
  is: WETH-1 yVault
  says: the holder is Yearn's WETH-1 vault
  for:
  - what
  - whose
- id: vault-open
  call: '0xc56413869c6cdf96496f2b1ef801fedbdfa7ddb0'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: '9989425840103839442860'
  says: the vault accepts WETH deposits from any address
  for:
  - whose
- id: closed-deposits
  call: '0x470e0e048f85cfd72eef325895e02c8d297e7435'
  fn: openDeposits()(bool)
  is: false
  says: deposits into the strategy are limited to its allow list
  for:
  - notes
- id: vault-allowed
  call: '0x470e0e048f85cfd72eef325895e02c8d297e7435'
  fn: allowed(address)(bool)
  args:
  - '0xc56413869c6cdf96496f2b1ef801fedbdfa7ddb0'
  is: true
  says: the vault is on the strategy's deposit allow list
  for:
  - notes
- id: vault-code
  code: '0xc56413869c6cdf96496f2b1ef801fedbdfa7ddb0'
  is: contract
  says: the vault is a contract, not a key holder
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-470e0e04, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: Yearn TokenizedStrategy ''stETH Accumulator'', the family''s copy in use
    (the dormant 0xb5f4...cfd has its own card). Its fallback delegatecalls TokenizedStrategy 0xd377...139c, whose
    permit checks only the ECDSA-recovered owner (no ERC-1271); approve works directly. Upgradeable no (implementation
    is a constant, BaseStrategy 100-101, no upgradeTo; stated with checks). Holds 2,782.97 stETH; Yearn''s WETH-1
    vault holds 2,730.70 of 2,730.80 shares for its depositors: users. INFORMATIONAL PQ-19, as the row was added.
    Refuter agreed with no objection; reader read the sheet.'
related: []
---

## What happens

This Yearn strategy's shares let a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps the signature working. Yearn's WETH-1 vault, a contract, holds almost all shares.

## Evidence

- [permit](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) requires the recovered signer to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The strategy's fallback (BaseStrategy.sol line 485) delegatecalls TokenizedStrategy at a constant address, 0xd377919f (lines 100-101), so the share token's code cannot be replaced. permit (TokenizedStrategy.sol lines 3297-3342) checks the deadline, recovers the signer with the ecrecover precompile over the EIP-712 Permit hash and the owner's nonce (line 3311), requires it to be non-zero and equal to the owner (lines 3335-3338), then sets the allowance (line 3340). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; a 7702 delegation still recovers. approve (lines 3080-3082) sets the caller's own allowance with no signature, so the same act stays open by a direct call. At the block the strategy is not shut down, has 2,730.80 shares over 2,782.63 WETH of assets and holds 2,782.97 stETH. Yearn's WETH-1 vault (3.0.2), which takes WETH deposits from any address, holds 2,730.70 of the shares; deposits into the strategy are not open and the vault is on its allow list. The vault is a contract and does not sign permits, so today the notice concerns the other holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: permit calls only ecrecover (line 3311), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: another signed path: permit holds the only ecrecover in TokenizedStrategy, and the strategy's own source has none.
- Ruled out: a shutdown or pause: isShutdown() is false at the block, and neither approve nor permit has a modifier.
- Ruled out: the copy 0xb5f4b341 of the same code has its own card; this card is this strategy alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

---
id: tokenizedstrategy-8041ba59-signed-shortcut-lost
format: 2
title: Aera Strategy permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  name: TokenizedStrategy
  code: verified
  code_url: https://etherscan.io/address/0x975304c676eb3dc86cd336138328e107a95eaa50#code
  proxy_of: '0x975304c676eb3dc86cd336138328e107a95eaa50'
  copies: 1
  upgradeable: 'no'
value:
  usd: 370067
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000975304c676eb3dc86cd336138328e107a95eaa50'
  says: the strategy records TokenizedStrategy 0x975304c6 as its implementation
  for:
  - upgradeable
- id: const-impl
  source: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  file: src/tokenisedStrategy/BaseStrategy.sol
  line: 101
  has: address public constant tokenizedStrategyAddress = 0x975304C676eB3dc86CD336138328E107A95EaA50;
  says: the implementation address is a constant in the code
  for:
  - upgradeable
- id: fallback
  source: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  file: src/tokenisedStrategy/BaseStrategy.sol
  lines:
  - 472
  - 488
  has: delegatecall(gas(), _tokenizedStrategyAddress, 0, calldatasize(), 0, 0)
  says: the fallback delegatecalls the constant TokenizedStrategy for every other function
  for:
  - upgradeable
  - what
- id: permit-fn
  source: '0x975304c676eb3dc86cd336138328e107a95eaa50'
  file: src/tokenisedStrategy/TokenizedStrategy.sol
  line: 1934
  has: function permit(
  says: permit is defined in TokenizedStrategy
  for:
  - what
- id: permit-recover
  source: '0x975304c676eb3dc86cd336138328e107a95eaa50'
  file: src/tokenisedStrategy/TokenizedStrategy.sol
  line: 1948
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x975304c676eb3dc86cd336138328e107a95eaa50'
  file: src/tokenisedStrategy/TokenizedStrategy.sol
  lines:
  - 1972
  - 1975
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be non-zero and equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x975304c676eb3dc86cd336138328e107a95eaa50'
  file: src/tokenisedStrategy/TokenizedStrategy.sol
  line: 1977
  has: _approve(_strategyStorage(), recoveredAddress, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - notes
- id: approve
  source: '0x975304c676eb3dc86cd336138328e107a95eaa50'
  file: src/tokenisedStrategy/TokenizedStrategy.sol
  lines:
  - 1717
  - 1720
  has: _approve(_strategyStorage(), msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: shutdown-deposits
  source: '0x975304c676eb3dc86cd336138328e107a95eaa50'
  file: src/tokenisedStrategy/TokenizedStrategy.sol
  lines:
  - 849
  - 861
  has: if (S.shutdown) return 0;
  says: a shutdown only stops deposits and mints
  for:
  - notes
- id: sel-permit
  selector: '0x975304c676eb3dc86cd336138328e107a95eaa50'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation
  for:
  - notes
- id: sel-approve
  selector: '0x975304c676eb3dc86cd336138328e107a95eaa50'
  fn: approve(address,uint256)
  says: approve is in the deployed implementation
  for:
  - notes
- id: no-1271
  bytecode: '0x975304c676eb3dc86cd336138328e107a95eaa50'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x975304c676eb3dc86cd336138328e107a95eaa50'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: name
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  fn: name()(string)
  is: Aera Strategy
  says: the strategy is named Aera Strategy
  for:
  - notes
- id: symbol
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  fn: symbol()(string)
  is: ysWBTC
  says: the share symbol is ysWBTC
  for:
  - notes
- id: asset
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  fn: asset()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: the strategy's asset is WBTC
  for:
  - notes
- id: not-shutdown
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  fn: isShutdown()(bool)
  is: 'false'
  says: the strategy is not shut down
  for:
  - notes
- id: vault-api
  call: '0x8db2350d78abc13f5673a411d4700bcf87864dde'
  fn: apiVersion()(string)
  is: 3.0.2
  says: the swBTC vault reports Yearn vault API 3.0.2
  for:
  - notes
- id: management
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  fn: management()(address)
  is: '0x20fdf47509c5efc0e1101e3ce443691781c17f90'
  says: the strategy's management at the block
  for:
  - notes
- id: supply
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  fn: totalSupply()(uint256)
  is: '575603502'
  says: 575,603,502 shares exist
  for:
  - what
- id: assets
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  fn: totalAssets()(uint256)
  is: '575603502'
  says: the shares are backed by 575,603,502 WBTC units
  for:
  - notes
- id: wbtc-held
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  is: '575603502'
  says: the strategy holds 5.75603502 WBTC itself
  for:
  - notes
- id: vault-yearn
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  fn: vaultYearn()(address)
  is: '0x8db2350d78abc13f5673a411d4700bcf87864dde'
  says: the strategy's deposit-allowed vault is 0x8db2350d
  for:
  - notes
- id: vault-shares
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8db2350d78abc13f5673a411d4700bcf87864dde'
  is: '575603502'
  says: the swBTC vault holds all 575,603,502 shares
  for:
  - what
  - whose
- id: vault-name
  call: '0x8db2350d78abc13f5673a411d4700bcf87864dde'
  fn: name()(string)
  is: swBTC
  says: the holder is the vault named swBTC
  for:
  - what
- id: vault-code
  code: '0x8db2350d78abc13f5673a411d4700bcf87864dde'
  is: contract
  says: the vault is a contract, not a key holder
  for:
  - what
- id: vault-supply
  call: '0x8db2350d78abc13f5673a411d4700bcf87864dde'
  fn: totalSupply()(uint256)
  is: '575603502'
  says: the swBTC vault has 575,603,502 shares of its own outstanding
  for:
  - whose
- id: mgmt-swbtc
  call: '0x8db2350d78abc13f5673a411d4700bcf87864dde'
  fn: balanceOf(address)(uint256)
  args:
  - '0x20fdf47509c5efc0e1101e3ce443691781c17f90'
  is: '186962'
  says: the strategy's management holds 186,962 of the 575,603,502 swBTC; other holders own the rest
  for:
  - whose
- id: vault-limit
  call: '0x8db2350d78abc13f5673a411d4700bcf87864dde'
  fn: deposit_limit()(uint256)
  is: '0'
  says: the swBTC vault takes no new deposits at the block
  for:
  - notes
- id: dep-limit
  source: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  file: src/tokenisedStrategy/AeraStrategy.sol
  lines:
  - 134
  - 137
  has: if (_owner == vaultYearn) return type(uint256).max;
  says: only vaultYearn may receive deposits
  for:
  - what
- id: pre-deposit
  source: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  file: src/tokenisedStrategy/AeraStrategy.sol
  lines:
  - 145
  - 147
  has: require(msg.sender == receiver, "!msg.sender");
  says: the depositor must be the receiver
  for:
  - what
- id: maxdep-other
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '0'
  says: any other account can deposit nothing
  for:
  - what
- id: perf-fee
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  fn: performanceFee()(uint16)
  is: '0'
  says: no fee shares are minted on reports
  for:
  - what
- id: fee-set
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  data: '0xaa290e6d00000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x20fdf47509c5efc0e1101e3ce443691781c17f90'
  is: 0x
  says: management can set a 10% performance fee
  for:
  - what
- id: fee-to
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  data: '0x6a5f1aa2000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x20fdf47509c5efc0e1101e3ce443691781c17f90'
  is: 0x
  says: management can send fee shares to any address, here 0x...dead
  for:
  - what
- id: fee-to-other
  call: '0x8041ba598f0e656ebe80c67289efb42c09e86ae3'
  fn: setPerformanceFeeRecipient(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '!management'
  says: no one else can set the fee recipient
  for:
  - what
- id: fee-mint
  source: '0x975304c676eb3dc86cd336138328e107a95eaa50'
  file: src/tokenisedStrategy/TokenizedStrategy.sol
  lines:
  - 1133
  - 1135
  has: S.performanceFeeRecipient,
  says: a report mints the fee shares to the fee recipient
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8041ba59, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: key-state / what-3: the card says the swBTC vault holds all shares but not that no account with
    a key can get any: only the swBTC vault can deposit (AeraStrategy 134-137, 145-147; maxDeposit of any other
    account is 0) and the performance fee is 0. Keep the INFORMATIONAL PQ-19 notice, but state that dormancy: today
    no holder can migrate, and permit matters only if management (Safe 0x20fd...7f90) pays fee shares to a key holder
    or the vault moves shares out. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: Aera Strategy (ysWBTC), a Yearn V3 strategy on TokenizedStrategy 0x9753...aa50
    (constant; not upgradeable). permit requires ecrecover == owner, no ERC-1271; approve does the same act. INFORMATIONAL
    PQ-19, liveness. Only the swBTC vault holds shares or can deposit and the performance fee is 0, so no key holder
    holds shares today; reopened after the PR #128 verifier judged this not-affected: management 0x20fd...7f90 can
    set a performance fee and send its shares to any address (both simulated; others revert !management; report
    mints to the recipient, lines 1133-1135), so key holders can come to hold shares. The card now states that route.
    Refuter agreed except the missing who-holds sentence, added earlier.'
related: []
---

## What happens

Its shares are approved by an ECDSA-signed permit or by calling approve. A holder with real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. Only the swBTC vault, a contract, holds shares or can deposit; management can turn on fee shares to any address.

## Evidence

- [permit](https://etherscan.io/address/0x975304c676eb3dc86cd336138328e107a95eaa50#code) requires the recovered signer to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The strategy's fallback (BaseStrategy.sol lines 472-488) delegatecalls TokenizedStrategy at a constant address, 0x975304c6 (line 101), which the constructor also writes into the EIP-1967 slot for explorers; no function changes it, so the share token's code cannot be replaced. permit (TokenizedStrategy.sol lines 1934-1979) checks the deadline, recovers the signer with the ecrecover precompile over the EIP-712 Permit hash and the owner's nonce (line 1948), requires it to be non-zero and equal to the owner (lines 1972-1975), then sets the allowance (line 1977). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; an EIP-7702 delegation still recovers. approve (lines 1717-1720) sets the caller's own allowance with no signature, so the same act stays open by a direct call. Neither has a modifier, and the strategy's own code (AeraStrategy, BaseHooks) overrides neither. At the block the strategy is not shut down; shutdownStrategy only stops deposits. Deposits are limited to the swBTC vault (availableDepositLimit, AeraStrategy.sol lines 134-137), which holds all 575,603,502 shares (5.75603502 WBTC, all held by the strategy itself). The swBTC vault (Yearn vault API 3.0.2, deposit_limit 0 at the block) holds them for its own holders; the strategy's management holds 186,962 of its 575,603,502 swBTC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: permit calls only ecrecover (line 1948), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: another signed path: permit holds the only ecrecover in TokenizedStrategy, and the strategy's own source has none.
- Ruled out: a shutdown or pause that closes approve or permit: isShutdown() is false at the block, shutdownStrategy only blocks deposits and mints (TokenizedStrategy.sol lines 849-861), and neither approve nor permit has a modifier.
- Ruled out: the shared TokenizedStrategy 0x975304c676eb3dc86cd336138328e107a95eaa50 is implementation code proposed for removal in this review; this strategy is the address in use that runs it.
- Ruled out: a conflict with the filed Yearn TokenizedStrategy permit cards (for example 0x470e0e048f85cfd72eef325895e02c8d297e7435): none; they file the same INFORMATIONAL notice with permit and approve at the same lines of their implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

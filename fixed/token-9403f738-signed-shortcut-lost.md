---
id: token-9403f738-signed-shortcut-lost
format: 2
title: Owner loses its signed trading switch once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner loses only the signed way by moving to real code; it can still set swapEnabled directly
  and rotate its key.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4ede879ff89348407fa6d14d8d4e0abf70e969ae'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call updateSwapEnabled to set the swap flag, or use transferOwnership for a new owner key, before the owner's
  account takes real code.
evidence_level: source
checks:
- id: sigfn
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  line: 603
  has: function openTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: openTradingWithPermit is external and takes an ECDSA signature, with no caller check
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  lines:
  - 630
  - 631
  has: address sender = ecrecover(digest, v, r, s); require(sender == owner(), "Invalid signature");
  says: the signer is recovered with ecrecover and must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: sets
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  lines:
  - 633
  - 634
  has: tradingActive = true; swapEnabled = true;
  says: a valid signature sets tradingActive and swapEnabled to true
  for:
  - evidence-1
  - what
- id: valid
  call: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: openTradingWithPermit(uint8,bytes32,bytes32)()
  args:
  - 27
  - '0x08128f8b051d8de6edfff90519ed11832a0031e535858e9ef483a1ecba99f9fc'
  - '0x5f3337419d73e7f96e1919cf7e12d3ba2ad87dd38eb6ceca31d384758f2021e9'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: []
  says: with the owner slot set to a test key, its signature is accepted
  for:
  - evidence-1
  - what
- id: invalid
  call: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: openTradingWithPermit(uint8,bytes32,bytes32)()
  args:
  - 27
  - '0x08128f8b051d8de6edfff90519ed11832a0031e535858e9ef483a1ecba99f9fc'
  - '0x5f3337419d73e7f96e1919cf7e12d3ba2ad87dd38eb6ceca31d384758f2021e9'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: the same signature is refused at the block, where the owner is another address
  for:
  - evidence-1
- id: direct-fn
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  lines:
  - 591
  - 597
  has: function enableTrading() external onlyOwner {
  says: enableTrading is the owner-only direct call
  for:
  - evidence-2
  - what
- id: enable-liq
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  line: 593
  has: 'uniswapRouter.addLiquidityETH{value: address(this).balance}(address(this),balanceOf(address(this)),0,0,owner(),block.timestamp);'
  says: enableTrading adds liquidity with the contract's ETH balance before setting the flags
  for:
  - evidence-2
  - what
- id: direct-sets
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  lines:
  - 595
  - 596
  has: tradingActive = true; swapEnabled = true;
  says: enableTrading sets the same two flags
  for:
  - evidence-2
  - what
- id: enable-reverts
  call: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: enableTrading()()
  from: '0x4ede879ff89348407fa6d14d8d4e0abf70e969ae'
  reverts_with: ds-math-sub-underflow
  says: the owner's enableTrading call reverts at the block
  for:
  - evidence-2
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-2
  - what
- id: update-fn
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  lines:
  - 655
  - 657
  has: function updateSwapEnabled(bool enabled) external onlyOwner { swapEnabled = enabled; }
  says: updateSwapEnabled is owner-only and sets swapEnabled directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-works
  call: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: updateSwapEnabled(bool)()
  args:
  - true
  from: '0x4ede879ff89348407fa6d14d8d4e0abf70e969ae'
  is: []
  says: the owner's updateSwapEnabled(true) call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: trading-off
  call: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: tradingActive()(bool)
  is: false
  says: tradingActive reads false at the block
  for:
  - evidence-3
  - what
- id: swap-off
  call: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: swapEnabled()(bool)
  is: false
  says: swapEnabled reads false at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: owner()(address)
  is: '0x4ede879ff89348407fa6d14d8d4e0abf70e969ae'
  says: the owner whose signature the permit accepts at the block
  for:
  - action
  - evidence-3
  - what
- id: owner-slot
  storage: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  slot: 5
  is: '0x0000000000000000000000004ede879ff89348407fa6d14d8d4e0abf70e969ae'
  says: slot 5 holds the owner the signature is compared with
  for:
  - notes
- id: owner-code
  code: '0x4ede879ff89348407fa6d14d8d4e0abf70e969ae'
  is: delegation
  target: '0x08bf3aa11cf3063ae49c9383e74eb72b3329aa24'
  says: the owner's account holds an EIP-7702 delegation, not real code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x4ede879ff89348407fa6d14d8d4e0abf70e969ae'
  is: 210
  says: the owner's account has sent 210 transactions
  for:
  - notes
- id: rotate
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  lines:
  - 37
  - 40
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership replaces the owner and is owner-only
  for:
  - action
  - justification
- id: ownable
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  lines:
  - 28
  - 31
  has: 'modifier onlyOwner() { require(owner() == _msgSender(), "Ownable: caller is not the owner"); _; }'
  says: onlyOwner admits only the current owner
  for:
  - action
  - justification
- id: no-1271
  selector: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no final ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  selector: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - what
- id: limits-off
  call: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: limitsInEffect()(bool)
  is: false
  says: limitsInEffect reads false at the block
  for:
  - notes
- id: limits-src
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  lines:
  - 651
  - 653
  has: function _removeLimits() private { limitsInEffect = false; }
  says: _removeLimits sets limitsInEffect to false
  for:
  - notes
- id: limits-init
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  line: 579
  has: _removeLimits();
  says: the constructor calls _removeLimits
  for:
  - notes
- id: limits-use
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  lines:
  - 765
  - 772
  has: if (limitsInEffect) { if (from != owner() && to != owner() && to != address(0) && to != address(0xdead) &&
    !swapping) { if (!tradingActive) {
  says: the tradingActive check sits inside the limitsInEffect block
  for:
  - notes
- id: swap-use
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  lines:
  - 792
  - 797
  has: if (canSwap && swapEnabled && !swapping && !ammPairs[from] && !isExcludedFromFees[from] && !isExcludedFromFees[to])
    {
  says: swapEnabled only gates the swapBack call in _transfer
  for:
  - notes
- id: swapback
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  lines:
  - 696
  - 700
  has: uint256 totalTokensToSwap = tokensForMarket + tokensForDev; bool success; if (contractBalance == 0 || totalTokensToSwap
    == 0) return;
  says: swapBack returns early while tokensForMarket and tokensForDev are zero
  for:
  - notes
- id: takefee
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  lines:
  - 808
  - 810
  has: uint256 fee = 0; takeFee = false; if (takeFee) {
  says: fees are never taken, so the swap buckets stay zero
  for:
  - notes
- id: total-supply
  call: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: totalSupply()(uint256)
  is: '1000000000000000000'
  says: the total supply is 1e18 base units
  for:
  - notes
- id: held
  call: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  is: '1000000000000000000'
  says: the contract holds the whole 1e18 supply
  for:
  - notes
- id: pair-bal
  call: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x458531e08729fa81eba6abca6af8935acd2857c5'
  is: '0'
  says: the Uniswap pair holds no tokens
  for:
  - notes
- id: pair-reserves
  call: '0x458531e08729fa81eba6abca6af8935acd2857c5'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 0
  - 0
  - 0
  says: the Uniswap pair has no reserves
  for:
  - notes
- id: receive
  source: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  file: contracts/ttt.sol
  line: 583
  has: receive() external payable {}
  says: the contract can receive ETH
  for:
  - notes
- id: no-upgrade
  selector: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - notes
- id: no-upgrade-call
  selector: '0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9403f738-1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Token 0x9403f738: openTradingWithPermit (contracts/ttt.sol 603-635) recovers with ecrecover (630),
    requires recovery == owner() (631) and sets tradingActive and swapEnabled (633-634); no ERC-1271 selector. The
    owner keeps direct owner-only calls for the flags (updateSwapEnabled 655-657 works from the owner; enableTrading
    591-597 sets the same flags but reverts at the block because the contract holds 0 ETH and addLiquidityETH uses
    balance 0) and transferOwnership (37-40) rotates the owner key, so the row moves from rotate-signer-before-migrating
    to signed-shortcut-lost (PQ-19, INFORMATIONAL). At the block owner() is 0x4ede879ff89348407fa6d14d8d4e0abf70e969ae
    (slot 5), an EIP-7702 delegated account (nonce 210, not real code); both flags read false; limitsInEffect false
    so the tradingActive check in _transfer is skipped. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: openTradingWithPermit (contracts/ttt.sol 603-635) recovers with ecrecover (630), requires the recovery to equal owner() (631), and sets tradingActive and swapEnabled (633-634); no ERC-1271 selector exists. enableTrading (591-597, onlyOwner) sets the same flags but reverts at the block (0 ETH, addLiquidityETH with balance 0); updateSwapEnabled (655-657, onlyOwner) sets swapEnabled directly and succeeds from the owner; transferOwnership (37-40) rotates owner(). owner() 0x4ede879f... is an EIP-7702 delegated account (nonce 210), both flags read false. Pattern PQ-19 signed-shortcut-lost INFORMATIONAL fits (the old PQ-17 root issue was wrong); no other finding for this address."
  claims: "85743f8fe95da19ffa6f751e90452c10394f3314203cc1f194cbdfea0f4c9688"
related: []
---

## What happens

Anyone can set the trading and swap flags with the owner's signature; the owner can call enableTrading. Both flags are off and it holds no ETH, so enableTrading reverts; updateSwapEnabled works for the owner. Real code at the owner's account stops the signed path; an EIP-7702 delegation keeps it.

## Evidence

- The [verified source](https://etherscan.io/address/0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc#code) recovers the signer with ecrecover, requires it to equal owner(), and sets both flags.
- [enableTrading](https://etherscan.io/address/0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc#code) sets the same flags for the owner directly but reverts at the block with no ETH held; updateSwapEnabled works for the owner.
- The [owner](https://etherscan.io/address/0x4ede879ff89348407fa6d14d8d4e0abf70e969ae) holds an EIP-7702 delegation, not real code; both flags read false at the block.

## Reviewer notes

### Mechanism

openTradingWithPermit (lines 603-635) builds a fixed EIP-712 digest (name 'Trading Token', content 'Enable Trading', nonce 0), recovers the signer with Solidity's ecrecover (line 630), requires it to equal owner() (line 631) or reverts 'Invalid signature', then sets tradingActive and swapEnabled to true (lines 633-634). It has no ERC-1271 branch. enableTrading (lines 591-597, onlyOwner) sets the same two flags but first calls addLiquidityETH with address(this).balance (line 593); the contract holds 0 ETH and the pair has no reserves, so the call reverts ds-math-sub-underflow. updateSwapEnabled (lines 655-657, onlyOwner) sets swapEnabled directly and succeeds from the owner. transferOwnership (lines 37-40, onlyOwner) replaces owner(). At the block owner() is 0x4ede879ff89348407fa6d14d8d4e0abf70e969ae (slot 5), an account whose code is an EIP-7702 delegation to 0x08bf3aa11cf3063ae49c9383e74eb72b3329aa24 with nonce 210. Both flags read false; limitsInEffect reads false (constructor _removeLimits, lines 579 and 651-653), so the tradingActive check in _transfer (lines 765-772) is skipped, and swapBack returns early while tokensForMarket+tokensForDev is 0 (lines 696-700; takeFee is set false at line 809). The contract holds its whole 1e18 supply and 0 ETH; the pair holds 0. Under EIP-8151 ecrecover returns nothing once the recovered account has real code, so an owner account with real code fails the compare; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: openTradingWithPermit has no isValidSignature call (lines 603-635), and neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a key-rotation notice: the owner keeps owner-only direct calls for the same flags (enableTrading, lines 591-597; updateSwapEnabled, lines 655-657). enableTrading reverts at the block only because the contract holds no ETH (line 593 adds liquidity with address(this).balance, which reads 0), not on an access or signature guard; updateSwapEnabled succeeds from the owner.
- Ruled out: a rated issue that breaks with nobody migrating: the recovery is Solidity's ecrecover built-in at line 630, which forwards all gas (not a fixed amount), and no signature is checked later after another party acted on it.
- Ruled out: a closed path: both flags read false at the block and the owner is a live account (nonce 210) whose EIP-7702 delegation still recovers; with the owner slot set to a test key, its signature is accepted.
- Ruled out: a proxy or implementation contract: the tool read no proxy and the runtime code has no upgradeTo or upgradeToAndCall selector; this address is the deployed token itself.
- Ruled out: a value at stake: the contract holds its own 1e18 supply and 0 ETH; the pair holds 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

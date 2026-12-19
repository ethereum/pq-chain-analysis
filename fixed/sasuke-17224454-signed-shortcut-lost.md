---
id: sasuke-17224454-signed-shortcut-lost
format: 2
title: Sasuke's owner loses its signed trading switch if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner loses only the signed way, by moving its account to real code; the direct enableTrading
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17224454b3d3ab5f64184415aa469ba591d24c86'
  name: Sasuke
  code: verified
  code_url: https://etherscan.io/address/0x17224454b3d3ab5f64184415aa469ba591d24c86#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfef83de96bb0ae14d6f25bf05d11536207fb2904'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Enable trading with a direct enableTrading call from the owner's account if it takes real code; its signed
  message stops counting.
evidence_level: source
checks:
- id: permit-fn
  source: '0x17224454b3d3ab5f64184415aa469ba591d24c86'
  file: Sasuke.sol
  line: 645
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: enableTradingWithPermit is external and takes an ECDSA signature, with no check on the caller
  for:
  - evidence-1
  - what
- id: recover
  source: '0x17224454b3d3ab5f64184415aa469ba591d24c86'
  file: Sasuke.sol
  lines:
  - 672
  - 673
  has: require(sender == owner(), "Invalid signature");
  says: the signature is recovered with ecrecover and must come from the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x17224454b3d3ab5f64184415aa469ba591d24c86'
  file: Sasuke.sol
  lines:
  - 675
  - 676
  has: TradingisActive = true;
  says: the signed path enables trading
  for:
  - evidence-2
  - what
- id: enable-direct
  source: '0x17224454b3d3ab5f64184415aa469ba591d24c86'
  file: Sasuke.sol
  lines:
  - 640
  - 643
  has: function enableTrading() external onlyOwner {
  says: enableTrading lets the owner set the same flags directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: trading-off
  call: '0x17224454b3d3ab5f64184415aa469ba591d24c86'
  fn: TradingisActive()(bool)
  is: false
  says: trading has not been enabled at the block
  for:
  - what
- id: owner
  call: '0x17224454b3d3ab5f64184415aa469ba591d24c86'
  fn: owner()(address)
  is: '0xfef83de96bb0ae14d6f25bf05d11536207fb2904'
  says: the owner whose signature is checked
  for:
  - action
  - what
- id: owner-eoa
  code: '0xfef83de96bb0ae14d6f25bf05d11536207fb2904'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
- id: owner-live
  nonce: '0xfef83de96bb0ae14d6f25bf05d11536207fb2904'
  min: 61
  says: the owner's key has sent transactions
  for:
  - action
- id: owner-balance
  call: '0x17224454b3d3ab5f64184415aa469ba591d24c86'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfef83de96bb0ae14d6f25bf05d11536207fb2904'
  is: '1000000000000000000000000000'
  says: the owner holds all the tokens
  for:
  - what
- id: supply
  call: '0x17224454b3d3ab5f64184415aa469ba591d24c86'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1,000,000,000 tokens
  for:
  - what
- id: no-1271
  selector: '0x17224454b3d3ab5f64184415aa469ba591d24c86'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x17224454b3d3ab5f64184415aa469ba591d24c86'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: pair
  call: '0x17224454b3d3ab5f64184415aa469ba591d24c86'
  fn: uniswapV2Pair()(address)
  is: '0x281a6356bf48da581e0c407914de52ea81a47e20'
  says: the token's Uniswap pair
  for:
  - notes
- id: pair-empty
  call: '0x17224454b3d3ab5f64184415aa469ba591d24c86'
  fn: balanceOf(address)(uint256)
  args:
  - '0x281a6356bf48da581e0c407914de52ea81a47e20'
  is: '0'
  says: the pair holds none of the token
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
- who: r-17224454, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Sasuke token: enableTradingWithPermit accepts the owner''s ECDSA signature and only sets the trading
    and swap flags; the owner-only enableTrading sets the same two flags by a direct call. An owner whose account
    moves to real code loses only the signed route, so the row moves to signed-shortcut-lost: INFORMATIONAL, PQ-19
    (was LOW, rotate-signer-before-migrating). At block 26,438,999 trading is off, the owner (no code, nonce 61)
    holds the whole 1e27 supply, the pair holds none and the contract 0 ETH; whose stays empty. The refuter agreed,
    including on the move; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enableTradingWithPermit (Sasuke.sol:672-673) recovers owner() via ecrecover; enableTrading (640-643) sets the same flags directly; trading off and owner a live EOA at block"
  claims: "764dc5c7e07dd0238313628e913a766ece6228457e16dacf2e2cf313a800319a"
related: []
---

## What happens

The owner enables trading by calling enableTrading, or anyone can enable it with the owner's ECDSA signature of a fixed message. Trading is still off and the owner holds the whole supply. An owner account with real code loses the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x17224454b3d3ab5f64184415aa469ba591d24c86#code) recovers the signer with ECDSA and requires it to equal the owner.
- [enableTrading](https://etherscan.io/address/0x17224454b3d3ab5f64184415aa469ba591d24c86#code) sets the same two flags when the owner calls it directly, without a signature.

## Reviewer notes

### Mechanism

enableTradingWithPermit (Sasuke.sol, lines 645-677) builds an EIP-712 digest of a fixed message ('Enable Trading', nonce 0), recovers it with the ecrecover built-in (line 672) and requires the result to equal owner() (line 673); it then sets TradingisActive and swapEnabled (lines 675-676). enableTrading (lines 640-643), onlyOwner, sets the same two flags with no signature. Under EIP-8151 the recovery returns no address for an owner account with real code, so only the signed path is lost; the owner keeps the direct call. At the block TradingisActive is false, the owner 0xfef83de96bb0ae14d6f25bf05d11536207fb2904 has no code and has sent 61 transactions, and it holds all 1,000,000,000 tokens; the Uniswap pair 0x281a6356bf48da581e0c407914de52ea81a47e20 holds none of the token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector is in the runtime code, and the source has no such branch.
- Ruled out: another signed function: the source has one ecrecover (line 672); the pair interface's permit is a declaration, not called.
- Ruled out: the stored-signer notice this row was filed under: the signer compared is owner(), and the owner can do the same act by the direct enableTrading call, so the signed path is a shortcut beside a direct call.
- Ruled out: a closed path: trading is off at the block and the owner is an account without code that has sent transactions, so it can still enable trading either way.
- Ruled out: a rated issue that breaks with nobody migrating: the recovery uses Solidity's ecrecover built-in (line 672), not a fixed gas amount, and nothing on the path checks a signature another party already acted on.
- Ruled out: whose money: the contract holds no ETH or priced tokens at the block (value 0) and the supply sits in the owner's wallet, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

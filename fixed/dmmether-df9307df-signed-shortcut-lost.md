---
id: dmmether-df9307df-signed-shortcut-lost
format: 2
title: mETH holders whose accounts take real code lose signed gasless requests
status: confirmed
severity: INFORMATIONAL
justification: Signed requests stop for a holder that moves to real code; the same acts stay open by direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  name: DmmEther
  code: verified
  code_url: https://etherscan.io/address/0xdf9307dff0a1b57660f60f9457d32027a55ca0b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb07eb3426d742cda9120931e7028d54f9df34a3e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Tell mETH holders to use direct transfer, approve, mint and redeem once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  file: DmmEther.sol
  line: 1354
  has: require(owner == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
  says: the signed request is accepted only if ECDSA recovers the owner named in it
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  file: DmmEther.sol
  line: 1965
  has: function permit(
  says: permit sets an allowance from a signed request
  for:
  - what
- id: gasless-transfer
  source: '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  file: DmmEther.sol
  line: 1990
  has: function transferFromGaslessRequest(
  says: a transfer can be made from a signed request
  for:
  - what
- id: gasless-mint
  source: '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  file: DmmEther.sol
  line: 2227
  has: function mintFromGaslessRequest(
  says: a mint can be made from a signed request
  for:
  - what
- id: gasless-redeem
  source: '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  file: DmmEther.sol
  line: 2278
  has: function redeemFromGaslessRequest(
  says: a redemption can be made from a signed request
  for:
  - what
- id: direct-transfer
  source: '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  file: DmmEther.sol
  line: 1531
  has: function transfer(
  says: the holder can transfer directly
  for:
  - action
  - justification
  - what
- id: direct-approve
  source: '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  file: DmmEther.sol
  line: 1555
  has: function approve(
  says: the holder can approve directly
  for:
  - action
  - justification
- id: direct-mint
  source: '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  file: DmmEther.sol
  lines:
  - 2215
  - 2224
  has: return _mint(_msgSender(), _msgSender(), underlyingAmount);
  says: mint acts for the caller with no signature
  for:
  - action
  - justification
  - what
- id: direct-redeem
  source: '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  file: DmmEther.sol
  lines:
  - 2268
  - 2276
  has: return _redeem(_msgSender(), _msgSender(), amount, /* shouldUseAllowance */ false);
  says: redeem acts for the caller with no signature
  for:
  - action
  - justification
  - what
- id: active-supply-src
  source: '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  file: DmmEther.sol
  line: 1836
  has: return totalSupply().sub(balanceOf(address(this)));
  says: activeSupply is the mETH outside the token contract, in holders' hands
  for:
  - whose
- id: active-supply
  call: '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  fn: activeSupply()(uint256)
  is: '191888300495344833152'
  says: about 191.89 mETH is held by holders at the block
  for:
  - whose
- id: not-paused
  call: '0x4cb120dd1d33c9a3de8bc15620c7cd43418d77e2'
  fn: paused()(bool)
  is: 'false'
  says: the controller the token asks for its pause state is not paused
  for:
  - evidence-2
- id: enabled
  call: '0x4cb120dd1d33c9a3de8bc15620c7cd43418d77e2'
  fn: isMarketEnabledByDmmTokenAddress(address)(bool)
  args:
  - '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  is: 'true'
  says: the controller reports the mETH market enabled
  for:
  - evidence-2
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  is: '1'
  says: the token holds 1 wei of WETH, its underlying
  for:
  - evidence-2
- id: liquidity
  source: '0xdf9307dff0a1b57660f60f9457d32027a55ca0b2'
  file: DmmEther.sol
  line: 2054
  has: require(underlyingToken.balanceOf(address(this)) >= underlyingAmount, "INSUFFICIENT_UNDERLYING_LIQUIDITY");
  says: a redemption needs the token to hold enough of the underlying
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-df9307df, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: ECDSA-only signed path, direct call stays open; a migration notice. Refuter
    agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateOffChainRequest requires owner == ECDSA recovery; direct transfer/mint/redeem; state stated: not paused, market enabled, 1 wei WETH"
  claims: "4448fc5a5416f0d43a9e1ad77f611f46eb6f41cf589b6e5140ba720e4e90c1ed"
related: []
---

## What happens

The mETH token lets a holder sign a permit, transfer, mint or redeem request that anyone can submit, and checks it with ECDSA only. A holder whose account takes real code loses these requests and keeps the direct calls; an EIP-7702 delegation keeps working.

## Evidence

- [validateOffChainRequest](https://etherscan.io/address/0xdf9307dff0a1b57660f60f9457d32027a55ca0b2#code) requires the request's owner to equal the ECDSA-recovered address.
- The token is not paused and its market is enabled, but it holds 1 wei of [WETH](https://etherscan.io/address/0xdf9307dff0a1b57660f60f9457d32027a55ca0b2#code), so redemptions fail until WETH is deposited back.

## Reviewer notes

### Mechanism

permit (line 1965), transferFromGaslessRequest (1990), mintFromGaslessRequest (2227) and redeemFromGaslessRequest (2278) call the library's validateOffChain* functions, which build an EIP-712 digest and call validateOffChainRequest (lines 1340-1369): require(owner == ecrecover(...)), then expiry and nonce checks, then the nonce is increased. The recovered address is compared with the owner named in the call. The direct functions transfer (1531), approve (1555), mintViaEther (2203), mint (2215), redeemToWETH and redeem (2268) act for msg.sender with no signature, so a holder with real code keeps every act. At block 26,438,999 the controller 0x4cb1...77e2 reports paused() false and the market enabled; the token holds 1 wei of WETH while 191.89 mETH is in holders' hands (activeSupply), so _redeem (line 2054) reverts INSUFFICIENT_UNDERLYING_LIQUIDITY for any real amount, signed or direct, until the owner or controller deposits WETH back.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: validateOffChainRequest (lines 1340-1369) has only ecrecover.
- Ruled out: a fixed gas amount for the recovery: the code uses Solidity's ecrecover builtin, which forwards the available gas; the scan found no constant gas.
- Ruled out: a signature another party holds and relies on (a rated case): a relayer that has a signed request has paid nothing yet; the holder can act directly and the request carries an expiry and a nonce.
- Ruled out: other copies: the dossier lists none and no proxy points here; the address is used itself (23 transactions in the 90 days to the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

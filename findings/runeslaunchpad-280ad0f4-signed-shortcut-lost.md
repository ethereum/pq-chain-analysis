---
id: runeslaunchpad-280ad0f4-signed-shortcut-lost
format: 2
title: RunesLaunchPad owner loses its signed trading switch if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: the owner can still switch trading on by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  name: RunesLaunchPad
  code: verified
  code_url: https://etherscan.io/address/0x280ad0f49c67fae6ac9646315e0d3f927e373a15#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d28dc3b82819d0a72f3b8eee6449ea4b2bf2916'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call openTrading or updateSwapEnabled from the owner account once it has real code; the signed switch then
  stops counting.
evidence_level: source
checks:
- id: sigfn
  source: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  file: RunesLaunchPad.sol
  line: 636
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: enableTradingWithPermit is external, takes an ECDSA signature and has no caller check
  for:
  - evidence-1
  - what
- id: digest
  source: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  file: RunesLaunchPad.sol
  lines:
  - 637
  - 661
  has: keccak256(bytes('Enable Trading'))
  says: 'the signed message is fixed: ''Enable Trading'' with nonce 0, bound to this chain and this address'
  for:
  - evidence-1
  - what
- id: recover
  source: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  file: RunesLaunchPad.sol
  lines:
  - 663
  - 664
  has: address sender = ecrecover(digest, v, r, s); require(sender == owner(), "Invalid signature");
  says: the signature is recovered with ecrecover and must recover to the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitsets
  source: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  file: RunesLaunchPad.sol
  lines:
  - 666
  - 667
  has: tradingActive = true; swapEnabled = true;
  says: the signed call sets the trading and swap flags
  for:
  - evidence-1
  - what
- id: direct
  source: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  file: RunesLaunchPad.sol
  lines:
  - 631
  - 634
  has: function openTrading() external onlyOwner { tradingActive = true; swapEnabled = true; }
  says: openTrading sets the same two flags for a direct call by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  file: RunesLaunchPad.sol
  lines:
  - 28
  - 31
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner address may call an onlyOwner function
  for:
  - action
  - evidence-2
- id: update-swap
  source: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  file: RunesLaunchPad.sol
  lines:
  - 724
  - 726
  has: function updateSwapEnabled(bool enabled) external onlyOwner { swapEnabled = enabled; }
  says: the owner can set swapEnabled directly
  for:
  - action
- id: owner
  call: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  fn: owner()(address)
  is: '0x9D28Dc3B82819D0A72f3b8Eee6449eA4B2bF2916'
  says: the owner at the block
  for:
  - action
  - evidence-3
- id: ownercode
  code: '0x9d28dc3b82819d0a72f3b8eee6449ea4b2bf2916'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
- id: ownernonce
  nonce: '0x9d28dc3b82819d0a72f3b8eee6449ea4b2bf2916'
  is: 12
  says: the owner account has sent 12 transactions
  for:
  - evidence-3
- id: trading
  call: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  fn: tradingActive()(bool)
  is: true
  says: trading is already active at the block
  for:
  - evidence-3
  - what
- id: swap
  call: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  fn: swapEnabled()(bool)
  is: true
  says: swaps are already enabled at the block
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: name
  call: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  fn: name()(string)
  is: Runes LaunchPad
  says: this address is the token itself
  for:
  - notes
- id: symbol
  call: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  fn: symbol()(string)
  is: RUNEPAD
  says: the token's symbol is RUNEPAD
  for:
  - notes
- id: supply
  call: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  fn: totalSupply()(uint256)
  is: 21000000000000000000000000000
  says: the token has a supply at this address
  for:
  - notes
- id: fees
  source: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  file: RunesLaunchPad.sol
  lines:
  - 866
  - 868
  has: super._transfer(from, address(this), fees);
  says: transfer fees are sent to the contract's own address
  for:
  - notes
- id: ownbal
  call: '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  fn: balanceOf(address)(uint256)
  args:
  - '0x280ad0f49c67fae6ac9646315e0d3f927e373a15'
  is: 5608934591752035946670915652
  says: the contract holds its own tokens from fees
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
- who: r-280ad0f4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The row moves from rotate-signer-before-migrating to signed-shortcut-lost (PQ-19) because openTrading
    does directly what the signed enableTradingWithPermit does, so the signed path is a shortcut and not the only
    way; the study filed the row LOW and a migration notice is INFORMATIONAL. The refuter agreed on every part,
    confirming the owner is a live account with no code, the two flags are set at the block, and openTrading sets
    the same flags. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: enableTradingWithPermit recovers the owner's signature with ecrecover while openTrading sets the same flags directly."
  claims: "431f0b58f11f0d10133f04924b7a9dac7ffc5181adfdf1baaa619f673af66374"
related: []
---

## What happens

The owner opens trading by calling openTrading directly, or anyone can open it with the owner's ECDSA signature of a fixed message. An owner account with real code loses the signed way; an EIP-7702 delegation keeps working, and the direct call stays. Trading and swaps are already on at the block.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x280ad0f49c67fae6ac9646315e0d3f927e373a15#code) recovers the signer with ecrecover and requires it to equal owner().
- [openTrading](https://etherscan.io/address/0x280ad0f49c67fae6ac9646315e0d3f927e373a15#code) sets the same two flags for a direct call from the owner, without a signature.
- The owner [0x9D28…2916](https://etherscan.io/address/0x9d28dc3b82819d0a72f3b8eee6449ea4b2bf2916) has no code at the block and has sent 12 transactions; trading and swaps are already on.

## Reviewer notes

### Mechanism

enableTradingWithPermit (RunesLaunchPad.sol, lines 636-668) builds a fixed EIP-712 digest for 'Enable Trading' with nonce 0, recovers it with the ecrecover built-in (line 663) and requires the result to equal owner() (line 664); it then sets tradingActive and swapEnabled (lines 666-667). openTrading (lines 631-634), onlyOwner, sets the same two flags for a direct call, and onlyOwner requires the caller to be owner() (line 29). updateSwapEnabled (lines 724-725), onlyOwner, sets swapEnabled. At block 26,438,999 the owner is 0x9D28Dc3B82819D0A72f3b8Eee6449eA4B2bF2916, an account without code that has sent 12 transactions; tradingActive and swapEnabled both read true. Under EIP-8151 the recovery returns no address for an owner account with real code, so the signed path fails; a 7702 delegation still recovers and the direct owner calls stay.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The stored-signer notice this row was filed under: the recovered address is owner(), and the owner can do the same act by the direct openTrading call (lines 631-634), so this is a signed shortcut, not a key that must be rotated.
- Ruled out: An ERC-1271 path for an owner with code: neither isValidSignature selector is in the runtime code, and enableTradingWithPermit only recovers with ecrecover (lines 663-664).
- Ruled out: Another signed function: the verified source has one ecrecover (line 663); the Uniswap pair interface's permit is a declaration the contract never calls.
- Ruled out: A break with nobody migrating: the recovery is Solidity's ecrecover built-in with all gas forwarded, not a fixed gas amount, and the dossier lists no replay of this address.
- Ruled out: A closed path: the owner account has no code and has sent 12 transactions, so it can still call openTrading; trading and swaps are already on at the block.
- Ruled out: An unused implementation: this address is the token itself (name Runes LaunchPad, symbol RUNEPAD, total supply present) and it holds its own tokens from fees.
- Ruled out: A held signature rechecked later: the signature is checked and its effect lands in the same call; no later on-chain check exists in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

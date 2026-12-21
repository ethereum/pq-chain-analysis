---
id: dmmtoken-06301057-signed-shortcut-lost
format: 2
title: mDAI holders lose signed requests once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; direct transfer, approve and mint keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  name: DmmToken
  code: verified
  code_url: https://etherscan.io/address/0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7#code
  copies: 3
  family: 6d7b7222212537c6a46cd777ccbd0bd9
  upgradeable: 'no'
  admin: '0xb07eb3426d742cda9120931e7028d54f9df34a3e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 41
impact: liveness
action: Tell holders whose accounts will take real code to transfer, approve, mint and redeem by direct call, not
  by signed request.
evidence_level: source
checks:
- id: symbol
  call: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  fn: symbol()(string)
  is: mDAI
  says: the token's symbol is mDAI
  for:
  - what
- id: ecdsa
  source: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  file: DmmToken.sol
  line: 1354
  has: require(owner == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
  says: every signed request is accepted only when ecrecover returns the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: gasless-transfer
  source: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  file: DmmToken.sol
  line: 2010
  has: _transfer(owner, recipient, amountLessFee);
  says: a signed transfer moves the signing holder's own tokens
  for:
  - what
  - whose
- id: permit-approve
  source: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  file: DmmToken.sol
  line: 1985
  has: _approve(owner, spender, wad);
  says: a signed permit sets the signing holder's own allowance
  for:
  - what
  - whose
- id: mint-in
  source: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  file: DmmToken.sol
  line: 2028
  has: transferUnderlyingIn(owner, underlyingAmount);
  says: a mint pulls the holder's own DAI
  for:
  - whose
- id: transfer
  source: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  file: DmmToken.sol
  lines:
  - 1531
  - 1539
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  file: DmmToken.sol
  lines:
  - 1555
  - 1561
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  file: DmmToken.sol
  lines:
  - 1877
  - 1885
  has: return _mint(_msgSender(), _msgSender(), underlyingAmount);
  says: mint acts for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: redeem
  source: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  file: DmmToken.sol
  lines:
  - 1927
  - 1934
  has: return _redeem(_msgSender(), _msgSender(), amount, /* shouldUseAllowance */ false);
  says: redeem acts for the caller with no signature
  for:
  - action
  - evidence-2
  - what
- id: paused-guard
  source: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  file: DmmToken.sol
  line: 1487
  has: require(!IPausable(pausable()).paused(), "ECOSYSTEM_PAUSED");
  says: the signed functions stop when the controller is paused
  for:
  - what
- id: paused
  call: '0x4cb120dd1d33c9a3de8bc15620c7cd43418d77e2'
  fn: paused()(bool)
  is: false
  says: the controller is not paused at the block
  for:
  - what
- id: enabled
  call: '0x4cb120dd1d33c9a3de8bc15620c7cd43418d77e2'
  fn: isMarketEnabledByDmmTokenAddress(address)(bool)
  args:
  - '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  is: true
  says: the mDAI market is enabled at the block
  for:
  - what
- id: pause-fn
  source: '0x4cb120dd1d33c9a3de8bc15620c7cd43418d77e2'
  file: DmmController.sol
  line: 178
  has: function pause() public onlyPauser whenNotPaused {
  says: a pauser of the controller can pause it
  for:
  - what
- id: ctrl-owner
  call: '0x4cb120dd1d33c9a3de8bc15620c7cd43418d77e2'
  fn: owner()(address)
  is: '0x2bfff7c2b59310d659b11b7f1405db03cf0f00b2'
  says: the controller's owner
  for:
  - what
- id: owner-pauser
  call: '0x4cb120dd1d33c9a3de8bc15620c7cd43418d77e2'
  fn: isPauser(address)(bool)
  args:
  - '0x2bfff7c2b59310d659b11b7f1405db03cf0f00b2'
  is: true
  says: the controller's owner is a pauser
  for:
  - what
- id: owner-eoa
  code: '0x2bfff7c2b59310d659b11b7f1405db03cf0f00b2'
  is: empty
  says: the controller's owner is an account with no code
  for:
  - what
- id: active
  call: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  fn: activeSupply()(uint256)
  is: '3590200379885758652123'
  says: holders other than the contract hold about 3,590 mDAI
  for:
  - whose
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  is: 1
  says: the contract holds 1 wei of DAI
  for:
  - notes
- id: liquidity
  source: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  file: DmmToken.sol
  line: 2054
  has: INSUFFICIENT_UNDERLYING_LIQUIDITY
  says: a redeem needs the contract to hold the DAI owed
  for:
  - notes
- id: redeem-starved
  call: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  fn: redeem(uint256)(uint256)
  args:
  - '10000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: INSUFFICIENT_UNDERLYING_LIQUIDITY
  says: a redeem of the minimum amount reverts for lack of DAI at the block
  for:
  - what
- id: min-redeem
  call: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  fn: minRedeemAmount()(uint256)
  is: '10000000000'
  says: the smallest redeem is 1e10 wei mDAI
  for:
  - what
- id: liquidity-guard
  source: '0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7'
  file: DmmToken.sol
  line: 2054
  has: INSUFFICIENT_UNDERLYING_LIQUIDITY
  says: redeem needs the contract's DAI to cover the payout
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06301057, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-2: redeem, signed or direct, reverts at the block (1 wei DAI held); the card should
    say signed redeem is dormant until DAI is minted in or the owner deposits, and call only transfer, permit and
    mint live; justification: ''direct redeem keeps working'' is false at the block; say direct transfer, approve
    and mint keep working, and redeem needs DAI liquidity either way (the card was edited after this answer)'
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: mDAI (DMM token): signed permit, transfer, mint and redeem check ECDSA only, with no ERC-1271 path;
    direct transfer, approve and mint still work. Confirmed INFORMATIONAL PQ-19; the controller is not paused and
    the market is enabled. whose users: about 3,590 mDAI with outside holders. Refuter objection resolved: redeem,
    signed or direct, reverts for lack of DAI at the block (the contract holds 1 wei), so what-2 now says signed
    redeem waits for DAI and the justification no longer claims direct redeem works.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateOffChainRequest requires owner == ecrecover (DmmToken.sol:1354), no 1271; direct transfer/approve/mint/redeem remain; not paused, market enabled at block"
  claims: "a1f8152872f073cedfb2e78de9eb4939e23285f5b091d589944da766508cd0a1"
related: []
---

## What happens

mDAI holders can transfer, approve, mint or redeem by an ECDSA-signed request or by a direct call. Signed transfer, permit and mint are live; redeem waits for DAI in the contract. Pausers can pause. Holders whose accounts take real code lose them; an EIP-7702 delegation still signs.

## Evidence

- [validateOffChainRequest](https://etherscan.io/address/0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7#code) requires the holder to equal ecrecover of the signed request; nothing asks the holder's account.
- [transfer, approve, mint and redeem](https://etherscan.io/address/0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7#code) act for the caller directly, with no signature.

## Reviewer notes

### Mechanism

permit, transferFromGaslessRequest, mintFromGaslessRequest and redeemFromGaslessRequest (DmmToken.sol, lines 1897-2016) build an EIP-712 digest and call validateOffChainRequest, which requires owner == ecrecover(digest, v, r, s) (line 1354), then expiry and the owner's nonce. All four are whenNotPaused, which reads paused() on the controller 0x4cb1...77e2 (line 1487); it is false at the block, and the controller's pausers (its owner, an account with no code, is one) can set it with pause(). Signed and direct mint also need the market enabled (isNotDisabled, line 1815; true at the block; the controller's owner can disable it). Direct transfer (line 1531), approve (line 1555), mint (line 1877) and redeem (line 1927) act for msg.sender with no signature. Redeem by either path needs the contract to hold the DAI owed (line 2054); it holds 1 wei of DAI at the block, so redemptions wait until someone mints or the owner deposits DAI.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither isValidSignature selector is in the code; the check is ECDSA only.
- Ruled out: a fixed gas amount: ecrecover is called by Solidity with all remaining gas; the dossier lists no replays for this code.
- Ruled out: a closed path: the controller is not paused and the market is enabled at the block.
- Ruled out: the two other addresses running this code are not covered by this card; their state was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

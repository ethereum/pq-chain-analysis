---
id: staticatokenv3lm-7133ebcb-signed-shortcut-lost
format: 2
title: Static Aave USDT wrapper loses signed shortcuts for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Signed permit, deposit and withdrawal stop for a holder whose account takes real code; direct calls
  stay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  name: StaticATokenV3LM
  code: verified
  code_url: https://etherscan.io/address/0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to call deposit, redeem and approve directly instead of
  signing.
evidence_level: source
checks:
- id: code
  code: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  is: contract
  bytes: 18160
  says: the address runs 18,160 bytes of its own code, not a proxy
  for:
  - notes
- id: no-1271
  bytecode: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: sel-permit
  selector: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - notes
- id: sel-metadeposit
  selector: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  fn: metaDeposit(address,address,uint256,uint16,bool,uint256,(address,address,uint256,uint256,uint8,bytes32,bytes32),(uint8,bytes32,bytes32))
  says: the deployed code has the metaDeposit function
  for:
  - notes
- id: sel-metawithdraw
  selector: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  fn: metaWithdraw(address,address,uint256,uint256,bool,uint256,(uint8,bytes32,bytes32))
  says: the deployed code has the metaWithdraw function
  for:
  - notes
- id: name
  call: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  fn: name()(string)
  is: Static Aave Ethereum USDT
  says: the wrapper's name is Static Aave Ethereum USDT
  for:
  - what
- id: asset
  call: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  fn: asset()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the wrapped asset is USDT
  for:
  - what
- id: atoken
  call: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  fn: aToken()(address)
  is: '0x23878914EFE38d27C4D67Ab83ed1b93A74D4086a'
  says: the wrapped aToken is aEthUSDT
  for:
  - what
- id: supply
  call: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  fn: totalSupply()(uint256)
  is: 5199650952380
  says: 5,199,650.95238 shares are outstanding at the block
  for:
  - evidence-3
  - what
  - whose
- id: held
  call: '0x23878914efe38d27c4d67ab83ed1b93a74d4086a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  is: 6153500474424
  says: the wrapper holds 6,153,500.474424 aEthUSDT
  for:
  - evidence-3
- id: maxdeposit
  call: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 579277084172495
  says: 'direct deposits are open: maxDeposit is 579,277,084.172495 USDT'
  for:
  - action
  - what
- id: meta-deposit
  source: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 165
  has: depositor == ecrecover(digest, sigParams.v, sigParams.r, sigParams.s)
  says: metaDeposit requires ecrecover to return the named depositor
  for:
  - evidence-1
  - justification
  - what
- id: meta-withdraw
  source: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 224
  has: owner == ecrecover(digest, sigParams.v, sigParams.r, sigParams.s)
  says: metaWithdraw requires ecrecover to return the named owner
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  file: contracts/plugins/assets/aave-v3/vendor/ERC20.sol
  line: 158
  has: recoveredAddress == owner, "INVALID_SIGNER"
  says: permit requires the ECDSA-recovered address to be the owner
  for:
  - evidence-2
  - justification
  - what
- id: permit-recover
  source: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  file: contracts/plugins/assets/aave-v3/vendor/ERC20.sol
  line: 134
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - notes
- id: direct-deposit
  source: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 121
  has: _deposit(msg.sender, receiver, 0, assets, referralCode, depositToAave)
  says: deposit pulls the assets from the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-withdraw
  source: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 546
  has: if (msg.sender != owner) {
  says: an owner calling redeem or withdraw itself needs no allowance and no signature
  for:
  - action
  - what
- id: redeem-call
  source: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 464
  has: _withdraw(owner, receiver, shares, 0, true);
  says: redeem passes the owner and receiver straight to the withdrawal
  for:
  - action
  - what
- id: pay-out
  source: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  lines:
  - 556
  - 560
  has: _aToken.safeTransfer(receiver, assets);
  says: a withdrawal pays the receiver, in aTokens when not withdrawing from Aave
  for:
  - notes
- id: approve
  source: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  file: contracts/plugins/assets/aave-v3/vendor/ERC20.sol
  line: 71
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-receiver
  source: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 513
  has: _mint(receiver, shares);
  says: a deposit mints shares to the depositor's receiver
  for:
  - what
- id: burn-owner
  source: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 552
  has: _burn(owner, shares);
  says: a withdrawal burns the holder's own shares
  for:
  - notes
- id: deposit-aave
  source: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 508
  has: POOL.deposit(cachedATokenUnderlying, assets, address(this), referralCode);
  says: the wrapper deposits the asset into Aave for itself
  for:
  - what
- id: impl-name
  call: '0xde554e8f0f045a4707ff7d0f386c01c8dd566e4c'
  fn: name()(string)
  is: STATIC__aToken_IMPL
  says: the sibling implementation still carries the constructor's placeholder name
  for:
  - notes
- id: impl-supply
  call: '0xde554e8f0f045a4707ff7d0f386c01c8dd566e4c'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the sibling implementation has minted no shares: it was never initialized'
  for:
  - notes
- id: liquidity
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23878914efe38d27c4d67ab83ed1b93a74d4086a'
  is: 419372542698820
  says: Aave's USDT reserve holds 419,372,542.69882 USDT, so a redemption has liquidity
  for:
  - action
  - what
- id: holder-balance
  call: '0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf014fef41ccb703975827c8569a3f0940cfd80a4'
  is: 5199631166404
  says: the EUSD BackingManager at 0xf014fef4 holds 5,199,631.166404 of the 5,199,650.95238 shares
  for:
  - what
  - whose
- id: holder-code
  code: '0xf014fef41ccb703975827c8569a3f0940cfd80a4'
  is: contract
  bytes: 686
  says: the holder is a 686-byte contract, an ERC1967 proxy, not an EOA
  for:
  - what
  - whose
- id: holder-impl
  storage: '0xf014fef41ccb703975827c8569a3f0940cfd80a4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000062a574b9f4bcc1ddf877e154963c5b4e792985d6'
  says: the holder's ERC1967 implementation slot names 0x62a574b9
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7133ebcb-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The live Static Aave Ethereum USDT wrapper, 18,160 bytes of verified source: permit (ERC20.sol:158),
    metaDeposit (StaticATokenV3LM.sol:165) and metaWithdraw (:224) each require ecrecover to return the named user,
    and neither ERC-1271 selector is present, while approve (ERC20.sol:71), deposit (:121) and redeem (:464) stay
    open by direct call. State at block 26,438,999: 6,153,500.474424 aEthUSDT backing 5,199,650.95238 shares, maxDeposit
    579,277,084.17 USDT, no owner, no pause, no upgrade path. The first refuter objected that whose should not be
    users: 5,199,631.166404 shares (99.9996%) sit in one 686-byte ERC1967 proxy (0xF014FEF41cCB703975827C8569a3f0940cFD80A4,
    implementation 0x62a574b9), so the author set whose to operator with holder-balance, holder-code and holder-impl
    checks and said the notice applies to a future key holder. The fresh refuter agreed and confirmed the arithmetic:
    19.785976 shares outside that contract, 18.433061 at the EOA 0xA6F6A7314b1Cc6908854A950489bA104C0e42784 and
    1.352914 at other small holders, one base unit unaccounted. The explorer tag EUSD BackingManager is a lead only;
    the card names the address and its implementation slot. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit, metaDeposit and metaWithdraw each require ecrecover to return the named user, no ERC-1271 selector exists, and approve, deposit and redeem stay open by direct call at the block."
  claims: "775ff8ab4f1e60b351bba966f6e63c34e1f175466393fd4691a1206cd981f49f"
related: []
---

## What happens

This Aave USDT wrapper mints shares and takes ECDSA signatures for permit, deposit and withdrawal. Almost all its shares sit in one contract that acts by direct call; a future holder whose account takes real code loses these signed paths, while direct calls and an EIP-7702 delegation keep working.

## Evidence

- [metaDeposit and metaWithdraw](https://etherscan.io/address/0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4#code) require the named user to equal the address ecrecover returns.
- [permit](https://etherscan.io/address/0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4#code) requires the recovered signer to be the owner; approve and deposit take the caller.
- [The wrapper](https://etherscan.io/address/0x7133ebcb1a23e3d8be7ff09362b02b2a2e4c3da4#code) holds 6,153,500.47 aEthUSDT and has issued 5,199,650.95 shares.

## Reviewer notes

### Mechanism

Not a proxy: the address runs StaticATokenV3LM itself (name Static Aave Ethereum USDT, symbol saEthUSDT), verified source and 18,160 bytes of code, wrapping aEthUSDT 0x23878914 of Aave's V3 pool 0x87870bca. metaDeposit (lines 126-184) and metaWithdraw (lines 186-227) build an EIP-712 digest with a per-user nonce and a deadline and require ecrecover to return the named depositor or owner (lines 165, 224). permit (ERC20.sol lines 120-164) requires the recovered address to be the owner (line 158). No path asks an account with code through ERC-1271. Direct paths: deposit (line 121, and the ERC-4626 deposit and mint at lines 435-445) pulls from msg.sender; redeem and withdraw pass the owner and receiver to _withdraw, where an owner acting as msg.sender needs no allowance (line 546) and the receiver is paid (lines 556-560); approve (ERC20.sol line 71) sets the caller's allowance. Guards: a deadline and a per-user nonce; no pause or admin function. maxDeposit is 579,277,084,172,495 base units of USDT and the reserve holds 419,372,542.69882 USDT. Of the 5,199,650.95238 shares, 5,199,631.166404 sit in 0xf014fef41ccb703975827c8569a3f0940cfd80a4, a 686-byte ERC1967 proxy (implementation 0x62a574b9) tagged EUSD BackingManager; the rest, 19.785976 shares, sit elsewhere. A contract has no key to sign with, so this holder acts by direct call; the signed paths matter only for a future key holder. The wrapper holds 6,153,500.47 aEthUSDT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: the recoveries are plain ecrecover calls that forward all gas, so nothing fails at activation.
- Ruled out: a signature another party checks later: all three recoveries are checked in the same call that uses them, so nothing is left for a later check.
- Ruled out: the path closed: shares are outstanding, the wrapper holds aEthUSDT, and maxDeposit is above zero at the block.
- Ruled out: an unused implementation: it was initialized (name Static Aave Ethereum USDT) and holds aEthUSDT itself.
- Ruled out: the implementation this row was added from, 0xde554e8f, carries its constructor name and minted no shares: settled as not affected.
- Ruled out: a sender-gas-limits issue: the dossier holds no replay of a real transaction, and the contract fixes no gas amount.
- Ruled out: a user's share of the money: 5,199,631.166404 of the 5,199,650.95238 shares sit in the EUSD BackingManager contract 0xf014fef4; the rest are 19.785976 shares.
- Ruled out: project: the source names BGD Labs and Reserve but nothing read names who runs this address; left empty.
- Ruled out: other copies: the dossier lists no other address running this code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

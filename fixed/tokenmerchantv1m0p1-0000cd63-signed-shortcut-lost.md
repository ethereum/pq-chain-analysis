---
id: tokenmerchantv1m0p1-0000cd63-signed-shortcut-lost
format: 2
title: USDT Merchant vault permit is lost for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; holders still approve by direct call, and the owner can upgrade
  permit.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000cd6340617bb7cdf3c394320d5c00ec600000'
  name: TokenMerchantV1m0p1
  project: matrix-app
  code: verified
  code_url: https://etherscan.io/address/0x0000a3cdeec5f215d7f37cf35e000e7aeb350000#code
  proxy_of: '0x0000a3cdeec5f215d7f37cf35e000e7aeb350000'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0003f3edf4b58ec87b9254bb845edb845cdb5000'
value:
  usd: 21
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders directly once their accounts take real code, or upgrade permit to ask ERC-1271.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0x0000a3cdeec5f215d7f37cf35e000e7aeb350000'
  file: TokenMerchantV1.0.1.sol
  lines:
  - 272
  - 273
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: permit recovers the signer with a bare ecrecover and requires it to equal owner, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x0000a3cdeec5f215d7f37cf35e000e7aeb350000'
  file: TokenMerchantV1.0.1.sol
  lines:
  - 186
  - 195
  has: _allowances[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: increase-direct
  source: '0x0000a3cdeec5f215d7f37cf35e000e7aeb350000'
  file: TokenMerchantV1.0.1.sol
  lines:
  - 198
  - 203
  has: function increaseAllowance(address spender, uint256 addedValue)
  says: increaseAllowance raises the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-credit
  source: '0x0000a3cdeec5f215d7f37cf35e000e7aeb350000'
  file: TokenMerchantV1.0.1.sol
  lines:
  - 557
  - 564
  has: _underlying.safeTransferFrom(msg.sender, address(this), assets);
  says: deposits take the underlying token and credit it to the receiver
  for:
  - what
  - whose
- id: upgrade-owner
  source: '0x0000a3cdeec5f215d7f37cf35e000e7aeb350000'
  file: TokenMerchantV1.0.1.sol
  line: 156
  has: function _authorizeUpgrade(address /* newImplementation */) internal override onlyOwner {}
  says: the owner can upgrade the implementation
  for:
  - action
  - justification
- id: impl-slot
  storage: '0x0000cd6340617bb7cdf3c394320d5c00ec600000'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000a3cdeec5f215d7f37cf35e000e7aeb350000'
  says: the proxy runs the TokenMerchantV1m0p1 implementation
  for:
  - justification
- id: owner
  call: '0x0000cd6340617bb7cdf3c394320d5c00ec600000'
  fn: owner()(address)
  is: '0x0003f3edf4b58ec87b9254bb845edb845cdb5000'
  says: the proxy's owner
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x0003f3edf4b58ec87b9254bb845edb845cdb5000'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x0003f3edf4b58ec87b9254bb845edb845cdb5000'
  is: 71
  says: the owner has sent transactions (a nonce of 71)
  for:
  - justification
- id: asset
  call: '0x0000cd6340617bb7cdf3c394320d5c00ec600000'
  fn: asset()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the vault's underlying token is USDT
  for:
  - what
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000cd6340617bb7cdf3c394320d5c00ec600000'
  is: 20624796
  says: the proxy holds about 20.62 USDT
  for:
  - whose
- id: supply
  call: '0x0000cd6340617bb7cdf3c394320d5c00ec600000'
  fn: totalSupply()(uint256)
  is: 20910987
  says: holders have about 20.91 USDT of vault tokens
  for:
  - whose
- id: team-source
  source: '0x0000cd6340617bb7cdf3c394320d5c00ec600000'
  file: MatrixMerchantProxy.sol
  line: 3
  has: Matrix.app
  says: the proxy's verified source names Matrix.app
  for:
  - project
- id: team-call
  call: '0x0000cd6340617bb7cdf3c394320d5c00ec600000'
  fn: matrixAppSignature()(string)
  is: Matrix.app
  says: the proxy names Matrix.app on chain
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0000cd63, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Matrix.app USDT Merchant vault proxy: permit uses bare ecrecover, approve stays open; PQ-19 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy runs TokenMerchantV1m0p1, whose permit accepts only bare ecrecover == owner (lines 272-273), while approve and increaseAllowance stay open; the owner (no code, a nonce of 71) can upgrade. PQ-19 INFORMATIONAL fits; whose users backed by deposit credit; the project is named in source and on chain."
  claims: "3bb7c5badb1ac2f092722bd6e6d38614ec43a8078f15d8ad3f1a69d19cf01312"
related: []
---

## What happens

This vault token, which holds depositors' USDT, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses the permit; direct approval still works, and an EIP-7702 delegation keeps the permit.

## Evidence

- [permit](https://etherscan.io/address/0x0000a3cdeec5f215d7f37cf35e000e7aeb350000#code) recovers the signer with a bare ecrecover and requires it to equal the owner; it has no ERC-1271 path.
- [approve and increaseAllowance](https://etherscan.io/address/0x0000a3cdeec5f215d7f37cf35e000e7aeb350000#code) set the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy (MatrixMerchantProxy) whose implementation slot holds TokenMerchantV1m0p1. permit (lines 258-275) checks only the deadline, builds the EIP-712 Permit hash with the owner's nonce, recovers with Solidity's bare ecrecover (line 272) and requires the result to be non-zero and equal to owner (line 273), then sets the allowance. No signature library is used (no OpenZeppelin ECDSA or SignatureChecker, no Solady), so there is no ERC-1271 call and no code-first check. Under EIP-8151 a holder whose account has real code recovers nothing, and permit reverts for it. The same act stays open by direct call: approve (lines 186-195, which requires the allowance to be zero before a non-zero change) and increaseAllowance (lines 198-203) set msg.sender's allowance with no signature. The path is live at the block: permit has no pause or other guard besides the deadline and the nonce, and the proxy holds USDT for its depositors. _authorizeUpgrade is onlyOwner (line 156), and owner() is an account with no code and a nonce of 71, so the owner can upgrade permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first check for owners with code: permit has none (lines 272-273), so the row is affected.
- Ruled out: something failing with nobody migrating: the bare ecrecover forwards all available gas, so the higher price alone breaks nothing here.
- Ruled out: depositWithPermit and depositWithAffiliateAndPermit call the underlying token's permit inside try/catch; that is the token's signature check, not this contract's.
- Ruled out: a signature relied on later (a rated finding): a permit is checked in the same call that uses it.
- Ruled out: the address not being in use: it holds USDT and its totalSupply is non-zero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

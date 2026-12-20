---
id: biz-8aaca1db-7702-own-key-only
format: 2
title: Account's funds lock if it takes its wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8aaca1db0c07df20ae9de3d4e5e20818f9fda030'
  name: Biz
  project: trust-wallet
  code: verified
  code_url: https://etherscan.io/address/0xd2e28229f6f2c235e57de2ebc727025a1d0530fb#code
  copies: 1
value:
  usd: 5
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Tell Biz account holders to keep the EIP-7702 delegation, or move to logic with another key, before taking
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0x8aaca1db0c07df20ae9de3d4e5e20818f9fda030'
  is: delegation
  target: '0xd2e28229f6f2c235e57de2ebc727025a1d0530fb'
  says: the account's code is an EIP-7702 delegation to the verified Biz logic
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: acctid
  call: '0x8aaca1db0c07df20ae9de3d4e5e20818f9fda030'
  fn: accountId()(string)
  is: TrustWallet.Biz.v1.0.0
  says: the logic the account runs names itself Trust Wallet's Biz
  for:
  - action
  - name
  - project
  - what
- id: contractname
  source: '0xd2e28229f6f2c235e57de2ebc727025a1d0530fb'
  file: src/Biz.sol
  line: 20
  has: contract Biz is BizHandler {
  says: the verified source names the contract Biz
  for:
  - action
  - name
  - what
- id: own
  source: '0xd2e28229f6f2c235e57de2ebc727025a1d0530fb'
  file: src/Biz.sol
  line: 290
  has: isValid = (address(this) == ECDSA.recover(hash, signature));
  says: a signature is valid only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: uop
  source: '0xd2e28229f6f2c235e57de2ebc727025a1d0530fb'
  file: src/Biz.sol
  line: 169
  has: bool isValid = _validateSignature(_getEncodedMsgHash(BIZ_USEROP_HASH, userOpHash), userOp.signature);
  says: user operations are validated by the own-key check
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xd2e28229f6f2c235e57de2ebc727025a1d0530fb'
  file: src/Biz.sol
  lines:
  - 194
  - 196
  has: '_validateSignature(_getEncodedMsgHash(BIZ_MSG_HASH, hash), signature) ? ERC1271_SUCCESS : ERC1271_FAILURE;'
  says: ERC-1271 replies come from the own-key check
  for:
  - evidence-1
  - what
- id: sigexec
  source: '0xd2e28229f6f2c235e57de2ebc727025a1d0530fb'
  file: src/Biz.sol
  lines:
  - 257
  - 263
  has: revert InvalidSignature();
  says: executeWithSignature runs a batch only when the own-key check passes
  for:
  - evidence-1
  - what
- id: self
  source: '0xd2e28229f6f2c235e57de2ebc727025a1d0530fb'
  file: src/Biz.sol
  line: 85
  has: if (msg.sender != address(this)) revert OnlySelf();
  says: execute and executeBatch accept only calls from the account itself
  for:
  - evidence-2
  - what
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8aaca1db0c07df20ae9de3d4e5e20818f9fda030'
  is: '4275444'
  says: the account holds 4.275444 USDT
  for:
  - evidence-3
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8aaca1db0c07df20ae9de3d4e5e20818f9fda030'
  is: '320021'
  says: the account holds 0.320021 USDC
  for:
  - evidence-3
  - whose
- id: flag
  storage: '0x8aaca1db0c07df20ae9de3d4e5e20818f9fda030'
  slot: '0xa77908bfab24e6768503125e99551a4fa5c3c75f3106fee5dea5ac0cebc017a4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no persistent 4337 flag is set, so no execution runs without a validated signature
  for:
  - what
- id: guard
  call: '0x6067203e59e681396335940c4f2caf6b002815bc'
  fn: is4337Enabled()(bool)
  is: true
  says: the guard enables ERC-4337 validation at the block
  for:
  - notes
- id: nonce
  nonce: '0x8aaca1db0c07df20ae9de3d4e5e20818f9fda030'
  is: '1'
  says: the account is an EOA with a nonce of 1
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8aaca1db, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-168, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account delegating to Trust Wallet''s Biz logic 0xd2e28229 (verified source): every signature
    path compares ECDSA.recover only with address(this) (Biz.sol line 290), execute and executeBatch are onlySelf
    (line 85), and the persistent 4337 flag is 0 at this account. PQ-20 migration notice, INFORMATIONAL, funds-locked:
    the account holds 4.275444 USDT and 0.320021 USDC and 0 ETH; if it takes this logic as real code its own key
    stops counting and EIP-3607 stops it sending. Keep the delegation or move to logic with another key. Refuter
    agreed; confirmed.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Brief and source confirm the account delegates to Biz, whose only signature check compares recovery with address(this); with real code ecrecover fails, EIP-3607 blocks sends, so its USDT/USDC lock."
  claims: "4856cdc1cc0371485b43945075902466d49284c20980b3b2b3e282f3790f951d"
related: []
---

## What happens

This account runs Trust Wallet's Biz logic through an EIP-7702 delegation, which keeps working. Signed batches, user operations and ERC-1271 replies count only if they recover to the account itself. As real code, its own signatures stop counting, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xd2e28229f6f2c235e57de2ebc727025a1d0530fb#code) checks every signature against the account's own address: ECDSA recovery must equal the account itself.
- Its [execute and executeBatch](https://etherscan.io/address/0xd2e28229f6f2c235e57de2ebc727025a1d0530fb#code) run only for calls from the account itself.
- The [account](https://etherscan.io/address/0x8aaca1db0c07df20ae9de3d4e5e20818f9fda030), an EOA with a nonce of 1, delegates to this logic and holds 4.275444 USDT and 0.320021 USDC.

## Reviewer notes

### Mechanism

This account's code is a 23-byte EIP-7702 delegation to Biz (0xd2e28229f6f2c235e57de2ebc727025a1d0530fb, verified, not upgradeable). Biz keeps no owner or signer; it reads a 4337 flag at the account and BizGuard for the 4337 switch and per-account nonces. Every signature path goes through _validateSignature (Biz.sol 289-291), true only when ECDSA.recover of the EIP-712 hash equals address(this): validateUserOp (169, also needs BizGuard.is4337Enabled, true at the block), executeWithSignature (257-263) and isValidSignature (194-196). execute and executeBatch are onlySelf (85, 206, 215), a call from the account itself. There is no stored owner, no session key and no ERC-1271 fallback. Under EIP-8151 the delegated account still recovers. If the account held Biz as real code, ECDSA.recover would return nothing for its own key and revert, every signature path would fail, and EIP-3607 stops it from sending transactions, so its USDT and USDC could not move. The persistent 4337 flag at the account is 0, so execute4337Op cannot run without a validated op.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or stored-key path: _validateSignature (line 290) compares only with address(this); Biz keeps no owner.
- Ruled out: the BizGuard owner (0x2524803E73103A5D14D7E375777681Fb19c056B9) only toggles 4337 support and keeps per-account nonces; it cannot authorise actions for the account.
- Ruled out: the persistent 4337 flag (slot keccak('Biz(bool Flag4337)')) is 0 at this account, and Biz never writes 6789 there.
- Ruled out: unused-implementation: this address is a live EOA account (nonce 1, 4.275444 USDT and 0.320021 USDC), not the implementation; other accounts delegating to Biz are their own rows and are not described here.
- Ruled out: breaks-by-itself: the account's EIP-7702 delegation still recovers under EIP-8151, so nothing fails on activation day; only taking the logic as real code locks it.
- Ruled out: the amended text's vouch: only the account's own code can write it, and Biz as deployed never does.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.

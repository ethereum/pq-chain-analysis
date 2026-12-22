---
id: loans-b9fbd12f-fixed-signer
format: 2
title: Zharta's dormant Loans would open no loan once its fixed admin key has code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin account takes real code; borrowers cannot make it vouch and nothing replaces
  the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  name: Loans
  project: zharta
  code: verified
  code_url: https://etherscan.io/address/0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29#code
  copies: 1
  upgradeable: 'no'
  admin: '0x314ba3811129ae06fc35894a3bb62157028a9fd9'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the admin key's account free of real code until a new Loans contract with a replaceable signer key
  takes over.
evidence_level: source
checks:
- id: author
  source: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  file: Loans.vy
  lines:
  - 4
  - 6
  has: '@author [Zharta](https://zharta.io/)'
  says: the verified source names Zharta as its author
  for:
  - project
  - what
- id: recover
  source: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  file: Loans.vy
  line: 355
  has: 'signer: address = ecrecover(sig_hash, _v, _r, _s)'
  says: the voucher's signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  file: Loans.vy
  line: 394
  has: assert signer == self.admin, "invalid message signature"
  says: a loan opens only when the recovered signer is the stored admin
  for:
  - evidence-1
  - justification
  - what
- id: borrower
  source: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  file: Loans.vy
  line: 393
  has: self._recoverReserveSigner(msg.sender,
  says: the voucher is bound to the caller, the borrower who sends reserve
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  file: Loans.vy
  lines:
  - 650
  - 653
  has: sendFunds(
  says: reserve pays the loan from the lending pool to the caller
  for:
  - what
- id: setadmin
  source: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  file: Loans.vy
  lines:
  - 232
  - 247
  has: self.admin = msg.sender
  says: the constructor sets admin to the deployer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noset1
  selector: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  fn: setAdmin(address)
  absent: true
  says: the code has no setAdmin function
  for:
  - action
  - justification
  - what
- id: noset2
  selector: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  fn: changeAdmin(address)
  absent: true
  says: the code has no changeAdmin function
  for:
  - action
  - justification
  - what
- id: admin
  call: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  fn: admin()(address)
  is: '0x5723759d679662cf931d686f129e3296d9545190'
  says: the admin key at the block
  for:
  - action
  - evidence-2
- id: admincode
  code: '0x5723759d679662cf931d686f129e3296d9545190'
  is: empty
  says: the admin account has no code at the block
  for:
  - action
  - evidence-2
- id: adminnonce
  nonce: '0x5723759d679662cf931d686f129e3296d9545190'
  min: 1442
  says: the admin key has sent 1,442 transactions
  for:
  - notes
- id: accepting
  call: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  fn: isAcceptingLoans()(bool)
  is: true
  says: the contract accepts loans at the block
  for:
  - notes
- id: notdep
  call: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  fn: isDeprecated()(bool)
  is: false
  says: the contract is not deprecated
  for:
  - notes
- id: wired
  call: '0x5bb5f52d11aba5d08d6cf715b64142e91cac8c7b'
  fn: loansPeripheral()(address)
  is: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  says: LoansCore trusts this contract to add loans
  for:
  - what
- id: pool
  call: '0x1f88e85ffd826081d59f295a7335cf7de92a7c41'
  fn: maxFundsInvestable()(uint256)
  is: 2492404
  says: the lending pool has 2.49 USDC available to lend
  for:
  - what
  - whose
- id: symbol
  call: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  fn: erc20TokenSymbol()(string)
  is: USDC
  says: the loans are in USDC
  for:
  - what
- id: lenders
  call: '0x14433c7bd44803664db9decd7f10e192003e5d0d'
  fn: lendersArray()(address[])
  is:
  - '0x316b97c21Bc987d9B3642d6077C3efeC6D30fD23'
  - '0x0b1A63ac918D6845289cFe6C8CB1377Aec83A444'
  - '0x810579df95114854Bbc01a27Ae16c309ed2f4615'
  - '0x4d1572Ea399cfcb0a4b25B364dF2c5ba68697e18'
  - '0xA8FAf7868CAEc1cc7526A0692c95721d9C301Bcd'
  - '0x24C80cD9C062Bf9d763cAEFCb55C0B82eb8fcD13'
  - '0x74E671372EEB8c78Cf686EfF5252B31907953baF'
  - '0xe6fddd811fcbeb19482f528918Bc3E8599Cb1Ba8'
  - '0x2256b007622C7BB4036ae325c5ADF51E12879262'
  - '0x251f4c2a092109734f60d0eA5ae91388c0b763aC'
  - '0x4ab010562AaF2417e9BFA776eBc2579Ba9C1EADF'
  - '0x54460d7749c48C85d90cd85AE5d4a0d9167034cf'
  - '0xbcC8e7ea1ee5E3764C556A5aA9c1D2215bFeC676'
  - '0x6E5e9D21b4f59df46b3b0AD486d9BC3dfB926076'
  - '0x2215F02ae20D438AAfa1b923b5E2979A67e4e36c'
  says: the lending pool that funds the loans lists 15 lenders
  for:
  - whose
- id: settle
  source: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  file: Loans.vy
  line: 801
  has: assert msg.sender == self.admin
  says: settleDefault is a direct call by the admin, with no signature
  for:
  - notes
- id: poolinactive
  call: '0x1f88e85ffd826081d59f295a7335cf7de92a7c41'
  fn: isPoolActive()(bool)
  is: false
  says: the lending pool is inactive at the block
  for:
  - what
- id: sendfunds-reverts
  call: '0x1f88e85ffd826081d59f295a7335cf7de92a7c41'
  fn: sendFunds(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1000000
  from: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  reverts_with: pool is inactive
  says: even called by Loans, the pool refuses to pay out a loan
  for:
  - what
- id: changestatus-owner
  call: '0x1f88e85ffd826081d59f295a7335cf7de92a7c41'
  fn: changePoolStatus(bool)()
  args:
  - true
  reverts_with: msg.sender is not the owner
  says: the pool's owner can reactivate it
  for:
  - what
- id: poolowner
  call: '0x1f88e85ffd826081d59f295a7335cf7de92a7c41'
  fn: owner()(address)
  is: '0x314ba3811129ae06fc35894a3bb62157028a9fd9'
  says: the pool's owner is the team Safe
  for:
  - what
- id: safenonce
  call: '0x314ba3811129ae06fc35894a3bb62157028a9fd9'
  fn: nonce()(uint256)
  is: 55
  says: the owner Safe has executed 55 transactions
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b9fbd12f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the lending pool is inactive at the block (sendFunds reverts ''pool is inactive''), so
    no loan opens today; the card should state this dormancy and that the pool''s owner Safe can reactivate it,
    instead of implying 2.49 USDC can be lent now; title: ''Loans stop opening if…'' implies loans open now; it
    should say the contract is dormant and would not open loans after a restart if the admin key''s account takes
    code (the card was edited after this answer)'
- who: reader-199, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Zharta Loans: opens NFT-backed USDC loans only on a voucher its admin key signs with ECDSA, set at
    deployment with no setter; borrowers send reserve and cannot make the admin vouch. PQ-17 INFORMATIONAL, liveness,
    unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19. Corrections by the reader on the refuter''s
    objections: the title and what-2 now say the contract is dormant (the lending pool''s isPoolActive is false
    and sendFunds reverts ''pool is inactive'') and that the pool''s owner, a Safe with 55 transactions, can restart
    it, with the refuter''s checks added.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Zharta Loans: opens NFT-backed USDC loans only on a voucher its admin key signs with ECDSA, set at deployment with no setter; borrowers send reserve an"
  claims: "294e045b8b83a99daa78e37cb1d4d97adb0d9188c7a22588f06b6f59d4492bd7"
related: []
---

## What happens

Zharta's Loans opens NFT-backed USDC loans only on a voucher its admin key signs with ECDSA, and no function replaces that key. Borrowers send the vouchers and cannot make the admin vouch. The lending pool is inactive; its owner, a Safe, can restart it, and then no loan opens if the admin has code.

## Evidence

- [reserve](https://etherscan.io/address/0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29#code) recovers the voucher's signer with ecrecover and requires it to be the admin; the borrower sends the call.
- The [admin](https://etherscan.io/address/0x5723759d679662cf931d686f129e3296d9545190) is set only at deployment and has no code at the block.

## Reviewer notes

### Mechanism

reserve and reserveEth call _reserve, which passes msg.sender as the borrower to _recoverReserveSigner (line 393). That builds the EIP-712 hash of the loan terms and recovers the signer with ecrecover (line 355); _reserve asserts signer == self.admin (line 394), then LoansCore.addLoan and the lending pool's sendFunds/sendFundsEth pay the borrower (lines 650, 690). admin is written only in __init__ (line 247, msg.sender at deployment); the source has no other assignment and no admin setter, and the owner's functions (proposeOwner, setters of peripheral addresses, changeContractStatus, deprecate) leave it unchanged. At the block admin is 0x5723...5190, an account with no code and nonce 1442; LoansCore.loansPeripheral and the lending pool's loansContract both point here, loans are accepted, the contract is not deprecated, and maxFundsInvestable is 2,492,404 (2.49 USDC). Under the amended text the admin's account could vouch only from its own code run first in the borrower's transaction; the borrower cannot make it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an admin with code: _reserve has none (lines 393-394).
- Ruled out: a direct path: no function opens a loan without the admin's signature; pay needs no signature and settleDefault is a direct call by the admin (line 801), which a migrated admin can still send.
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin, not a call with constant gas.
- Ruled out: a replaceable key: only __init__ writes admin (line 247); setAdmin(address) and changeAdmin(address) selectors are absent from the code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.

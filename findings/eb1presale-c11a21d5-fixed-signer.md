---
id: eb1presale-c11a21d5-fixed-signer
format: 2
title: Presale stops selling if its allowlist signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; purchases then fail and nothing can replace
  the fixed key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc11a21d547271448e86b9d956bb12784b2763743'
  name: EB1Presale
  code: verified
  code_url: https://etherscan.io/address/0xc11a21d547271448e86b9d956bb12784b2763743#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9a4bbf61636937813a98b91b597385c2fcf8a93a'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the allowlist signer's account takes real code, close this sale or move buyers to a new presale with
  a replaceable signer.
evidence_level: source
checks:
- id: recover
  source: '0xc11a21d547271448e86b9d956bb12784b2763743'
  file: EB1Presale.sol
  line: 507
  has: address signer = ECDSA.recover(digest, signature);
  says: the allowlist signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xc11a21d547271448e86b9d956bb12784b2763743'
  file: EB1Presale.sol
  line: 508
  has: 'require(signer == SIGNER, "Presale: invalid signature");'
  says: the recovered address must equal SIGNER, else the purchase reverts
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xc11a21d547271448e86b9d956bb12784b2763743'
  file: EB1Presale.sol
  line: 61
  has: address public immutable SIGNER;
  says: SIGNER is an immutable, fixed in the deployed code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctorset
  source: '0xc11a21d547271448e86b9d956bb12784b2763743'
  file: EB1Presale.sol
  line: 87
  has: SIGNER = signer;
  says: SIGNER is set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xc11a21d547271448e86b9d956bb12784b2763743'
  file: EB1Presale.sol
  lines:
  - 220
  - 226
  has: _verifyAllowlist(
  says: depositCoin checks the allowlist signature first
  for:
  - what
- id: buyer
  source: '0xc11a21d547271448e86b9d956bb12784b2763743'
  file: EB1Presale.sol
  lines:
  - 136
  - 144
  has: msg.sender,
  says: the buyer named in the signed allowlist is msg.sender, who sends the deposit call
  for:
  - what
- id: signer
  call: '0xc11a21d547271448e86b9d956bb12784b2763743'
  fn: SIGNER()(address)
  is: '0xb1170023799c4adc7b6e6c6bb30cf84908ea8f44'
  says: the key the contract trusts
  for:
  - evidence-2
- id: signercode
  code: '0xb1170023799c4adc7b6e6c6bb30cf84908ea8f44'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: paused
  call: '0xc11a21d547271448e86b9d956bb12784b2763743'
  fn: paused()(bool)
  is: 'true'
  says: the sale is paused at the block
  for:
  - evidence-2
  - what
- id: stage
  call: '0xc11a21d547271448e86b9d956bb12784b2763743'
  fn: stageIterator()(uint256)
  is: '0'
  says: the sale is at its first stage
  for:
  - evidence-2
- id: sold
  call: '0xc11a21d547271448e86b9d956bb12784b2763743'
  fn: totalTokensSold()(uint256)
  is: '4'
  says: 4 tokens have been sold
  for:
  - evidence-2
- id: owner
  call: '0xc11a21d547271448e86b9d956bb12784b2763743'
  fn: owner()(address)
  is: '0x9a4bbf61636937813a98b91b597385c2fcf8a93a'
  says: the owner who can pause, unpause and rescue funds
  for:
  - action
  - what
- id: ownercode
  code: '0x9a4bbf61636937813a98b91b597385c2fcf8a93a'
  is: empty
  says: the owner is an account without code, not a zero or dead address
  for:
  - what
- id: ownernonce
  nonce: '0x9a4bbf61636937813a98b91b597385c2fcf8a93a'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: unpause
  source: '0xc11a21d547271448e86b9d956bb12784b2763743'
  file: EB1Presale.sol
  line: 114
  has: function unpause() external onlyOwner {
  says: the owner can reopen the sale
  for:
  - what
- id: pause
  source: '0xc11a21d547271448e86b9d956bb12784b2763743'
  file: EB1Presale.sol
  line: 110
  has: function pause() external onlyOwner {
  says: the owner can close the sale
  for:
  - action
- id: fwd
  source: '0xc11a21d547271448e86b9d956bb12784b2763743'
  file: EB1Presale.sol
  line: 245
  has: 'payable(protocolWallet).call{value: spendedValue}('
  says: ETH payments go straight to the protocol wallet
  for:
  - evidence-3
  - whose
- id: fwd2
  source: '0xc11a21d547271448e86b9d956bb12784b2763743'
  file: EB1Presale.sol
  line: 303
  has: token.safeTransfer(protocolWallet, spendedValue);
  says: stablecoin payments go straight to the protocol wallet
  for:
  - evidence-3
  - whose
- id: rescue
  source: '0xc11a21d547271448e86b9d956bb12784b2763743'
  file: EB1Presale.sol
  line: 118
  has: function rescueFunds() external onlyOwner {
  says: only the owner can move what is left, to the protocol wallet
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc11a21d547271448e86b9d956bb12784b2763743'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-3
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc11a21d547271448e86b9d956bb12784b2763743'
  is: '0'
  says: the contract holds no USDC
  for:
  - evidence-3
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc11a21d547271448e86b9d956bb12784b2763743'
  is: '0'
  says: the contract holds no USDT
  for:
  - evidence-3
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c11a21d5, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EB1Presale: all three purchase functions need an allowlist signature from an immutable SIGNER, checked
    with ECDSA only, with no setter or upgrade; buyers send them and keep their payment when refused; the sale is
    paused, not ended, and the live owner can unpause it; payments go to a fixed protocolWallet and 0 is held (whose
    operator). PQ-17 INFORMATIONAL, liveness, unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19.
    Refuter agrees; no corrections.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. EB1Presale: all three purchase functions need an allowlist signature from an immutable SIGNER, checked with ECDSA only, with no setter or upgrade; buye"
  claims: "06d285d00ac2bb5b53b2dcaa4cfd002981a0304baa2e0674958f1d7d97319682"
related: []
---

## What happens

This presale sells for ETH, USDC or USDT only against an allowlist signature from one key fixed at deployment. Buyers send the purchase and cannot make the key vouch, so if its account takes real code, every purchase fails. The sale is paused; its owner can reopen it.

## Evidence

- [_verifyAllowlist](https://etherscan.io/address/0xc11a21d547271448e86b9d956bb12784b2763743#code) recovers the signature with ECDSA and requires the immutable SIGNER, set only in the constructor.
- [SIGNER](https://etherscan.io/address/0xb1170023799c4adc7b6e6c6bb30cf84908ea8f44) is an account without code; the sale is paused at its first stage with 4 tokens sold.
- [Each purchase](https://etherscan.io/address/0xc11a21d547271448e86b9d956bb12784b2763743#code) forwards the payment to a fixed protocol wallet; the contract holds no ETH, USDC or USDT.

## Reviewer notes

### Mechanism

depositUSDC, depositUSDT and depositCoin each call _verifyAllowlist with msg.sender as the buyer before anything moves. _verifyAllowlist (lines 475-512) builds an EIP-712 Allow digest, recovers it with ECDSA.recover (line 507) and requires the result to equal SIGNER (line 508), an immutable set once in the constructor (lines 61, 87); no function writes it and the contract is not a proxy. If SIGNER's account takes real code, the recovery returns nothing and every deposit reverts; the buyer keeps the payment. The buyer sends the call, so the signer's code has not run first in it and cannot vouch: not covered (third-party). Payments go straight to the constant protocolWallet (lines 245, 303); rescueFunds (owner only) also sends to it. At the block the contract is paused (stage 0, 1,399,996 of 1,400,000 tokens left, 4 sold); the owner, an account without code, can unpause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifyAllowlist has none (lines 475-512).
- Ruled out: a setter for SIGNER: it is immutable (line 61), set only in the constructor (line 87), and the contract has no upgrade path.
- Ruled out: a path closed for good: the sale is paused, but the owner (an account without code) can call unpause (line 114).
- Ruled out: a direct path without signature: every deposit function calls _verifyAllowlist; the owner functions set stages, pause and rescue funds but sell nothing.
- Ruled out: a break with nobody migrating: ECDSA.recover uses the precompile with all gas, so no fixed gas amount.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.

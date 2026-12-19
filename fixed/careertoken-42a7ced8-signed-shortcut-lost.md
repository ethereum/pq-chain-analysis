---
id: careertoken-42a7ced8-signed-shortcut-lost
format: 2
title: 'Unminted CAREER: holders whose accounts take real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve stays, and no tokens exist today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  name: CareerToken
  code: verified
  code_url: https://etherscan.io/address/0x42a7ced8c483b0fea6bb727cdc0014e753f91571#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfadea8188ffe936ba4e8ab3ff7d30835814cc408'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If CAREER is ever minted, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  fn: name()(string)
  is: Career Token
  says: the token's name is Career Token
  for:
  - what
- id: symbol
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  fn: symbol()(string)
  is: CAREER
  says: the token's symbol is CAREER
  for:
  - what
- id: supply
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'the supply is 0: no tokens exist at the block'
  for:
  - evidence-3
  - justification
  - what
- id: paused
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - notes
- id: finalized
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  fn: mintingFinalized()(bool)
  is: false
  says: minting is not finalized at the block
  for:
  - evidence-3
  - what
- id: year-stats
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  fn: getYearlyStats(uint256)(uint256,uint256)
  args:
  - '2026'
  is:
  - '0'
  - '98500000000000000000000'
  says: none of the 98,500-token limit for 2026 has been minted
  for:
  - evidence-3
- id: owner
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  fn: owner()(address)
  is: '0xfadea8188ffe936ba4e8ab3ff7d30835814cc408'
  says: the owner is 0xfadea818
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0xfadea8188ffe936ba4e8ab3ff7d30835814cc408'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: mint-src
  source: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  file: contracts/CareerToken.sol
  lines:
  - 92
  - 101
  has: function mint(address to, uint256 amount) public onlyOwner whenNotFinalized nonReentrant {
  says: only the owner mints, while minting is not finalized, within the yearly limit
  for:
  - evidence-3
  - what
- id: mint-owner
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  from: '0xfadea8188ffe936ba4e8ab3ff7d30835814cc408'
  is: 0x
  says: the owner can mint at the block
  data: '0x40c10f19000000000000000000000000fadea8188ffe936ba4e8ab3ff7d30835814cc40800000000000000000000000000000000000000000000000000000000000003e8'
  for:
  - evidence-3
  - what
- id: mint-other
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  fn: mint(address,uint256)
  args:
  - '0xfadea8188ffe936ba4e8ab3ff7d30835814cc408'
  - '1000'
  from: '0x8400794626Cd0F748976799B0FeA62d3633dAA1f'
  reverts_with: '0x118cdaa7'
  says: an account other than the owner cannot mint
  for:
  - what
- id: permit-recover
  source: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 149
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - justification
  - what
- id: zero-permit
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  data: '0xd505accf0000000000000000000000008400794626cd0f748976799b0fea62d3633daa1f000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  data: '0xd505accf0000000000000000000000008400794626cd0f748976799b0fea62d3633daa1f000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b71525f9effd9690b0a988a16e2f9e102e02cb741690c57e755854490b982a80548802d2d263cd2232669a54ca976c4e28a25fe7531b3830b032a186aab72b738'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: no1271
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b71525f9effd9690b0a988a16e2f9e102e02cb741690c57e755854490b982a80548802d2d263cd2232669a54ca976c4e28a25fe7531b3830b032a186aab72b738'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - evidence-1
  - what
- id: no1271-sel
  selector: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - what
- id: no1271-bytes
  bytecode: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks a holder's account
  for:
  - what
- id: approve
  source: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 128
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 103
  - 105
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - evidence-2
- id: sender
  source: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - action
  - evidence-2
  - justification
- id: approve-direct
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x8400794626Cd0F748976799B0FeA62d3633dAA1f'
  is: true
  says: an account approves a spender by a direct call at the block
  for:
  - evidence-2
  - what
- id: transfer-direct
  call: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0'
  from: '0x8400794626Cd0F748976799B0FeA62d3633dAA1f'
  is: true
  says: an account transfers by a direct call at the block
  for:
  - evidence-2
- id: no-proxy
  storage: '0x42a7ced8c483b0fea6bb727cdc0014e753f91571'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-42a7ced8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CareerToken (CAREER) 0x42a7ced8 is a standalone OpenZeppelin 5.x ERC20Permit token, not a proxy.
    permit recovers the signer with ECDSA.recover and requires it to equal the named owner. If the recovery returns
    zero, it reverts with ECDSAInvalidSignature. There is no ERC-1271 path. approve does the same act by a direct
    call. At block 26,438,999 totalSupply is 0, transfers are not paused and minting is not finalized. The owner
    0xfadea818 has no code and can still mint: 0 of the 98,500-token limit for 2026 is used. The state is dormant,
    and the owner can start it by minting. Rating: INFORMATIONAL migration notice, signed-shortcut-lost (PQ-19).
    A holder whose account takes real code loses permit only. The old LOW rating was lowered. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks confirm live ECDSA-only permit, surviving direct approve, zero supply and available owner minting; PQ-19 fits and no duplicate is filed."
  claims: "fdc06241b0cb6fbad838eb40cf4aae922f241d7d81729f6bb24545714d8e8cf4"
related: []
---

## What happens

The Career Token (CAREER) has a supply of 0; its owner, an account without code, can mint, and a holder could then approve a spender by signature or by a direct call. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x42a7ced8c483b0fea6bb727cdc0014e753f91571#code) accepts only an ECDSA signature of the named holder; a zero recovery reverts.
- [approve and transfer](https://etherscan.io/address/0x42a7ced8c483b0fea6bb727cdc0014e753f91571#code) act for the caller with no signature.
- [The token](https://etherscan.io/address/0x42a7ced8c483b0fea6bb727cdc0014e753f91571#readContract) has a supply of 0; its owner 0xfadea818 can still mint.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 44-67) builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 61) and requires it to equal the named owner (line 62) before _approve (line 66). ECDSA.recover calls ecrecover with all remaining gas and reverts with ECDSAInvalidSignature() when it returns zero (ECDSA lines 148-149, 173). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so that holder's permit reverts; an EIP-7702 delegation still recovers. approve (ERC20 lines 126-128) sets the caller's own allowance, so the holder keeps the same act by a direct call. The token is standalone and holds no supply: totalSupply is 0, minting is not finalized, and the owner 0xfadea818, an account without code, can mint up to the yearly limit (98,500 tokens in 2026, none minted). Transfers are not paused. No other function of CareerToken recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the isValidSignature selector is not in the code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit signed by a fresh key succeeds in an eth_call at the block, and the owner can still mint.
- Ruled out: an unused implementation: this address is not a proxy and its constructor set its name and owner; it is a standalone token.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and a permit only sets an allowance the holder can also set with approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

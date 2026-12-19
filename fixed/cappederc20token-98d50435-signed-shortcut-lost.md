---
id: cappederc20token-98d50435-signed-shortcut-lost
format: 2
title: 'Unminted CULT: holders whose accounts take real code lose signed transfers'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve and transfer stay, and no tokens
  exist today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  name: CappedERC20Token
  code: verified
  code_url: https://etherscan.io/address/0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5#code
  copies: 4
  family: e431d4c5b1328322526eb4c7106c1c82
  upgradeable: 'no'
  admin: '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If CULT is ever minted, tell holders to use approve and transfer, not signatures, once their accounts take
  real code.
evidence_level: source
checks:
- id: name
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  fn: name()(string)
  is: Offering
  says: the token's name is Offering
  for:
  - what
- id: symbol
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  fn: symbol()(string)
  is: CULT
  says: the token's symbol is CULT
  for:
  - what
- id: supply
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'the supply is 0: no tokens exist at the block'
  for:
  - evidence-3
  - justification
  - what
- id: cap
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  fn: cap()(uint256)
  is: '666000000000000000000000000'
  says: the cap is 666,000,000 tokens of 18 decimals, so minting is not capped out
  for:
  - what
- id: mint-src
  source: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  file: contracts/erc20/CappedERC20Token.sol
  lines:
  - 80
  - 82
  has: function mint(address to, uint256 amount) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: a holder of the default admin role mints
  for:
  - evidence-3
  - what
- id: admin-owner
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
  is: true
  says: the owner 0xa9098257 holds the default admin role at the block
  for:
  - evidence-3
  - what
- id: admin-second
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xbc0f710f25878c40feb4537d5e2e322e072c36dc'
  is: true
  says: 0xbc0f710f also holds the default admin role at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  fn: owner()(address)
  is: '0xA9098257dBf58ba7978cc505cd28a5B69eB9ABF8'
  says: owner() is 0xa9098257 at the block
  for:
  - notes
- id: owner-eoa
  code: '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
  min: 265
  says: the owner has sent at least 265 transactions by the block
  for:
  - notes
- id: second-eoa
  code: '0xbc0f710f25878c40feb4537d5e2e322e072c36dc'
  is: empty
  says: 0xbc0f710f has no code at the block
  for:
  - what
- id: mint-admin
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  from: '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
  is: 0x
  says: the owner can mint at the block
  data: '0x40c10f19000000000000000000000000a9098257dbf58ba7978cc505cd28a5b69eb9abf800000000000000000000000000000000000000000000000000000000000003e8'
  for:
  - what
- id: mint-second
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  from: '0xbc0f710f25878c40feb4537d5e2e322e072c36dc'
  is: 0x
  says: 0xbc0f710f can mint at the block
  data: '0x40c10f19000000000000000000000000a9098257dbf58ba7978cc505cd28a5b69eb9abf800000000000000000000000000000000000000000000000000000000000003e8'
  for:
  - what
- id: mint-other
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  fn: mint(address,uint256)
  args:
  - '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
  - '1000'
  from: '0xaD5255fAd5B92FDB5523E7936217494884FC0B15'
  reverts_with: '0xe2517d3f'
  says: an account without the role cannot mint
  for:
  - what
- id: permit-recover
  source: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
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
  source: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - evidence-1
  - what
- id: twa-recover
  source: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  file: contracts/erc20/ERC20MetaTransaction.sol
  line: 251
  has: return ECDSA.recover(digest, v, r, s);
  says: the signed transfer functions recover the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twa-match
  source: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  file: contracts/erc20/ERC20MetaTransaction.sol
  lines:
  - 218
  - 225
  has: _transfer(from, to, value);
  says: a signed transfer requires the recovered address to equal from, then moves from's tokens
  for:
  - evidence-1
  - what
- id: cancel-recover
  source: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  file: contracts/erc20/ERC20MetaTransaction.sol
  line: 184
  has: _recover(_domainSeparatorV4(), v, r, s, data) == authorizer,
  says: cancelAuthorization recovers the authorizer with ECDSA the same way
  for:
  - what
- id: ecdsa-zero
  source: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 143
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - justification
  - what
- id: zero-permit
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  data: '0xd505accf000000000000000000000000c0004278e2fdf10db00e6032b7017df7ad407cdc000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: zero-twa
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  data: '0xe3ee160e000000000000000000000000c0004278e2fdf10db00e6032b7017df7ad407cdc000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000008151000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a signed transfer whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  data: '0xd505accf000000000000000000000000c0004278e2fdf10db00e6032b7017df7ad407cdc000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b69a809561fb5f9b09fa48fa50b7e367d920843c18f4dbe420bd623b0fec701661da33963293bec113ae3b458aeb8604ed276a6a86e2203496ca9089231f22d1c'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: twa-ok
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  data: '0xe3ee160e000000000000000000000000c0004278e2fdf10db00e6032b7017df7ad407cdc000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000008151000000000000000000000000000000000000000000000000000000000000001b2d2fbd117df140325e34335898885e5ad3b2e08e8b5e04fc7e39079ffcd100eb6d73d2c0d916ea86de444a1ba2f49998bd1eeecbcd10863ddc79caa173e08b2e'
  is: 0x
  says: a zero-value transferWithAuthorization a fresh key signed is accepted at the block
  for:
  - evidence-1
- id: fresh-eoa
  code: '0xc0004278e2fdf10db00e6032b7017df7ad407cdc'
  is: empty
  says: the fresh signing key's address has no code at the block
  for:
  - evidence-1
- id: no1271
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b69a809561fb5f9b09fa48fa50b7e367d920843c18f4dbe420bd623b0fec701661da33963293bec113ae3b458aeb8604ed276a6a86e2203496ca9089231f22d1c'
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
  selector: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - what
- id: no1271-legacy
  bytecode: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks a holder's account
  for:
  - what
- id: approve
  source: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 134
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 109
  - 111
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - action
  - evidence-2
  - justification
- id: approve-direct
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xaD5255fAd5B92FDB5523E7936217494884FC0B15'
  is: true
  says: an account approves a spender by a direct call at the block
  for:
  - evidence-2
  - what
- id: transfer-direct
  call: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0'
  from: '0xaD5255fAd5B92FDB5523E7936217494884FC0B15'
  is: true
  says: an account transfers by a direct call at the block
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  is: '0'
  says: the token holds no ETH at the block
  for:
  - notes
- id: no-proxy
  storage: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: deploy-before
  code: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  at: 22471417
  is: empty
  says: no code at the address at block 22,471,417
  for:
  - notes
- id: deploy-at
  code: '0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5'
  at: 22471418
  is: contract
  says: the code is there from block 22,471,418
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
- who: r-98d50435, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CappedERC20Token Offering (CULT) at 0x98d50435 is a standalone token (EIP-1967 slot empty), created
    at block 22,471,418. permit and transferWithAuthorization/receiveWithAuthorization/cancelAuthorization recover
    the signer with OZ ECDSA.recover and require it to equal the named holder. A zero recovery reverts with ECDSAInvalidSignature.
    There is no ERC-1271 path; approve and transfer still act for msg.sender. State at block 26,438,999: totalSupply
    0 under a 666M cap. Admins 0xa9098257 (the owner) and 0xbc0f710f hold DEFAULT_ADMIN_ROLE, have no code, and
    can mint in an eth_call. Fresh-key permit and transferWithAuthorization calls succeed, so the signed path is
    open. Rated dormant INFORMATIONAL PQ-19 signed-shortcut-lost, liveness impact, whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm open ECDSA-only signed paths, surviving direct calls, zero supply and live mint admins; PQ-19 fits and no duplicate is filed."
  claims: "ccbef92e10aa3ce2cf7d6a10560f634f1a690e0328b601c455f4a61c086a093a"
related: []
---

## What happens

The Offering (CULT) token has a supply of 0; two admin accounts without code can mint, and a holder could then approve or move tokens by signature or by a direct call. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5#code) accept only an ECDSA signature of the named holder; a zero recovery reverts.
- [approve and transfer](https://etherscan.io/address/0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5#code) act for the caller with no signature.
- [The token](https://etherscan.io/address/0x98d50435e305d8ec983ad20c87b89e5b10b6f7e5#readContract) has a supply of 0; its admins 0xa9098257 and 0xbc0f710f hold the role that mints.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 44-67) builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 61) and requires it to equal the named owner (line 62). transferWithAuthorization and receiveWithAuthorization go through _transferWithAuthorization (ERC20MetaTransaction, lines 192-226), which recovers with ECDSA.recover (line 251) and requires the result to equal from (line 218) before _transfer; cancelAuthorization recovers the authorizer the same way (line 184). ECDSA.recover calls ecrecover with all remaining gas and reverts with ECDSAInvalidSignature() when it returns zero (ECDSA lines 142-143, 167). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so these signed calls revert for it; approve and transfer (ERC20 lines 109-111, 132-134) still act for msg.sender. The token is standalone (its EIP-1967 slot is empty); its code is absent at block 22,471,417 and present from block 22,471,418. At block 26,438,999 its supply is 0 under a cap of 666,000,000 tokens; the owner 0xa9098257 and 0xbc0f710f both hold DEFAULT_ADMIN_ROLE, have no code, and can mint in an eth_call.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit and a zero-value transferWithAuthorization signed by a fresh key succeed in an eth_call at the block, and both admins can still mint.
- Ruled out: an unused implementation: this address is not a proxy (its EIP-1967 slot is empty) and holds its own name, owner and admins at the block; it is a standalone token.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and an unused authorization escrows nothing a holder cannot void by moving its balance with transfer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

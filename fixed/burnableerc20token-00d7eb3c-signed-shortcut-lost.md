---
id: burnableerc20token-00d7eb3c-signed-shortcut-lost
format: 2
title: 'Unminted GAG: holders whose accounts take real code lose signed transfers'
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
  address: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  name: BurnableERC20Token
  code: verified
  code_url: https://etherscan.io/address/0x00d7eb3c4303465ce2eed9d2a57119b505765a64#code
  copies: 22
  family: a3e860adddf1c8063d60c96cb546e966
  upgradeable: 'no'
  admin: '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If GAG is ever minted, tell holders to use approve and transfer, not signatures, once their accounts take
  real code.
evidence_level: source
checks:
- id: name
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  fn: name()(string)
  is: Fetish Penguin
  says: the token's name is Fetish Penguin
  for:
  - what
- id: symbol
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  fn: symbol()(string)
  is: GAG
  says: the token's symbol is GAG
  for:
  - what
- id: supply
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'the supply is 0: no tokens exist at the block'
  for:
  - evidence-3
  - justification
  - what
- id: mint-src
  source: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  file: contracts/erc20/BurnableERC20Token.sol
  lines:
  - 79
  - 81
  has: function mint(address to, uint256 amount) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: only a holder of the default admin role mints
  for:
  - evidence-3
  - what
- id: admin-owner
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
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
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf97ef68cce775a651d64ebee8cb384273ed99691'
  is: true
  says: 0xf97ef68c also holds the default admin role at the block
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: second-eoa
  code: '0xf97ef68cce775a651d64ebee8cb384273ed99691'
  is: empty
  says: 0xf97ef68c has no code at the block
  for:
  - what
- id: mint-admin
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  data: '0x40c10f19000000000000000000000000a9098257dbf58ba7978cc505cd28a5b69eb9abf800000000000000000000000000000000000000000000000000000000000003e8'
  from: '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
  is: 0x
  says: the owner can mint at the block
  for:
  - what
- id: mint-other
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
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
  source: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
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
  source: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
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
  source: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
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
  source: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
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
  source: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  file: contracts/erc20/ERC20MetaTransaction.sol
  line: 184
  has: _recover(_domainSeparatorV4(), v, r, s, data) == authorizer,
  says: cancelAuthorization recovers the authorizer with ECDSA the same way
  for:
  - what
- id: ecdsa-zero
  source: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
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
  source: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - justification
  - what
- id: zero-permit
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  data: '0xd505accf000000000000000000000000ad5255fad5b92fdb5523e7936217494884fc0b15000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: zero-twa
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  data: '0xe3ee160e000000000000000000000000ad5255fad5b92fdb5523e7936217494884fc0b15000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000008151000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a signed transfer whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  data: '0xd505accf000000000000000000000000ad5255fad5b92fdb5523e7936217494884fc0b15000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b7c81f9587d32eb3c2c67ae5198d4cdf136838a89dca3bfe326f96e81424e7bf01539506cf2fb42d0944b0af777d40d1a79e40eca2cce8210acad275cb7ddbfe6'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: twa-ok
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  data: '0xe3ee160e000000000000000000000000ad5255fad5b92fdb5523e7936217494884fc0b15000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000008151000000000000000000000000000000000000000000000000000000000000001b30f5faafb490d6cd5b057597a6c5772868fdbb9fe26f08d29a10b559718be5de3376fedd765f26d0cc60fa7dadd89545f8d4aa2e5f539b4afcca99fe944318ad'
  is: 0x
  says: a zero-value transferWithAuthorization a fresh key signed is accepted at the block
  for:
  - evidence-1
- id: no1271
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b7c81f9587d32eb3c2c67ae5198d4cdf136838a89dca3bfe326f96e81424e7bf01539506cf2fb42d0944b0af777d40d1a79e40eca2cce8210acad275cb7ddbfe6'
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
  selector: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - what
- id: no1271-legacy
  bytecode: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks a holder's account
  for:
  - what
- id: approve
  source: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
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
  source: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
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
  source: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - action
  - evidence-2
  - justification
- id: approve-direct
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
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
  call: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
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
- id: no-proxy
  storage: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: deploy-tx
  tx: '0x997c78100159974b85585777ebe7427b3bdc9fd59b66fee8eecb00a4c054af42'
  ok: true
  says: the owner's transaction at block 22,928,946 created this token, granting the admin role to 0xa9098257 and
    0xf97ef68c
  for:
  - notes
- id: deploy-before
  code: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  at: 22928945
  is: empty
  says: no code at the address at block 22,928,945
  for:
  - notes
- id: deploy-at
  code: '0x00d7eb3c4303465ce2eed9d2a57119b505765a64'
  at: 22928946
  is: contract
  says: the code is there from block 22,928,946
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
- who: r-00d7eb3c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BurnableERC20Token (Fetish Penguin, GAG) at 0x00d7eb3c, deployed at block 22,928,946. permit,
    transferWithAuthorization, receiveWithAuthorization and cancelAuthorization recover the signer with OZ 5 ECDSA.recover
    and require it to equal the named holder. A zero recovery reverts with ECDSAInvalidSignature, and there is no
    ERC-1271 path. approve and transfer still work by direct call. At block 26,438,999 the supply is 0. Two admin
    EOAs, 0xa9098257 (the owner) and 0xf97ef68c, hold DEFAULT_ADMIN_ROLE and can mint; an eth_call of mint from
    the owner succeeds. Freshly signed permit and transferWithAuthorization calls succeed in eth_call. State: dormant,
    with a live admin that can start it. Rating: INFORMATIONAL migration notice, pattern PQ-19. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish open ECDSA-only signed paths, surviving direct approve/transfer calls, zero supply and live mint authority; no duplicate is filed."
  claims: "5fe76af7a9282681046854c2ea3a83609f88f31e3259b4817789eb909dd4e97f"
related: []
---

## What happens

The Fetish Penguin (GAG) token has a supply of 0; two admin accounts without code can mint, and a holder could then approve or move tokens by signature or by a direct call. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0x00d7eb3c4303465ce2eed9d2a57119b505765a64#code) accept only an ECDSA signature of the named holder; a zero recovery reverts.
- [approve and transfer](https://etherscan.io/address/0x00d7eb3c4303465ce2eed9d2a57119b505765a64#code) act for the caller with no signature.
- [The token](https://etherscan.io/address/0x00d7eb3c4303465ce2eed9d2a57119b505765a64#readContract) has a supply of 0; its admins 0xa9098257 and 0xf97ef68c hold the role that mints.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 44-67) builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 61) and requires it to equal the named owner (line 62). transferWithAuthorization and receiveWithAuthorization go through _transferWithAuthorization (ERC20MetaTransaction, lines 192-226), which recovers with ECDSA.recover (line 251) and requires the result to equal from (line 218) before _transfer; cancelAuthorization recovers the authorizer the same way (line 184). ECDSA.recover calls ecrecover with all remaining gas and reverts with ECDSAInvalidSignature() when it returns zero (ECDSA lines 142-143, 167). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so these signed calls revert; an EIP-7702 delegation still recovers. No path asks the holder's account through ERC-1271. approve and transfer (ERC20 lines 109-111, 132-134) act for msg.sender, so such a holder keeps both by direct call. At the block the supply is 0; mint and mintBatch need DEFAULT_ADMIN_ROLE, held by the owner 0xa9098257 and by 0xf97ef68c, both without code, and an eth_call of mint from the owner succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 22 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit and a zero-value transferWithAuthorization signed by a fresh key succeed in an eth_call at the block, and the admin can still mint.
- Ruled out: an unused implementation: this address is not a proxy and its constructor set its name, owner and admins; it is a standalone token.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and an unused authorization escrows nothing a holder cannot void by moving its balance with transfer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

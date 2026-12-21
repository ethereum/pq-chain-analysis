---
id: erc20token-6317664b-signed-shortcut-lost
format: 2
title: 'Unminted HIT: holders whose accounts take real code lose signed transfers'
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
  address: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  name: ERC20Token
  code: verified
  code_url: https://etherscan.io/address/0x6317664bdf95134b4e86841c04b5be93e0d96b6c#code
  copies: 11
  family: 0d55df281eba135740067cab0f355bcc
  upgradeable: 'no'
  admin: '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If HIT is ever minted, tell holders to use approve and transfer, not signatures, once their accounts take
  real code.
evidence_level: source
checks:
- id: name
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  fn: name()(string)
  is: Disco
  says: the token's name is Disco
  for:
  - what
- id: symbol
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  fn: symbol()(string)
  is: HIT
  says: the token's symbol is HIT
  for:
  - what
- id: supply
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'the supply is 0: no tokens exist at the block'
  for:
  - evidence-3
  - justification
  - what
- id: mint-src
  source: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  file: contracts/erc20/ERC20Token.sol
  lines:
  - 78
  - 80
  has: function mint(address to, uint256 amount) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: only a holder of the default admin role mints
  for:
  - evidence-3
  - what
- id: admin-owner
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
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
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xbc0f710f25878c40feb4537d5e2e322e072c36dc'
  is: true
  says: 0xbc0f710f also holds the default admin role at the block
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
  code: '0xbc0f710f25878c40feb4537d5e2e322e072c36dc'
  is: empty
  says: 0xbc0f710f has no code at the block
  for:
  - what
- id: mint-admin
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  data: '0x40c10f19000000000000000000000000a9098257dbf58ba7978cc505cd28a5b69eb9abf800000000000000000000000000000000000000000000000000000000000003e8'
  from: '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
  is: 0x
  says: the owner can mint at the block
  for:
  - what
- id: mint-other
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  fn: mint(address,uint256)
  args:
  - '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
  - '1000'
  from: '0x367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12'
  reverts_with: '0xe2517d3f'
  says: an account without the role cannot mint
  for:
  - what
- id: permit-recover
  source: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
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
  source: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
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
  source: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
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
  source: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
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
  source: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  file: contracts/erc20/ERC20MetaTransaction.sol
  line: 184
  has: _recover(_domainSeparatorV4(), v, r, s, data) == authorizer,
  says: cancelAuthorization recovers the authorizer with ECDSA the same way
  for:
  - what
- id: ecdsa-zero
  source: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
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
  source: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - justification
  - what
- id: zero-permit
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  data: '0xd505accf000000000000000000000000367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: zero-twa
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  data: '0xe3ee160e000000000000000000000000367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000008151000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a signed transfer whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  data: '0xd505accf000000000000000000000000367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cc18a478d7bde1347f66a26505d16c4d522cff6b96d745895ab06e34c0f0a9e522fbe084ee467e524ba68dbfdedde03b26b1aec1c5fa1bbdea975994f8bc1ec0d'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  from: '0x367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12'
  for:
  - evidence-1
- id: twa-ok
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  data: '0xe3ee160e000000000000000000000000367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000008151000000000000000000000000000000000000000000000000000000000000001bb30a406bc585bc3966aac94ad8e5e4058ff3e082a863991caf6ae3b2b12d1ac6164f67c01f3cdfcc2e27d1036ab1dcd854040a65c680a63caf7d15b13601f814'
  is: 0x
  says: a zero-value transferWithAuthorization a fresh key signed is accepted at the block
  from: '0x367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12'
  for:
  - evidence-1
- id: no1271
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cc18a478d7bde1347f66a26505d16c4d522cff6b96d745895ab06e34c0f0a9e522fbe084ee467e524ba68dbfdedde03b26b1aec1c5fa1bbdea975994f8bc1ec0d'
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
  selector: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - what
- id: no1271-legacy
  bytecode: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks a holder's account
  for:
  - what
- id: approve
  source: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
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
  source: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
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
  source: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - action
  - evidence-2
  - justification
- id: approve-direct
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12'
  is: true
  says: an account approves a spender by a direct call at the block
  for:
  - evidence-2
  - what
- id: transfer-direct
  call: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0'
  from: '0x367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12'
  is: true
  says: an account transfers by a direct call at the block
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: deploy-tx
  tx: '0x548148b2fe7d32029df1b1168b691c47fc8faf2427926cc78de9c5271acfca05'
  ok: true
  says: the owner's transaction at block 22,481,298 created this token, granting the admin role to 0xa9098257 and
    0xbc0f710f
  for:
  - notes
- id: deploy-before
  code: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  at: 22481297
  is: empty
  says: no code at the address at block 22,481,297
  for:
  - notes
- id: deploy-at
  code: '0x6317664bdf95134b4e86841c04b5be93e0d96b6c'
  at: 22481298
  is: contract
  says: the code is there from block 22,481,298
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
- who: r-6317664b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC20Token Disco (HIT) at 0x6317664b, Venly code, not a proxy, created at block 22,481,298. permit,
    transferWithAuthorization and receiveWithAuthorization accept a holder only if OpenZeppelin ECDSA.recover returns
    that holder''s address, and cancelAuthorization works the same way. A zero recovery reverts with ECDSAInvalidSignature.
    There is no ERC-1271 path. approve and transfer act for msg.sender with no signature. At block 26,438,999 totalSupply
    is 0, so the token is dormant. Admins 0xa9098257 (also the owner) and 0xbc0f710f have no code and hold DEFAULT_ADMIN_ROLE,
    and a mint from the owner succeeds in an eth_call. A signed permit and a signed transferWithAuthorization from
    a fresh key succeed at the block. Rated INFORMATIONAL as a migration notice: a holder whose account takes real
    code loses only the signed way. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks confirm live ECDSA-only signed paths, surviving direct calls, zero HIT supply and live mint admins; PQ-19 fits and no duplicate exists."
  claims: "2ef0cffaf1cadc4fadc3b078cb61c89985f6634ea1ef793bc41ef7a2626f4f2c"
related: []
---

## What happens

The Disco (HIT) token has a supply of 0; two admin accounts without code can mint, and a holder could then approve or move tokens by signature or by a direct call. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0x6317664bdf95134b4e86841c04b5be93e0d96b6c#code) accept only an ECDSA signature of the named holder; a zero recovery reverts.
- [approve and transfer](https://etherscan.io/address/0x6317664bdf95134b4e86841c04b5be93e0d96b6c#code) act for the caller with no signature.
- [The token](https://etherscan.io/address/0x6317664bdf95134b4e86841c04b5be93e0d96b6c#readContract) has a supply of 0; its admins 0xa9098257 and 0xbc0f710f hold the role that mints.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 44-67) builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 61) and requires it to equal the named owner (line 62). transferWithAuthorization and receiveWithAuthorization go through _transferWithAuthorization (ERC20MetaTransaction, lines 192-226), which recovers with ECDSA.recover (line 251) and requires the result to equal from (line 218) before _transfer; cancelAuthorization recovers the authorizer the same way (line 184). ECDSA.recover calls ecrecover with all remaining gas and reverts with ECDSAInvalidSignature() when it returns zero (ECDSA lines 142-143, 167). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so these signed calls revert; an EIP-7702 delegation still recovers. No path asks the holder's account through ERC-1271. approve and transfer (ERC20 lines 109-111, 132-134) act for msg.sender, so such a holder keeps both by direct call. At the block the supply is 0; mint and mintBatch need DEFAULT_ADMIN_ROLE, held by the owner 0xa9098257 and by 0xbc0f710f, both without code, and an eth_call of mint from the owner succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit and a zero-value transferWithAuthorization signed by a fresh key succeed in an eth_call at the block, and the admin can still mint.
- Ruled out: an unused implementation: this address is not a proxy and its constructor set its name, owner and admins; it is a standalone token.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and an unused authorization escrows nothing a holder cannot void by moving its balance with transfer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

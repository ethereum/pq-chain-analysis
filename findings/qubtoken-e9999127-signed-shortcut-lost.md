---
id: qubtoken-e9999127-signed-shortcut-lost
format: 2
title: 'Unminted QUB: holders whose accounts take real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve stays, and no tokens exist today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  name: QUBToken
  code: verified
  code_url: https://etherscan.io/address/0xe9999127962e7039e7fbd98b3f2250501f5c21dd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If QUB is ever minted, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  fn: name()(string)
  is: QUB
  says: the token's name is QUB
  for:
  - what
- id: symbol
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  fn: symbol()(string)
  is: QUB
  says: the token's symbol is QUB
  for:
  - what
- id: supply
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'the supply is 0: no tokens exist at the block'
  for:
  - evidence-3
  - justification
  - what
- id: mint-src
  source: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  file: contracts/QUBToken.sol
  lines:
  - 16
  - 18
  has: function mint(address to, uint256 amount) external onlyRole(MINTER_ROLE) {
  says: only a holder of MINTER_ROLE mints
  for:
  - what
- id: minter-admin
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers MINTER_ROLE
  for:
  - what
- id: grant-src
  source: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 145
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: a holder of a role's admin role grants that role
  for:
  - what
- id: admin-safe
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x777d974cc3b67396efee653ab5ac9f5664c6024d'
  is: true
  says: the Safe 0x777d974c holds the default admin role at the block
  for:
  - evidence-3
  - what
- id: deployer-gone
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x12f26b975a1aae75cef54557e7e9a7664b9067fc'
  is: false
  says: the deployer 0x12f26b97 no longer holds the default admin role
  for:
  - notes
- id: safe-threshold
  call: '0x777d974cc3b67396efee653ab5ac9f5664c6024d'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs 2 signatures
  for:
  - evidence-3
  - what
- id: safe-owners
  call: '0x777d974cc3b67396efee653ab5ac9f5664c6024d'
  fn: getOwners()(address[])
  is:
  - '0x79828c023e31d4f4f22cfd60f9f5180495777a82'
  - '0x46ac50104f9438c45732c5343aa44b319dc88b7e'
  says: the admin Safe has 2 owners
  for:
  - what
- id: safe-version
  call: '0x777d974cc3b67396efee653ab5ac9f5664c6024d'
  fn: VERSION()(string)
  is: 1.4.1
  says: the admin is a Safe 1.4.1
  for:
  - what
- id: safe-singleton
  storage: '0x777d974cc3b67396efee653ab5ac9f5664c6024d'
  slot: '0x0'
  is: '0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a'
  says: the admin Safe runs the Safe 1.4.1 singleton 0x41675c09
  for:
  - what
- id: owner1-eoa
  code: '0x79828c023e31d4f4f22cfd60f9f5180495777a82'
  is: empty
  says: Safe owner 0x79828c02 has no code at the block
  for:
  - what
- id: owner2-eoa
  code: '0x46ac50104f9438c45732c5343aa44b319dc88b7e'
  is: empty
  says: Safe owner 0x46ac5010 has no code at the block
  for:
  - what
- id: grant-sim
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  from: '0x777d974cc3b67396efee653ab5ac9f5664c6024d'
  is: 0x
  says: the admin Safe can grant MINTER_ROLE at the block
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000000000000000000000000000000000000000beef'
  for:
  - what
- id: mint-norole
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  from: '0x777d974cc3b67396efee653ab5ac9f5664c6024d'
  reverts: true
  says: an account without MINTER_ROLE, even the admin, cannot mint before granting it
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8'
  for:
  - what
- id: presale-minter
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x5670b2e3c1e6efa97e41eb901cfc3a449e9b6c26'
  is: true
  says: the presale 0x5670b2e3 holds MINTER_ROLE
  for:
  - notes
- id: presale-token
  call: '0x5670b2e3c1e6efa97e41eb901cfc3a449e9b6c26'
  fn: token()(address)
  is: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  says: the presale mints this token
  for:
  - notes
- id: presale-paused
  call: '0x5670b2e3c1e6efa97e41eb901cfc3a449e9b6c26'
  fn: paused()(bool)
  is: true
  says: the presale is paused at the block
  for:
  - notes
- id: presale-raised
  call: '0x5670b2e3c1e6efa97e41eb901cfc3a449e9b6c26'
  fn: totalRaisedWei()(uint256)
  is: '0'
  says: the presale raised 0
  for:
  - notes
- id: presale-end
  call: '0x5670b2e3c1e6efa97e41eb901cfc3a449e9b6c26'
  fn: endBlock()(uint256)
  is: '23405776'
  says: the presale's endBlock is 23,405,776
  for:
  - notes
- id: presale-buy
  call: '0x5670b2e3c1e6efa97e41eb901cfc3a449e9b6c26'
  reverts_with: 'Pausable: paused'
  says: a purchase from the presale reverts at the block
  data: '0xa6f2ae3a'
  for:
  - notes
- id: permit-recover
  source: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 65
  - 67
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on that error
  for:
  - evidence-1
  - justification
  - what
- id: zero-permit
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  data: '0xd505accf0000000000000000000000008f952f740ef253a9c1f168447bc72c7e05319c2b000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature'
  says: a permit whose signature recovers to zero reverts at the block
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  data: '0xd505accf0000000000000000000000008f952f740ef253a9c1f168447bc72c7e05319c2b000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bea6d23aca511120322d82da2e301b2565710f0173aeec4e22a0d982daec1b72c640152624e8083df3ba3dae94e750534fba7531df538812b3067b55c84b994e5'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: no1271
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bea6d23aca511120322d82da2e301b2565710f0173aeec4e22a0d982daec1b72c640152624e8083df3ba3dae94e750534fba7531df538812b3067b55c84b994e5'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - evidence-1
  - what
- id: no1271-sel
  selector: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - what
- id: no1271-bytes
  bytecode: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks a holder's account
  for:
  - what
- id: approve
  source: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 113
  - 115
  has: _transfer(owner, to, amount);
  says: transfer moves the caller's own tokens with no signature
  for:
  - evidence-2
- id: sender
  source: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x8F952F740EF253A9C1f168447bc72C7E05319c2b'
  is: true
  says: an account approves a spender by a direct call at the block
  for:
  - evidence-2
  - what
- id: transfer-direct
  call: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0'
  from: '0x8F952F740EF253A9C1f168447bc72C7E05319c2b'
  is: true
  says: an account transfers by a direct call at the block
  for:
  - evidence-2
- id: no-proxy
  storage: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: deploy-before
  code: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  at: 23348064
  is: empty
  says: no code at the address at block 23,348,064
  for:
  - notes
- id: deploy-at
  code: '0xe9999127962e7039e7fbd98b3f2250501f5c21dd'
  at: 23348065
  is: contract
  says: the code is there from block 23,348,065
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
- who: r-e9999127, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QUBToken 0xe9999127 is a standalone OZ 4.9 ERC20Permit with role-based minting. permit recovers
    the signer with ECDSA.recover, requires it to equal the owner, then sets the allowance. A zero recovery reverts
    with "ECDSA: invalid signature". There is no ERC-1271 path, so a holder whose account takes real code loses
    permit only and keeps approve. State at block 26438999: totalSupply 0. The default admin role, which administers
    MINTER_ROLE, is held by the 2-of-2 Safe 1.4.1 at 0x777d974c, whose two owners have no code; an eth_call shows
    it can grant MINTER_ROLE. The presale 0x5670b2e3 holds MINTER_ROLE but is paused, raised 0, endBlock 23405776.
    Code first appears at block 23348065. Rating: INFORMATIONAL, PQ-19, dormant (unminted). The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks confirm live ECDSA-only permit, surviving direct approve, zero supply and a live mint-role admin; PQ-19 fits and no duplicate exists."
  claims: "cba0718070971ee94b2a0208d9e56c0c4598c7b651c9d5f913e77516ec5d7ba3"
related: []
---

## What happens

The QUB token has a supply of 0; its admin, a 2-of-2 Safe, can grant the role that mints, and a holder could then approve a spender by signature (permit) or by a direct call. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe9999127962e7039e7fbd98b3f2250501f5c21dd#code) accepts only an ECDSA signature of the named holder; a zero recovery reverts.
- [approve and transfer](https://etherscan.io/address/0xe9999127962e7039e7fbd98b3f2250501f5c21dd#code) act for the caller with no signature.
- [The token](https://etherscan.io/address/0xe9999127962e7039e7fbd98b3f2250501f5c21dd#readContract) has a supply of 0; the Safe 0x777d974c holds the admin role.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 49-68) builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 64), requires it to equal the named owner (line 65) and sets that owner's allowance (line 67). ECDSA.tryRecover calls ecrecover with all remaining gas and turns a zero result into InvalidSignature (lines 139-141), which recover reverts with "ECDSA: invalid signature" (line 27). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so that holder's permits revert; approve (ERC20, lines 136-139) still sets the caller's own allowance with no signature. The code never asks a holder's account through ERC-1271. QUBToken (lines 9-19) is a plain ERC-20 with permit; mint needs MINTER_ROLE, whose admin role is the default admin. At block 26,438,999 the supply is 0, the 2-of-2 Safe 1.4.1 at 0x777d974c holds the default admin role and can grant MINTER_ROLE, and the presale contract 0x5670b2e3 holds MINTER_ROLE but is paused, raised 0 and its endBlock is 23,405,776.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit signed by a fresh key succeeds in an eth_call at the block, and the admin Safe can grant the minting role in an eth_call.
- Ruled out: an unused implementation: this address is not a proxy (EIP-1967 slot empty) and its code appeared at block 23,348,065; it is a standalone token.
- Ruled out: a mint through the presale 0x5670b2e3: it holds MINTER_ROLE, but it is paused, has raised 0, and its endBlock is 23,405,776; buy reverts with Pausable: paused at the block.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and permit only sets an allowance the holder can also set with approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

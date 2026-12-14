---
id: fusd-16054696-signed-shortcut-lost
format: 2
title: 'Dormant FUSD: permits stop for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only permits of holders who move to real code stop; approve still works, and no FUSD exists today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x160546967215766dcf709730b21084fb632b2c12'
  name: FUSD
  project: finchain
  code: verified
  code_url: https://etherscan.io/address/0x806510d41db7ab5bb6635f358b944047129f6dab#code
  proxy_of: '0x806510d41db7ab5bb6635f358b944047129f6dab'
  copies: 17
  family: 06f07362e2cc1b85a5b2dd6c566a9366
  upgradeable: 'yes'
  admin: '0x8ee04656fe22be3aeab2918d9ca0048932a70abb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If FUSD is ever minted, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  fn: name()(string)
  is: FinChain Dollar
  says: the token's name is FinChain Dollar
  for:
  - what
- id: symbol
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  fn: symbol()(string)
  is: FUSD
  says: the token's symbol is FUSD
  for:
  - what
- id: team
  source: '0x806510d41db7ab5bb6635f358b944047129f6dab'
  file: contracts/fusd/FUSD.sol
  line: 19
  has: '@author Finchain Team'
  says: the verified source names Finchain as its author
  for:
  - project
- id: supply
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  fn: totalSupply()(uint256)
  is: '0'
  says: no FUSD exists at the block
  for:
  - evidence-2
  - justification
  - what
- id: shares
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  fn: totalShares()(uint256)
  is: '0'
  says: no account holds FUSD shares
  for:
  - what
- id: multiplier
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  fn: getBonusMultiplier()(uint256)
  is: '0'
  says: FUSD's bonus multiplier is 0 at the block
  for:
  - evidence-2
  - what
- id: lp-slot
  storage: '0x160546967215766dcf709730b21084fb632b2c12'
  slot: '0xc5d59dbfc64fc2aca8893c1bca323a8f71c6e9d6f511dd193e3fabd76b952e04'
  is: '0x0000000000000000000000009b0cd21b83b9ebff3b1d9b0685e028c0c2f45a79'
  says: FUSD's lp field is FUSDLP at 0x9b0c...5a79
  for:
  - what
- id: lp-name
  call: '0x9b0cd21b83b9ebff3b1d9b0685e028c0c2f45a79'
  fn: name()(string)
  is: FinChain Dollar LP
  says: 0x9b0c...5a79 is FinChain Dollar LP
  for:
  - notes
- id: lp-rate
  call: '0x9b0cd21b83b9ebff3b1d9b0685e028c0c2f45a79'
  fn: getExchangeRateWithAdjustment()(uint256)
  is: '0'
  says: FUSDLP reports a rate of 0
  for:
  - evidence-2
  - what
- id: lp-supply
  call: '0x9b0cd21b83b9ebff3b1d9b0685e028c0c2f45a79'
  fn: totalSupply()(uint256)
  is: '0'
  says: no FUSDLP exists at the block
  for:
  - notes
- id: bonus-src
  source: '0x806510d41db7ab5bb6635f358b944047129f6dab'
  file: contracts/fusd/FUSD.sol
  lines:
  - 477
  - 480
  has: uint256 bonusMultiplier = IFUSDLP($.lp).getExchangeRateWithAdjustment();
  says: the bonus multiplier is FUSDLP's adjusted exchange rate
  for:
  - what
- id: shares-src
  source: '0x806510d41db7ab5bb6635f358b944047129f6dab'
  file: contracts/fusd/FUSD.sol
  lines:
  - 459
  - 461
  has: return amount.mulDiv(_BASE_DECIMALS, getBonusMultiplier());
  says: every amount is divided by the bonus multiplier to get shares
  for:
  - what
- id: update-src
  source: '0x806510d41db7ab5bb6635f358b944047129f6dab'
  file: contracts/fusd/FUSD.sol
  line: 354
  has: uint256 shares = convertToShares(amount);
  says: every mint, transfer and burn converts its amount to shares first
  for:
  - what
- id: muldiv-zero
  source: '0x806510d41db7ab5bb6635f358b944047129f6dab'
  file: '@openzeppelin/contracts/utils/math/Math.sol'
  line: 213
  has: return low / denominator;
  says: mulDiv reverts on a zero denominator
  for:
  - what
- id: mint-src
  source: '0x806510d41db7ab5bb6635f358b944047129f6dab'
  file: contracts/fusd/FUSD.sol
  line: 191
  has: function mint(address to, uint256 amount) external onlyRole(MINTER_ROLE) whenNotPaused {
  says: only an account with MINTER_ROLE mints
  for:
  - evidence-2
- id: minters
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '3'
  says: three accounts hold MINTER_ROLE
  for:
  - evidence-2
- id: minter
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x7c12d0a7b5f15f09a28895157c8e67b657035a10'
  is: true
  says: 0x7c12...5a10 holds MINTER_ROLE
  for:
  - evidence-2
- id: mint-reverts
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  data: '0x40c10f190000000000000000000000007c12d0a7b5f15f09a28895157c8e67b657035a100000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x7c12d0a7b5f15f09a28895157c8e67b657035a10'
  reverts_with: '0x4e487b710000000000000000000000000000000000000000000000000000000000000012'
  says: a minter's mint of 1 FUSD reverts with a division by zero at the block
  for:
  - evidence-2
  - what
- id: mint-with-rate
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  data: '0x40c10f190000000000000000000000007c12d0a7b5f15f09a28895157c8e67b657035a100000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x7c12d0a7b5f15f09a28895157c8e67b657035a10'
  override:
    '0x9b0cd21b83b9ebff3b1d9b0685e028c0c2f45a79':
      code: '0x670de0b6b3a764000060005260206000f3'
  is: 0x
  says: the same mint succeeds when FUSDLP answers a rate of 1e18
  for:
  - action
  - evidence-2
  - what
- id: transfer-reverts
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0'
  from: '0x7c12d0a7b5f15f09a28895157c8e67b657035a10'
  reverts_with: '0x4e487b710000000000000000000000000000000000000000000000000000000000000012'
  says: even a transfer of 0 reverts with a division by zero at the block
  for:
  - what
- id: paused
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  fn: paused()(bool)
  is: false
  says: FUSD is not paused
  for:
  - notes
- id: permit-src
  source: '0x806510d41db7ab5bb6635f358b944047129f6dab'
  file: contracts/fusd/FUSD.sol
  lines:
  - 427
  - 436
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner named in the call, then sets that
    owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x806510d41db7ab5bb6635f358b944047129f6dab'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA calls ecrecover and treats a zero result as an invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0x806510d41db7ab5bb6635f358b944047129f6dab'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  data: '0xd505accf00000000000000000000000031c7cba94a68727300988b88f417bcec8e76e414000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001beaaf310e7255ae500ae6f5bf6a5f1c8c5b1b08b221b4cffb89f260a8dfb1bda625214c54f82561fc16a98d15dc1278429ce389b8ec28975a19a7f9fba452bfa3'
  is: 0x
  says: a permit signed by a fresh key with no code succeeds at the block
  for:
  - evidence-1
  - what
- id: permit-zero
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  data: '0xd505accf00000000000000000000000031c7cba94a68727300988b88f417bcec8e76e414000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers zero reverts with ECDSAInvalidSignature()
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x806510d41db7ab5bb6635f358b944047129f6dab'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0x806510d41db7ab5bb6635f358b944047129f6dab'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - what
- id: approve-src
  source: '0x806510d41db7ab5bb6635f358b944047129f6dab'
  file: contracts/fusd/FUSD.sol
  lines:
  - 217
  - 221
  has: _approve(_owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xc61f22aa3a6469f4f90994421f4570459217c215'
  is: true
  says: an account approves a spender by a direct call at the block
  for:
  - action
  - justification
  - what
- id: admin-role
  call: '0x160546967215766dcf709730b21084fb632b2c12'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc61f22aa3a6469f4f90994421f4570459217c215'
  is: true
  says: 0xc61f...c215 holds the default admin role
  for:
  - evidence-3
- id: pa-impl
  call: '0x8ee04656fe22be3aeab2918d9ca0048932a70abb'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x160546967215766dcf709730b21084fb632b2c12'
  is: '0x806510D41db7ab5Bb6635f358b944047129F6dAb'
  says: the ProxyAdmin runs FUSD's implementation behind this proxy
  for:
  - evidence-3
- id: pa-owner
  call: '0x8ee04656fe22be3aeab2918d9ca0048932a70abb'
  fn: owner()(address)
  is: '0xC61F22aa3A6469f4F90994421F4570459217c215'
  says: 0xc61f...c215 owns the ProxyAdmin
  for:
  - evidence-3
- id: admin-code
  code: '0xc61f22aa3a6469f4f90994421f4570459217c215'
  is: empty
  says: 0xc61f...c215 is an account with no code
  for:
  - evidence-3
- id: upgrade-owner
  call: '0x8ee04656fe22be3aeab2918d9ca0048932a70abb'
  data: '0x99a88ec4000000000000000000000000160546967215766dcf709730b21084fb632b2c12000000000000000000000000806510d41db7ab5bb6635f358b944047129f6dab'
  from: '0xc61f22aa3a6469f4f90994421f4570459217c215'
  is: 0x
  says: the ProxyAdmin's owner can upgrade this proxy at the block
  for:
  - evidence-3
- id: upgrade-other
  call: '0x8ee04656fe22be3aeab2918d9ca0048932a70abb'
  data: '0x99a88ec4000000000000000000000000160546967215766dcf709730b21084fb632b2c12000000000000000000000000806510d41db7ab5bb6635f358b944047129f6dab'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-16054696, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FUSD (FinChain Dollar) proxy 0x16054696 runs implementation 0x806510d4. permit recovers the EIP-712
    digest with OZ ECDSA.recover and requires the named owner; a zero recovery reverts; there is no ERC-1271 path.
    approve does the same act without a signature. At block 26438999 it is not paused, totalSupply and totalShares
    are 0, and the bonus multiplier (FUSDLP 0x9b0c getExchangeRateWithAdjustment) is 0, so mints and transfers revert
    with a division by zero. With FUSDLP stubbed to answer a nonzero rate, a minter''s mint succeeds, and three
    accounts hold MINTER_ROLE. ProxyAdmin 0x8ee0 is owned by 0xc61f, an account with no code that also holds the
    default admin role; it can upgrade the proxy. Status: dormant. Rating: INFORMATIONAL PQ-19 (a signed shortcut
    is lost; approve still works). The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish ECDSA-only permit, surviving approve, zero supply, rate-blocked minting and live upgrade authority; no duplicate exists."
  claims: "57f72f8254776b04f6c1cc82bf48978ce04dd8c83187c5a657024bed5a08e478"
related: []
---

## What happens

FinChain Dollar (FUSD) lets a holder approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. It is dormant: no FUSD exists, and mints and transfers revert while FUSDLP's rate is 0.

## Evidence

- [permit](https://etherscan.io/address/0x806510d41db7ab5bb6635f358b944047129f6dab#code) accepts a signature only when ECDSA recovers the named owner; a zero recovery reverts. approve needs none.
- [The token](https://etherscan.io/address/0x160546967215766dcf709730b21084fb632b2c12#readContract) has a supply of 0 and a multiplier of 0; its three minters can mint once FUSDLP reports a rate.
- [Its ProxyAdmin](https://etherscan.io/address/0x8ee04656fe22be3aeab2918d9ca0048932a70abb#code) is owned by 0xc61f...c215, an account with no code that also holds FUSD's admin role and can upgrade it.

## Reviewer notes

### Mechanism

permit (FUSD lines 419-437) builds the EIP-712 digest with the owner's nonce, recovers it with OpenZeppelin ECDSA.recover (line 430), reverts unless the result equals the named owner (line 432) and sets the allowance. ECDSA calls ecrecover with all gas and reverts with ECDSAInvalidSignature() on a zero result (ECDSA lines 148-150, 173). Under EIP-8151 ecrecover returns zero for an owner whose account has real code, so permit reverts for that holder; approve (lines 217-221) sets the same allowance for msg.sender. There is no ERC-1271 branch. At block 26,438,999 the proxy runs implementation 0x8065...6dab, is not paused, and totalSupply and totalShares are 0. Every mint, transfer and burn converts the amount with mulDiv by getBonusMultiplier (lines 354, 459-461), which is FUSDLP's getExchangeRateWithAdjustment (lines 477-480); FUSDLP 0x9b0c...5a79 reports 0, so a minter's mint and a transfer of 0 revert with a division by zero. With FUSDLP stubbed to answer 1e18, the same mint succeeds. Three accounts hold MINTER_ROLE. The ProxyAdmin 0x8ee0...0abb, owned by 0xc61f...c215 (no code, also the default admin), can upgrade the proxy.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither ERC-1271 selector is in the implementation's code, and permit has no such branch (lines 419-437).
- Ruled out: a closed path: paused() is false, a permit signed by a fresh key succeeds in an eth_call at the block, and a minter's mint succeeds once FUSDLP reports a nonzero rate.
- Ruled out: an unused implementation: this address is the proxy that holds FUSD's state (name, lp field, roles); the ProxyAdmin points it at 0x8065...6dab.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas and no party holds a signature that FUSD checks later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

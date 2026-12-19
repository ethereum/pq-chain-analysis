---
id: sowakaerc20v3-ddfbe917-signed-shortcut-lost
format: 2
title: Sowaka SWK holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve and delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddfbe9173c90deb428fdd494cb16125653172919'
  name: SowakaERC20V3
  code: verified
  code_url: https://etherscan.io/address/0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5#code
  proxy_of: '0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf3b475e9a48325227165b7a4a54a6898a9f60914'
value:
  usd: 3576
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell SWK holders whose accounts will take real code to call approve and delegate directly instead of signing.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0xddfbe9173c90deb428fdd494cb16125653172919'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000dd4d1e110980e3d63bfdf11f7d9b18553139c0e5'
  says: the SWK proxy runs SowakaERC20V3 0xdd4d1e11...c0e5 as its implementation
  for:
  - evidence-1
  - what
- id: proxy-name
  call: '0xddfbe9173c90deb428fdd494cb16125653172919'
  fn: name()(string)
  is: Sowaka
  says: the token is named Sowaka
  for:
  - what
- id: supply
  call: '0xddfbe9173c90deb428fdd494cb16125653172919'
  fn: totalSupply()(uint256)
  is: '704415981101512156952992130'
  says: about 704.4 million SWK are in supply
  for:
  - what
  - whose
- id: paused
  call: '0xddfbe9173c90deb428fdd494cb16125653172919'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - evidence-2
- id: pool
  call: '0xddfbe9173c90deb428fdd494cb16125653172919'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: '2235467017160196228564112'
  says: the Uniswap v4 PoolManager holds 2,235,467.02 SWK for its liquidity providers
  for:
  - whose
- id: holder
  call: '0xddfbe9173c90deb428fdd494cb16125653172919'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa0816781287e34e684d5c476d84c8641e256d5a7'
  is: '900272792104935154509'
  says: a plain holder (no code) holds 900.27 SWK
  for:
  - whose
- id: inherit
  source: '0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5'
  file: contracts/SowakaERC20.sol
  lines:
  - 43
  - 47
  has: ERC20VotesUpgradeable
  says: SowakaERC20 inherits signed vote delegation and, through it, permit
  for:
  - what
- id: votes-permit
  source: '0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 28
  has: abstract contract ERC20VotesUpgradeable is Initializable, ERC20PermitUpgradeable
  says: ERC20VotesUpgradeable brings ERC20PermitUpgradeable
  for:
  - what
- id: ecdsa
  source: '0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - justification
  - what
- id: ecrecover
  source: '0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSAUpgradeable.recover calls the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
- id: bysig
  source: '0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 182
  - 189
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of whoever signed, recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 166
  - 168
  has: _delegate(_msgSender(), delegatee);
  says: delegate lets a holder delegate its own votes by a direct call
  for:
  - action
  - justification
  - what
- id: approve
  source: '0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: approve-call
  call: '0xddfbe9173c90deb428fdd494cb16125653172919'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a plain address approves a spender on SWK by a direct call
  for:
  - action
  - evidence-2
  - what
- id: permit-revert
  call: '0xddfbe9173c90deb428fdd494cb16125653172919'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit whose signature recovers another address reverts
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: holder-eoa
  code: '0xa0816781287e34e684d5c476d84c8641e256d5a7'
  is: empty
  says: that holder is an account without code
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ddfbe917, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Sowaka SWK proxy of the removed SowakaERC20V3 implementation 0xdd4d...c0e5):
    permit and delegateBySig ECDSA only, no ERC-1271, beside approve and delegate; the staking proxy has a plain
    stake beside stakeWithPermit; ~704.4M SWK held by pools and holders (users). INFORMATIONAL PQ-19, liveness.
    Refuter agreed with no objection.'
related: []
---

## What happens

The Sowaka (SWK) token, about 704.4 million SWK in supply, accepts permit and delegateBySig only on the holder's ECDSA signature. A holder whose account takes real code loses both; approve and delegate stay open to it, and an EIP-7702 delegation keeps working.

## Evidence

- [SowakaERC20V3](https://etherscan.io/address/0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5#code), run by the proxy, recovers permit and delegateBySig signatures with ECDSA; no ERC-1271 branch.
- [The token](https://etherscan.io/address/0xddfbe9173c90deb428fdd494cb16125653172919#code) is not paused, takes approve with no signature and rejects a permit not signed by the owner.

## Reviewer notes

### Mechanism

The transparent proxy runs SowakaERC20V3 0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5 (implementation slot); its admin slot holds the ProxyAdmin 0xf3b475e9a48325227165b7a4a54a6898a9f60914. SowakaERC20 inherits OpenZeppelin 4 ERC20VotesUpgradeable, which brings ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable lines 56-75) recovers the EIP-712 digest with ECDSAUpgradeable.recover, which calls the precompile with no fixed gas amount, and requires the result to be the owner named in the call. delegateBySig (ERC20VotesUpgradeable lines 173-190) delegates the votes of whoever signed. approve (ERC20Upgradeable lines 141-145) and delegate (ERC20VotesUpgradeable lines 166-168) do the same acts for the caller with no signature; neither checks the pause or the locked-account role. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permits and signed delegations fail; it keeps approve and delegate, and an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit calls ECDSAUpgradeable.recover only.
- Ruled out: A stored-key or own-funds reading: the recovered address must be the owner named in the permit, or is the delegator itself, and that holder can approve or delegate directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets no fixed gas amount. The implementation's family replays (stakeWithPermit through the staking proxy 0x45f41bdd1fb7d613385c06a74999363f2940dc93: 0xca39adfcc5c94ce7e4ba453503fa752bd9290b284a23281d2f720b75824ab797 and 0xd1432bd13cb33a915c84725a5356799d056c72471b0f0d2a15bfdd3272c7a7f2) both succeed under EIP-8151, so there is no gas row. The staking contract, which calls this permit, is another address and not judged here.
- Ruled out: An unused address: about 704.4 million SWK are in supply, held among others by the Uniswap v4 PoolManager (2,235,467.02 SWK) and plain holders; the token is not paused.
- Ruled out: The implementation 0xdd4d1e110980e3d63bfdf11f7d9b18553139c0e5 is not used on its own (removed in this review); this proxy is the family's only address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.

---
id: openworktoken-765d7049-signed-shortcut-lost
format: 2
title: OWORK holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve and delegate
  stay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  name: OpenworkToken
  code: verified
  code_url: https://etherscan.io/address/0x765d70496ef775f6ba1cb7465c2e0b296eb50d87#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7a2b7feab9b0e30a5368d3cc4cb8279c9606384c'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell OWORK holders that permit and delegateBySig stop once their account takes real code; direct approve
  and delegate calls keep working.
evidence_level: source
checks:
- id: name
  call: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  fn: name()(string)
  is: OpenWorkToken
  says: the token's name is OpenWorkToken
  for:
  - what
- id: symbol
  call: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  fn: symbol()(string)
  is: OWORK
  says: the token's symbol is OWORK
  for:
  - what
- id: supply
  call: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 OWORK exist at the block
  for:
  - evidence-3
  - what
  - whose
- id: owner
  call: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  fn: owner()(address)
  is: '0x7a2B7feAB9b0e30A5368d3CC4CB8279c9606384C'
  says: the token's owner is 0x7a2b7fea
  for:
  - what
  - whose
- id: owner-eoa
  code: '0x7a2b7feab9b0e30a5368d3cc4cb8279c9606384c'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: maindao
  call: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  fn: mainDAO()(address)
  is: '0xE8f7963fF3cE9f7dB129e3f619abd71cBB5Bb294'
  says: the token's mainDAO is 0xe8f7963f
  for:
  - evidence-3
- id: mint-log
  logs: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 24290176
  to: 24290176
  count: 2
  has: 4756294be516f73e8d1984e7a94e4abaffa94c4d
  says: at deployment the token minted to the rewards contract 0x4756294b and to the DAO 0xe8f7963f
  for:
  - evidence-3
- id: ctor
  source: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  file: src/suites/mainnet-production/utilities/openwork-token.sol
  lines:
  - 51
  - 54
  has: _mint(daoAddress, 250_000_000 * 10**18);
  says: the constructor mints 750,000,000 OWORK to the main rewards contract and 250,000,000 to the DAO
  for:
  - evidence-3
- id: bal-rewards
  call: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4756294be516f73e8d1984e7a94e4abaffa94c4d'
  is: '748050000000000000000000000'
  says: the rewards contract 0x4756294b holds 748,050,000 OWORK
  for:
  - evidence-3
  - what
  - whose
- id: bal-dao
  call: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe8f7963ff3ce9f7db129e3f619abd71cbb5bb294'
  is: '250000000000000000000000000'
  says: the DAO 0xe8f7963f holds 250,000,000 OWORK
  for:
  - evidence-3
  - what
  - whose
- id: code-rewards
  code: '0x4756294be516f73e8d1984e7a94e4abaffa94c4d'
  is: contract
  says: the rewards contract's account has code
  for:
  - what
- id: code-dao
  code: '0xe8f7963ff3ce9f7db129e3f619abd71cbb5bb294'
  is: contract
  says: the DAO's account has code
  for:
  - what
- id: own-rewards
  call: '0x4756294be516f73e8d1984e7a94e4abaffa94c4d'
  fn: owner()(address)
  is: '0x7a2B7feAB9b0e30A5368d3CC4CB8279c9606384C'
  says: the rewards contract's owner is the token's owner 0x7a2b7fea
  for:
  - evidence-3
  - what
  - whose
- id: own-dao
  call: '0xe8f7963ff3ce9f7db129e3f619abd71cbb5bb294'
  fn: owner()(address)
  is: '0x7a2B7feAB9b0e30A5368d3CC4CB8279c9606384C'
  says: the DAO's owner is the token's owner 0x7a2b7fea
  for:
  - evidence-3
  - what
  - whose
- id: permit-recover
  source: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 66
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered signer is the named holder, then sets that holder's allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 126
  - 129
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  file: lib/openzeppelin-contracts/contracts/utils/Context.sol
  line: 18
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - evidence-2
  - justification
  - what
- id: bysig-recover
  source: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 154
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 161
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 135
  - 138
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero-recovery
  source: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero result from ecrecover is reported as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: zero-permit
  call: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  data: '0xd505accf000000000000000000000000f5a5e415061470a8b9137959180901aea72450a4000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  data: '0xd505accf000000000000000000000000f5a5e415061470a8b9137959180901aea72450a4000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b6ba5a8a0bd3d43424241bdd2ed844c4681c22d482f44af063d202fa541f63a2f628a6ed78ffd2db9f25616f382f2d971a49e214bf883df05a25276632f80c7a1'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - what
- id: bysig-ok
  call: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b0bcc0119fc8e22bcdad46a737b04cc1f0d68b7b3ed876016d4e486384f38b1d517e3569d03819584f927c4f075bd306fdfac7aa7fd1dc8e38adf4638c89401fc'
  is: 0x
  says: a delegateBySig a fresh key signed is accepted at the block
  for:
  - what
- id: no1271
  call: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b6ba5a8a0bd3d43424241bdd2ed844c4681c22d482f44af063d202fa541f63a2f628a6ed78ffd2db9f25616f382f2d971a49e214bf883df05a25276632f80c7a1'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - action
  - evidence-1
  - what
- id: no1271-sel
  bytecode: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x4756294be516f73e8d1984e7a94e4abaffa94c4d'
  is: true
  says: a holder approves a spender by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
- id: no-proxy
  storage: '0x765d70496ef775f6ba1cb7465c2e0b296eb50d87'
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
- who: r-765d7049, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpenworkToken (OWORK) 0x765d7049 is a standalone token with verified source (EIP-1967 slot empty,
    owner EOA 0x7a2b7fea). It uses OpenZeppelin 5 ERC20Permit and ERC20Votes: permit and delegateBySig recover the
    signer with ECDSA.recover, which reverts on a zero recovery. Neither ERC-1271 selector is in the code. At block
    26,438,999, eth_calls show permit and delegateBySig open for a freshly signed key, and a stub ERC-1271 holder
    is refused. Direct approve and delegate act for msg.sender with no signature. Supply is 1,000,000,000 OWORK.
    The rewards contract 0x4756294b holds 748,050,000 and the DAO/mainDAO 0xe8f7963f holds 250,000,000; the token''s
    owner owns both. Rated INFORMATIONAL as a migration notice, signed-shortcut-lost (PQ-19), whose = operator.
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks confirm live ECDSA-only permit and delegateBySig paths, surviving direct calls, and stated holdings; PQ-19 fits and no duplicate is filed."
  claims: "2da249b52dfcd243eeddb3e2b74aac0b3dd9bbcc69cf081984a79558ee3e8908"
related: []
---

## What happens

OpenWorkToken (OWORK) lets a holder approve a spender and delegate votes by ECDSA signature or by a direct call. A holder whose account takes real code loses both signed ways; an EIP-7702 delegation keeps working. Two contracts of the token's owner hold 998,050,000 of 1,000,000,000 OWORK.

## Evidence

- [permit](https://etherscan.io/address/0x765d70496ef775f6ba1cb7465c2e0b296eb50d87#code) approves only when ECDSA recovery returns the holder; a zero recovery reverts and the account is never asked.
- [delegateBySig](https://etherscan.io/address/0x765d70496ef775f6ba1cb7465c2e0b296eb50d87#code) delegates the recovered signer's votes; delegate and approve act for the caller with no signature.
- [The token](https://etherscan.io/address/0x765d70496ef775f6ba1cb7465c2e0b296eb50d87#readContract) has 1,000,000,000 OWORK; its rewards contract and DAO hold 998,050,000, both owned by 0x7a2b7fea.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 44-67) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 61) and requires it to equal the named owner (line 62) before _approve (line 66). delegateBySig (Votes, lines 143-162) recovers the signer of a Delegation digest the same way (line 154), uses its nonce and delegates that signer's votes (line 161). ECDSA.recover calls ecrecover with all remaining gas and reverts with ECDSAInvalidSignature() when it returns zero (ECDSA lines 148-150, 173). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so that holder's permits and signed delegations revert; an account with an EIP-7702 delegation still recovers. approve (ERC20, lines 126-129) and delegate (Votes, lines 135-138) act for msg.sender with no signature. OpenworkToken adds mint (mainDAO only), setMainDAO (owner only) and burn/burnFrom; none recovers a signature. At deployment (block 24,290,176) it minted 750,000,000 OWORK to the rewards contract 0x4756294b and 250,000,000 to the DAO 0xe8f7963f, which is also mainDAO.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the token's code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit at the block.
- Ruled out: a closed path: a permit and a delegateBySig signed by a fresh key succeed in eth_calls at the block; the token has no pause.
- Ruled out: an unused implementation: the EIP-1967 implementation slot is empty and the token has its own name, owner and supply; it is a standalone token.
- Ruled out: a rated issue: the recovery forwards all gas to the precompile, and no other party holds a signature this token checks later.
- Ruled out: the two large holders: both accounts have code, so neither recovers by ECDSA today; they approve and delegate by direct calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

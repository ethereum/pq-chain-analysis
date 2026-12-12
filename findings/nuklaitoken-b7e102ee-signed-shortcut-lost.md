---
id: nuklaitoken-b7e102ee-signed-shortcut-lost
format: 2
title: Nuklai Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7e102eeb93e19a5fe46cee1a31084c5177af6d1'
  name: NuklaiToken
  code: verified
  code_url: https://etherscan.io/address/0x27875488b3ba2dc54d8b2747a199e1773ceb826c#code
  proxy_of: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x97c8cc4d5be164aadaff1429e4f0e56defafb7cd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xb7e102eeb93e19a5fe46cee1a31084c5177af6d1'
  fn: name()(string)
  is: Nuklai Token
  says: the token at this address is named Nuklai Token
  for:
  - what
- id: symbol
  call: '0xb7e102eeb93e19a5fe46cee1a31084c5177af6d1'
  fn: symbol()(string)
  is: NAI
  says: the token's symbol is NAI
  for:
  - what
- id: decimals
  call: '0xb7e102eeb93e19a5fe46cee1a31084c5177af6d1'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - what
- id: supply
  call: '0xb7e102eeb93e19a5fe46cee1a31084c5177af6d1'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at this address at the block
  for:
  - what
- id: supply-20m
  call: '0xb7e102eeb93e19a5fe46cee1a31084c5177af6d1'
  fn: totalSupply()(uint256)
  is: 0
  at: 20000000
  says: no tokens existed at this address at block 20,000,000
  for:
  - what
- id: supply-26m
  call: '0xb7e102eeb93e19a5fe46cee1a31084c5177af6d1'
  fn: totalSupply()(uint256)
  is: 0
  at: 26000000
  says: no tokens existed at this address at block 26,000,000
  for:
  - what
- id: cap
  call: '0xb7e102eeb93e19a5fe46cee1a31084c5177af6d1'
  fn: cap()(uint256)
  is: 2000000000000000000000000000
  says: the supply cap is 2,000,000,000 tokens of 18 decimals
  for:
  - what
- id: minter
  call: '0xb7e102eeb93e19a5fe46cee1a31084c5177af6d1'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 1
  says: one address holds MINTER_ROLE at the block
  for:
  - what
- id: minter-who
  call: '0xb7e102eeb93e19a5fe46cee1a31084c5177af6d1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0x23209AC82CDd54994B5BF360a1839Fe1C094A88F'
  says: the MINTER_ROLE holder
  for:
  - what
- id: minter-live
  nonce: '0x23209ac82cdd54994b5bf360a1839fe1c094a88f'
  min: 1
  says: the MINTER_ROLE holder has sent transactions
  for:
  - what
- id: mint-body
  source: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/presets/ERC20PresetMinterPauserUpgradeable.sol'
  lines:
  - 64
  - 66
  has: require(hasRole(MINTER_ROLE, _msgSender())
  says: mint is open to MINTER_ROLE holders
  for:
  - what
- id: cap-check
  source: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  file: contracts/NuklaiToken.sol
  line: 124
  has: 'require(totalSupply() + amount <= _cap, "NAI: cap exceeded");'
  says: minting stops at the cap
  for:
  - what
- id: permit-fn
  selector: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: recover
  source: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the holder
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b7e102ee, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Nuklai Token proxy (NuklaiToken 0x27875488): permit accepts only an ECDSA signature from the holder,
    no ERC-1271; approve stays open. No NAI exists here, but the one minter (codeless, active) can mint up to the
    2 billion cap, so the token is dormant, not retired. INFORMATIONAL PQ-19. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (draft-ERC20PermitUpgradeable.sol:71-72), no 1271 selector; approve (ERC20Upgradeable.sol:141-145) remains"
  claims: "84830dba0e9c70eb533085d5c24d64df6ddf79de927b7b343d413ade390f8dbb"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: the same ECDSA-only permit beside a direct approve; supply is 0 here and at blocks 20,000,000 and 26,000,000, while the one minter can still mint"
  claims: "84830dba0e9c70eb533085d5c24d64df6ddf79de927b7b343d413ade390f8dbb"
related: []
---

## What happens

The NAI token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. No NAI exists at this address yet; its admin can mint up to 2 billion. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x27875488b3ba2dc54d8b2747a199e1773ceb826c#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x27875488b3ba2dc54d8b2747a199e1773ceb826c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running NuklaiToken (0x2787...826c). permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 71), which calls ecrecover, and requires it to equal the owner (line 72) before setting the allowance. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's own allowance; NuklaiToken does not override it. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. At the block totalSupply is 0 and no snapshot was ever taken; one address (an account without code) holds MINTER_ROLE and can mint up to the cap of 2,000,000,000 NAI (mint, preset lines 64-66; cap check, NuklaiToken.sol line 124).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: no function in the source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: an unused implementation: this address is an initialized proxy with its own state (name, cap and a MINTER_ROLE holder are set here). Its supply is 0 at the block, and was 0 at blocks 20,000,000 and 26,000,000; the card states the dormancy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

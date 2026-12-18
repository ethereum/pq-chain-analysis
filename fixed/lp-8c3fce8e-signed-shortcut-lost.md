---
id: lp-8c3fce8e-signed-shortcut-lost
format: 2
title: axALT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  name: LP
  code: verified
  code_url: https://etherscan.io/address/0x8c3fce8e9bb082efe5fb8922a45d0619cae02435#code
  copies: 42
  family: b040fed1e7dbf15f02925c7fe009c7b0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: inherits
  source: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  file: LP.sol
  line: 18
  has: contract LP is ReentrancyGuard, ERC20, ERC20Permit {
  says: this contract is an ERC-20 token with the ERC20Permit extension
  for:
  - what
- id: name
  call: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  fn: name()(string)
  is: axALT
  says: the token's name is axALT
  for:
  - what
- id: symbol
  call: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  fn: symbol()(string)
  is: axALT
  says: the token's symbol is axALT
  for:
  - what
- id: supply
  call: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  fn: totalSupply()(uint256)
  is: '9509674398990504795582019'
  says: 9,509,674.398990504795582019 axALT exist at the block
  for:
  - evidence-3
  - what
- id: permit-fn
  selector: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: permit-recover
  source: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  file: draft-ERC20Permit.sol
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  file: draft-ERC20Permit.sol
  lines:
  - 55
  - 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  file: ECDSA.sol
  line: 107
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: ecrecover-zero
  source: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  file: ECDSA.sol
  line: 108
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the library reverts when the precompile returns no address
  for:
  - action
  - justification
  - what
- id: approve-fn
  source: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  file: ERC20.sol
  line: 130
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: the token has a direct approve function
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  file: ERC20.sol
  line: 131
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-selector
  selector: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve function
  for:
  - what
- id: no-1271
  bytecode: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: permit-valid
  call: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 9999999999
  - 28
  - '0x149e6dc19dc74d5ccbfda3bc38ea8533fb385329e6b69a93963ca7f753278af0'
  - '0x3231a205197ca240ff664caa753cd0b3cc3ad7c04865ddedc62ffaad0df2fc94'
  is: 0x
  says: a valid permit from an account without code succeeds at the block
  for:
  - what
- id: permit-wrong
  call: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000bEEF'
  - 2
  - 9999999999
  - 28
  - '0x149e6dc19dc74d5ccbfda3bc38ea8533fb385329e6b69a93963ca7f753278af0'
  - '0x3231a205197ca240ff664caa753cd0b3cc3ad7c04865ddedc62ffaad0df2fc94'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit with a changed value reverts, so the signature is checked
  for:
  - notes
- id: approve-call
  call: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x6709567a2174aa11d7afcb8b8f6ed1233922cc14'
  is: true
  says: a direct approve call from an account without code succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dao-lp
  call: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  fn: lp()(address)
  is: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  says: the DAO's lp() returns this token's address
  for:
  - notes
- id: holder1
  call: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3f3f1b2987c9dd02402ee154221453482eadf3aa'
  is: '1045000263888955526'
  says: an account without code holds 1.045000263888955526 axALT at the block
  for:
  - evidence-3
  - what
- id: code-h1
  code: '0x3f3f1b2987c9dd02402ee154221453482eadf3aa'
  is: empty
  says: this holder's account has no code
  for:
  - evidence-3
  - what
- id: holder2
  call: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7564302205b73bdfe877295214836dd272c4a03d'
  is: '9500002398990504795'
  says: an account without code holds 9.500002398990504795 axALT at the block
  for:
  - evidence-3
  - what
- id: code-h2
  code: '0x7564302205b73bdfe877295214836dd272c4a03d'
  is: empty
  says: this holder's account has no code
  for:
  - evidence-3
  - what
- id: holder3
  call: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6709567a2174aa11d7afcb8b8f6ed1233922cc14'
  is: '12350003118687656234256'
  says: an account without code holds 12,350.003118687656234256 axALT at the block
  for:
  - evidence-3
  - what
- id: code-h3
  code: '0x6709567a2174aa11d7afcb8b8f6ed1233922cc14'
  is: empty
  says: this holder's account has no code
  for:
  - evidence-3
  - what
- id: holder4
  call: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  fn: balanceOf(address)(uint256)
  args:
  - '0x93324de8d935264d8ebe9c8ad28bd622283c6f17'
  is: '38665009763891354518018'
  says: an account without code holds 38,665.009763891354518018 axALT at the block
  for:
  - evidence-3
  - what
- id: code-h4
  code: '0x93324de8d935264d8ebe9c8ad28bd622283c6f17'
  is: empty
  says: this holder's account has no code
  for:
  - evidence-3
  - what
- id: holder-contract
  call: '0x8c3fce8e9bb082efe5fb8922a45d0619cae02435'
  fn: balanceOf(address)(uint256)
  args:
  - '0x711e14ebc41a8f1595433fa4409a50bc9838fc03'
  is: '9377726823112834119402559'
  says: a contract holds 9,377,726.823112834119402559 axALT at the block
  for:
  - evidence-3
  - what
- id: code-contract
  code: '0x711e14ebc41a8f1595433fa4409a50bc9838fc03'
  is: contract
  says: this holder is a contract at the block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8c3fce8e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: axALT (LP): permit recovers with ECDSA and requires the signer to equal the holder (draft-ERC20Permit
    55-58), while approve sets the caller''s allowance directly (ERC20 130-131). No ERC-1271 selector; supply is
    9,509,674 axALT, held by accounts and a contract, and the DAO''s lp() returns this address. Re-rated LOW to
    INFORMATIONAL (PQ-19): only permit stops when a holder''s account takes real code; direct approve remains. Refuter
    agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: axALT permit recovers with ECDSA and requires the signer to equal the holder; approve sets the caller's allowance directly; no ERC-1271 selector is present and the token has supply held by accounts and a contract."
  claims: "d26f2ae646a7517d4dbc846cab925a02e2f44b3fc1b51335ab84e3928d33b528"
related: []
---

## What happens

The axALT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. 9,509,674 axALT exist at the block, held by accounts without code and a contract.

## Evidence

- [permit](https://etherscan.io/address/0x8c3fce8e9bb082efe5fb8922a45d0619cae02435#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x8c3fce8e9bb082efe5fb8922a45d0619cae02435#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x8c3fce8e9bb082efe5fb8922a45d0619cae02435#readContract) has 9,509,674 axALT in supply at the block, held by accounts without code and a contract.

## Reviewer notes

### Mechanism

LP inherits OpenZeppelin ERC20 and ERC20Permit (LP.sol line 18) and overrides neither permit nor approve. permit (draft-ERC20Permit.sol lines 40-59) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover (line 55), requires the recovered address to equal the owner argument (line 56) and calls _approve(owner, spender, value) (line 58). ECDSA.recover calls the ecrecover precompile (ECDSA.sol line 107) and reverts when it returns no address (line 108). Under EIP-8151 ecrecover returns empty output for an account with real code while an EIP-7702 delegation still recovers, so permit reverts for such a holder. No branch calls the holder's account, and neither isValidSignature selector is in the runtime code. approve (ERC20.sol lines 130-133) calls _approve(_msgSender(), spender, amount), setting the caller's own allowance without a signature. At block 26,438,999 totalSupply is 9,509,674.398990504795582019 axALT; four accounts without code hold 1.045, 9.5, 12,350 and 38,665 axALT, and a contract holds 9,377,726.823. The constructor set immutable dao 0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782 (which returns this address as its lp()) and shop 0xca49ecf7e7bb9bbc9d1d295384663f6ba5c0e366. Permit has no pause or disable; the mintable and burnable flags concern mint and burn.

### Checks

- Header facts: this address alone, at block 26,438,999; 42 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none, and neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: another signed function left out: the only ecrecover call in the verified source is ECDSA.recover, reached only from permit; mint and the status setters are onlyShop or onlyDao.
- Ruled out: a fixed gas amount on the recovery (a rated issue beside this notice): the source calls the ecrecover builtin, which forwards all gas, and the dossier holds no replay of a transaction at this address.
- Ruled out: a signature another party holds and the contract checks later: permit is checked and used in the same call.
- Ruled out: a closed path: permit has no pause or disable, and the token has supply held by accounts at the block.
- Ruled out: an unused copy: the contract is not a proxy, its constructor set dao and shop, and the token has 9,509,674 axALT in supply held by five accounts at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

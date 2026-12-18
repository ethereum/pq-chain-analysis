---
id: token-8ebfe1e1-signed-shortcut-lost
format: 2
title: ROIDZ holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32#code
  copies: 2
  family: bc2dc0ddcb2012efbb1f54109840df2c
  upgradeable: 'no'
  admin: '0x1f2dd894d06f584f2aa4590f2434b7748153e36d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell ROIDZ holders that permit and delegateBySig stop once their account takes real code; call approve or
  delegate directly.
evidence_level: source
checks:
- id: code
  code: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  is: contract
  bytes: 8090
  says: the address holds 8,090 bytes of contract code at the block
  for:
  - notes
- id: symbol
  call: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  fn: symbol()(string)
  is: ROIDZ
  says: the token symbol at this address is ROIDZ
  for:
  - what
- id: supply
  call: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: totalSupply is nonzero at the block, so the token is in use
  for:
  - what
- id: permit-fn
  selector: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has permit
  for:
  - action
  - what
- id: permit
  source: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 41
  has: function permit(
  says: permit is defined in the verified source
  for:
  - evidence-1
  - what
- id: recover
  source: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 56
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 57
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal the holder
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - what
- id: zero
  source: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: if (signer == address(0))
  says: ECDSA treats a zero recovered address as an invalid signature
  for:
  - what
- id: permit-reverts
  call: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '9999999999'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: permit is reachable and rejects a zero signature
  for:
  - notes
- id: bysig-fn
  selector: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has delegateBySig
  for:
  - action
  - evidence-2
  - what
- id: bysig-recover
  source: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 153
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 160
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
  - what
- id: bysig-reverts
  call: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0'
  - '9999999999'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: delegateBySig is reachable and rejects a zero signature
  for:
  - notes
- id: approve-fn
  selector: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  fn: approve(address,uint256)
  says: the running code has approve
  for:
  - what
- id: approve-body
  source: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 133
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-call
  call: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: approve returns true for a direct call from a holder
  for:
  - action
  - evidence-3
  - what
- id: delegate-fn
  selector: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  fn: delegate(address)
  says: the running code has delegate
  for:
  - what
- id: delegate-body
  source: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 137
  - 138
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-call
  call: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: delegate succeeds for a direct call from a holder
  for:
  - action
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 at the pinned commit returns nothing from ecrecover for an account with real code
  for:
  - justification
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
- who: r-8ebfe1e1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ROIDZ token: permit recovers with ECDSA and requires the signer to equal the holder (draft-ERC20Permit
    56-57), and delegateBySig recovers with ECDSA and delegates the signer''s votes (ERC20Votes 153, 160), while
    approve and delegate act for the caller (ERC20 132-133; ERC20Votes 137-138). No ERC-1271 selector; supply is
    1e27 and the token is in use. Re-rated LOW to INFORMATIONAL (PQ-19): only signed paths stop when a holder''s
    account takes real code; direct calls remain. Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: ROIDZ permit and delegateBySig recover with ECDSA and compare to the holder; direct approve and delegate act for the caller; no ERC-1271 selector is present and the token has supply."
  claims: "3579c8799b05d5e9723684da7d5b8c3aaa57f859a7fc0797d60bd85f865e20e2"
related: []
---

## What happens

The ROIDZ token lets a holder approve a spender with an ECDSA-signed permit or delegate votes with delegateBySig. A holder whose account takes real code loses both signed paths; an EIP-7702 delegation keeps working. Calling approve or delegate directly still does the same.

## Evidence

- The [verified source](https://etherscan.io/address/0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32#code) shows permit recovering the signer with ECDSA and requiring it to equal the holder.
- The [verified source](https://etherscan.io/address/0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32#code) shows delegateBySig recovering the signer with ECDSA and delegating that signer's votes.
- The [verified source](https://etherscan.io/address/0x8ebfe1e17ea41f8b737e4f7670885b2278b1cc32#code) shows approve and delegate acting for the caller with no signature.

## Reviewer notes

### Mechanism

Token.sol (line 8) is Ownable and ERC20VotesComp, which inherits ERC20Votes, ERC20Permit, EIP712 and ECDSA. permit (@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol, lines 41-60) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 56), requires the recovered address to equal the holder argument (line 57) and sets that holder's allowance (line 59). delegateBySig (@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol, lines 144-161) recovers the signer (line 153), checks its nonce (line 159) and delegates that signer's votes (line 160). ECDSA.tryRecover (@openzeppelin/contracts/utils/cryptography/ECDSA.sol, line 173) calls ecrecover and treats a zero address as InvalidSignature (lines 174-175). Under EIP-8151 ecrecover returns nothing for an account with real code, so both signed functions revert for such a holder; an EIP-7702 delegation still recovers. approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, lines 132-135) sets the caller's own allowance and delegate (ERC20Votes.sol, lines 137-139) delegates the caller's own votes, both without a signature. Token.sol adds only distribute (lines 21-28), an onlyOwner one-time mint while totalSupply is zero, which recovers no signature; The token is in use: totalSupply at the block is 1e27 base units.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and permit and delegateBySig compare the ecrecover result with the holder or use it as the signer; they never call the holder's account.
- Ruled out: direct path: approve (ERC20.sol lines 132-135) sets the caller's allowance and delegate (ERC20Votes.sol lines 137-139) sets the caller's delegate without a signature; direct calls on this address return true and succeed.
- Ruled out: signed path live: permit and delegateBySig are in the running code and revert 'ECDSA: invalid signature' on a zero signature.
- Ruled out: other signed functions: Token.sol adds only distribute (lines 21-28), an onlyOwner mint while totalSupply is zero; the only recovery sites are permit and delegateBySig.
- Ruled out: unused address: totalSupply() at this address is 1e27 base units at the block, so the token is in use; the owner holds 1.0242e26.
- Ruled out: proxy or upgrade: the address is not a proxy (8,090 bytes, no EIP-1967 slot) and the source has no upgrade function, so the code is fixed.
- Ruled out: EIP-8151 still recovers an EIP-7702 delegation; only accounts that take real code lose the signed paths.
- Ruled out: gas: the source names no fixed gas amount for the recovery and the dossier has no replay.
- Ruled out: copies: the row says one other address runs this code; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

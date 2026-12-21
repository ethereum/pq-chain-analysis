---
id: uni-1f9840a8-signed-shortcut-lost
format: 2
title: UNI holders whose accounts take real code lose permit and signed delegation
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
  address: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  name: Uni
  project: uniswap
  code: verified
  code_url: https://etherscan.io/address/0x1f9840a85d5af5bf1d1762f925bdaddc4201f984#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 448859
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: source
checks:
- id: symbol
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: symbol()(string)
  is: UNI
  says: the token's symbol is UNI
  for:
  - what
- id: name
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: name()(string)
  is: Uniswap
  says: the token's name on chain is Uniswap
  for:
  - notes
- id: supply
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: '1,000,000,000 UNI are outstanding at the block: the token is in use here'
  for:
  - what
  - whose
- id: own-balance
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  is: '83931501221558787618751'
  says: the token address itself holds 83,931 UNI
  for:
  - notes
- id: permit-sel
  selector: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: bysig-sel
  selector: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: permit-recover
  source: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  file: Uni.sol
  line: 371
  has: address signatory = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  file: Uni.sol
  line: 373
  has: 'require(signatory == owner, "Uni::permit: unauthorized");'
  says: the recovered address must be the owner named in the call
  for:
  - evidence-1
  - what
- id: permit-set
  source: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  file: Uni.sol
  line: 376
  has: allowances[owner][spender] = amount;
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
  - whose
- id: approve-direct
  source: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  file: Uni.sol
  line: 344
  has: allowances[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-recover
  source: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  file: Uni.sol
  line: 446
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: bysig-zero
  source: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  file: Uni.sol
  line: 447
  has: 'require(signatory != address(0), "Uni::delegateBySig: invalid signature");'
  says: a zero recovery reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  file: Uni.sol
  line: 450
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - whose
- id: delegate-direct
  source: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  file: Uni.sol
  line: 430
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: r-8151
  replay: '0x04d967fb5be8449f715f75e2ca71f0b154a4f855ce746c4f8862975d5e3a2526'
  run: eip8151
  ok: false
  says: a real delegateBySig sent to this address runs out of gas under EIP-8151 alone (the separate gas row)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f9840a8-ssl, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: the UNI token (Uni.sol 0.5.16; no admin, pause or upgrade; only a minter
    role). permit and delegateBySig accept only a non-zero ECDSA recovery equal to the holder, no ERC-1271; approve
    and delegate do the same acts directly. INFORMATIONAL PQ-19 notice, impact liveness, whose users; the tool''s
    $449k is UNI held at the token address itself (users'' tokens sent there by mistake), not presented as exposure;
    the 1B supply is held by holders. Consistent with the filed COMP and ENS cards. Refuter agreed with no objection.'
related: []
---

## What happens

The UNI token lets holders of its 1,000,000,000 UNI approve a spender and delegate votes by ECDSA signature (permit, delegateBySig) or by direct approve and delegate calls. A holder whose account takes real code can no longer use the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1f9840a85d5af5bf1d1762f925bdaddc4201f984#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x1f9840a85d5af5bf1d1762f925bdaddc4201f984#code) recovers the signer with ECDSA, reverts on a zero result and delegates that signer's votes.
- [approve and delegate](https://etherscan.io/address/0x1f9840a85d5af5bf1d1762f925bdaddc4201f984#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (Uni.sol 360-379) builds the EIP-712 digest with the owner's nonce, recovers the signer with ecrecover (line 371), requires a non-zero result equal to the owner named in the call (372-373) and sets that owner's allowance (376). approve (336-348) sets the caller's own allowance with no signature. delegateBySig (442-451) recovers the signer (446), requires a non-zero result (447) and the signer's nonce, and delegates the signer's votes (450). delegate (429-431) delegates the caller's own votes. Under EIP-8151 the recovery returns nothing for an account with real code, so both signed functions revert for it; an EIP-7702 delegation still recovers. Nothing in the code calls the holder's account: neither isValidSignature selector is in the runtime code. The token is not a proxy and has no admin; the minter (setMinter 286-290, mint 297) controls only minting. The supply at the block is 1,000,000,000 UNI, held by the holders; the money figure the tool reads is this address's own holdings, among them 83,931 UNI sent to the token address itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit and delegateBySig have no such branch.
- Ruled out: another signed function left out: the source calls ecrecover only in permit (line 371) and delegateBySig (line 446).
- Ruled out: a fixed gas amount on the recovery: both are Solidity's plain ecrecover, which forwards all gas.
- Ruled out: something that breaks with nobody migrating: the real delegateBySig 0x04d967fb5be8449f715f75e2ca71f0b154a4f855ce746c4f8862975d5e3a2526 runs out of gas at its sender's limit under EIP-8151 alone; that is this address's separate sender-gas-limits row, not folded here.
- Ruled out: the held value as the exposure: the tool's figure is what the token address itself holds (83,931 UNI among it); the holders' own balances make up the 1,000,000,000 UNI supply, and nothing of theirs is locked since approve and delegate stay open.
- Ruled out: the old filing: the study filed this token's permit and delegateBySig against 0x448a9c8a25dc1ec8af43c351bdd0919acbc5be7e, whose code does not run them; that row was removed and this address had no row before.
- Ruled out: consistency: the filed COMP (comp-c00e94cb) and ENS (enstoken-c1836021) cards treat delegateBySig and permit beside direct delegate and approve the same way.
- Ruled out: the study's signer replay 0xca6bb5cb7acacc8e4c3ae57f73ae3b6dbd7bc77771881e9924c857c35d3987a5 is a transaction to 0xa8c1c98aaf99a5dfc907d61b892b2ad624901185, not to this address; it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

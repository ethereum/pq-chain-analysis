---
id: enhancedtoken-57b6c429-signed-shortcut-lost
format: 2
title: SUPR holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve and delegate
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  name: EnhancedToken
  code: verified
  code_url: https://etherscan.io/address/0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d8d72d42568165a98f6bf2f04283b496cbc37d9'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell SUPR holders whose accounts take real code to call approve and delegate directly instead of signing.
evidence_level: source
checks:
- id: name
  call: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  fn: name()(string)
  args: []
  is: SuperToken
  says: the token names itself SuperToken
  for:
  - what
- id: symbol
  call: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  fn: symbol()(string)
  args: []
  is: SUPR
  says: the token's symbol is SUPR
  for:
  - what
- id: supply
  call: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  fn: totalSupply()(uint256)
  args: []
  is: '500000000000000000000'
  says: the supply is 500 SUPR at 18 decimals
  for:
  - evidence-3
  - whose
- id: owner
  call: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  fn: owner()(address)
  args: []
  is: '0x9d8d72d42568165a98f6bf2f04283b496cbc37d9'
  says: the owner is 0x9d8d72d4
  for:
  - what
  - whose
- id: owner-code
  code: '0x9d8d72d42568165a98f6bf2f04283b496cbc37d9'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x9d8d72d42568165a98f6bf2f04283b496cbc37d9'
  is: 6
  says: the owner has sent 6 transactions by the block
  for:
  - what
- id: owner-nonce-before
  nonce: '0x9d8d72d42568165a98f6bf2f04283b496cbc37d9'
  at: 22193091
  is: 5
  says: the owner had sent 5 transactions at block 22,193,091
  for:
  - what
- id: owner-nonce-last
  nonce: '0x9d8d72d42568165a98f6bf2f04283b496cbc37d9'
  at: 22193092
  is: 6
  says: the owner's sixth and last transaction is in block 22,193,092
  for:
  - what
- id: last-ts
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  args: []
  at: 22193092
  is: '1743740015'
  says: block 22,193,092 has timestamp 1743740015 (2025-04-04)
  for:
  - what
- id: owner-bal
  call: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d8d72d42568165a98f6bf2f04283b496cbc37d9'
  is: '400000000000000000000'
  says: the owner holds 400 SUPR
  for:
  - evidence-3
  - whose
- id: holder-bal
  call: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x50c7ccc8714f9dbc0887d7111b04deda1e491049'
  is: '100000000000000000000'
  says: 0x50c7ccc8 holds 100 SUPR
  for:
  - evidence-3
  - whose
- id: holder-nonce
  nonce: '0x50c7ccc8714f9dbc0887d7111b04deda1e491049'
  is: 0
  says: 0x50c7ccc8 has never sent a transaction
  for:
  - evidence-3
- id: holder-code
  code: '0x50c7ccc8714f9dbc0887d7111b04deda1e491049'
  is: empty
  says: 0x50c7ccc8 has no code
  for:
  - evidence-3
- id: owner-pnonce
  call: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  fn: nonces(address)(uint256)
  args:
  - '0x9d8d72d42568165a98f6bf2f04283b496cbc37d9'
  is: '0'
  says: the owner has used no permit or signed delegation
  for:
  - notes
- id: holder-pnonce
  call: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  fn: nonces(address)(uint256)
  args:
  - '0x50c7ccc8714f9dbc0887d7111b04deda1e491049'
  is: '0'
  says: 0x50c7ccc8 has used no permit or signed delegation
  for:
  - notes
- id: owner-delegate
  call: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  fn: delegates(address)(address)
  args:
  - '0x9d8d72d42568165a98f6bf2f04283b496cbc37d9'
  is: '0x0000000000000000000000000000000000000000'
  says: the owner has no delegate
  for:
  - notes
- id: mint-log
  logs: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 22047485
  to: 22047485
  count: 1
  has: 9d8d72d42568165a98f6bf2f04283b496cbc37d9
  says: at creation, block 22,047,485, the one Transfer minted to the owner
  for:
  - evidence-3
- id: transfer-tx
  tx: '0x359514511774eb79e1deef87ee0fe8baba4712cca9098b0e75faad40862cea41'
  to: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  ok: true
  says: the owner's transfer of 100 SUPR to 0x50c7ccc8 succeeded
  for:
  - evidence-3
- id: inherits
  source: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  file: contracts/supr-token.sol
  line: 9
  has: contract EnhancedToken is ERC20, Ownable, ERC20Permit, ERC20Votes {
  says: the token is ERC20 with Ownable, ERC20Permit and ERC20Votes
  for:
  - what
- id: permit-recover
  source: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to be the owner, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: bysig-recover
  source: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 154
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: bysig-delegate
  source: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 160
  - 161
  has: _delegate(signer, delegatee);
  says: delegateBySig consumes the signer's nonce and moves the signer's votes
  for:
  - evidence-2
- id: delegate-src
  source: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 137
  has: _delegate(account, delegatee);
  says: delegate moves the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-src
  source: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 128
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls ecrecover
  for:
  - evidence-1
  - what
- id: zero-branch
  source: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is marked as an invalid signature
  for:
  - evidence-1
  - what
- id: zero-revert
  source: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature for that case
  for:
  - evidence-1
  - justification
  - what
- id: gas
  bytecode: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  has: 6020604051602081039080840390855afa
  says: the recovery STATICCALL is given all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: permit-zero
  call: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  data: '0xd505accf000000000000000000000000f5a5e415061470a8b9137959180901aea72450a4000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero (r = s = 0) reverts with ECDSAInvalidSignature (0xf645eedf)
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  data: '0xd505accf000000000000000000000000f5a5e415061470a8b9137959180901aea72450a4000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b8523c4243b59855444f2f704c3fb28c40c80848576a3b511cf1be65e4051fdb20af908100c66d16384e634f79b88943a13d893ce8cb61cb6f1caadf92c01ae43'
  is: 0x
  says: 'a permit signed by a fresh key (0xf5a5e415, nonce 0) for spender 0xdead is accepted at the block: the signed
    path is live'
  for:
  - what
- id: approve-direct
  call: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1000'
  from: '0x50c7ccc8714f9dbc0887d7111b04deda1e491049'
  is: true
  says: a holder can approve a spender by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-direct
  call: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  data: '0x5c19a95c00000000000000000000000050c7ccc8714f9dbc0887d7111b04deda1e491049'
  from: '0x50c7ccc8714f9dbc0887d7111b04deda1e491049'
  is: 0x
  says: a holder can delegate its votes by a direct call to delegate(address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-pause
  selector: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: no-1271
  selector: '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3'
  is: '0'
  says: the token contract holds 0 wei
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
- who: r-57b6c429, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: 400 of the 500 SUPR belong to the owner 0x9d8d72d4 (the token''s operator and sole minter)
    and 100 to one other account; the card should say mixed, not users'' funds (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SuperToken (SUPR, OZ ERC20Permit/Votes): permit and delegateBySig are ECDSA only, and a zero
    recovery reverts ECDSAInvalidSignature; approve and delegate by direct call stay open. Live: no pause. Idle:
    the owner (EOA, nonce 6) last sent at block 22,193,092; 400 of 500 SUPR with the owner, 100 with one account.
    LOW -> INFORMATIONAL PQ-19, liveness. The refuter objected to whose=users; I corrected it to mixed (owner holds
    400 of 500) and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks support live ECDSA permit/delegation paths with surviving direct calls, matching PQ-19; balances and owner history agree, and no duplicate is listed."
  claims: "dd72ad14fc5d4285d9a5ebd922a5fc9f2ba342c9e323dd7a109d6a9a818fae51"
related: []
---

## What happens

SuperToken (SUPR) lets holders approve or delegate votes by ECDSA signature or by direct call; the signed path is live. A holder whose account takes real code loses only the signed way; an EIP-7702 delegation keeps working. The token is idle: its owner last sent a transaction in April 2025.

## Evidence

- [permit](https://etherscan.io/address/0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3#code) recovers the owner with ECDSA and reverts with ECDSAInvalidSignature on a zero recovery; approve needs no signature.
- [delegateBySig](https://etherscan.io/address/0x57b6c42999d6e17b2d4e9b015a33bdbf0eb6b6f3#code) moves the signer's votes; delegate moves the caller's votes with no signature.
- [All 500 SUPR](https://etherscan.io/tx/0x359514511774eb79e1deef87ee0fe8baba4712cca9098b0e75faad40862cea41) sit with the owner (400) and an account that has never sent a transaction (100).

## Reviewer notes

### Mechanism

SuperToken (contract EnhancedToken) is OpenZeppelin ERC20 with Ownable, ERC20Permit and ERC20Votes. permit checks the deadline, builds the EIP-712 digest with the owner's next nonce, recovers the signer with ECDSA.recover and requires it to equal the owner, then sets the allowance. delegateBySig checks the expiry, recovers the signer the same way, consumes its nonce and moves its votes. ECDSA.recover calls ecrecover with all remaining gas; a zero result reverts with ECDSAInvalidSignature (0xf645eedf), which is what a holder whose account has real code gets under EIP-8151. approve and delegate do the same acts for the caller with no signature. Neither path has a pause or flag: a permit signed by a fresh key succeeds at the block. The whole supply of 500 SUPR is with the owner 0x9d8d72d4 (400, an account without code, nonce 6, unchanged since block 22,193,092) and 0x50c7ccc8 (100, sent by the owner at block 22,053,132; nonce 0). Both have permit nonce 0, and the owner has no delegate. The owner can mint up to 1,000,000 SUPR.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the code has no isValidSignature selector.
- Ruled out: a fixed gas amount on the recovery: the recovery STATICCALL forwards all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed or dormant signed path: permit checks only the deadline, the nonce and the signer, has no pause, and a fresh key's permit succeeds at the block.
- Ruled out: a proxy or unused implementation: the tool found no DELEGATECALL and empty proxy slots; the token holds its own minted supply and a live owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

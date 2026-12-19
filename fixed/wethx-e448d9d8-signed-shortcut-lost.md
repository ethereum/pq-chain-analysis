---
id: wethx-e448d9d8-signed-shortcut-lost
format: 2
title: WETH.X holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  name: WETHX
  code: verified
  code_url: https://etherscan.io/address/0xe448d9d80f84510cc0027c4e3315df1428c10349#code
  copies: 2
  family: 52b9e01341b6c2ec5cc0474de3aae912
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  fn: symbol()(string)
  is: WETH.X
  says: the token's symbol is WETH.X
  for:
  - what
- id: permit-fn
  selector: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: approve-fn
  selector: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  file: WETHX.sol
  line: 598
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  file: WETHX.sol
  line: 599
  has: 'require(signer != address(0) && signer == owner, "WETH: invalid permit");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  file: WETHX.sol
  line: 602
  has: allowance[owner][spender] = value;
  says: permit sets the holder's allowance for the spender
  for:
  - what
- id: approve-body
  source: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  file: WETHX.sol
  lines:
  - 547
  - 549
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance, the same slot, with no signature or guard
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: mint-own
  source: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  file: WETHX.sol
  line: 354
  has: balanceOf[msg.sender] += msg.value;
  says: 'a deposit credits the depositor''s own balance: wrapped ETH belongs to the holders'
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token reports a supply of zero at the block
  for:
  - evidence-3
  - what
- id: native
  call: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  fn: isNativeTokenEther()(bool)
  is: 'true'
  says: the native-token flag that deposit requires is on
  for:
  - evidence-3
- id: mnp
  call: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  fn: MNPAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no pool is set, so deposits are held by this contract
  for:
  - evidence-3
- id: dao
  call: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  fn: DAO()(address)
  is: '0x63eb8f2574903b7a7d9593b428cfa660ecef8544'
  says: the DAO that holds the onlyDAO setters
  for:
  - notes
- id: dao-code
  code: '0x63eb8f2574903b7a7d9593b428cfa660ecef8544'
  is: empty
  says: the DAO is an account with no code
  for:
  - notes
- id: dao-nonce
  nonce: '0x63eb8f2574903b7a7d9593b428cfa660ecef8544'
  min: 7
  says: the DAO account has sent transactions
  for:
  - notes
- id: setters
  source: '0xe448d9d80f84510cc0027c4e3315df1428c10349'
  file: WETHX.sol
  lines:
  - 707
  - 730
  has: function setNativeToken(bool _isNativeTokenEther) external onlyDAO
  says: the DAO's setters change the DAO, the native-token flag, the ticket and the supply adjustments, none read
    by permit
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
- who: r-e448d9d8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WETH.X (verified): permit (lines 598-599, the only ecrecover) accepts only the named owner''s ECDSA
    signature, no ERC-1271; approve sets the same allowance with no guard. Open (deposits open), though it holds
    0 ETH and totalSupply is 0. PQ-19, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WETH.X (verified): permit (lines 598-599, the only ecrecover) accepts only the named owner's ECDSA signature, no ERC-1271; approve sets the same allowance with no guard. Open (deposits open), thoug..."
  claims: "eed7b4526a62864a6e87a44ca30b57e506e6a348fc7ed764fa19ad4e365933dd"
related: []
---

## What happens

WETH.X wraps ETH. A holder sets a spender's allowance either by an ECDSA permit or by calling approve itself. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. At this block it holds no ETH and reports a supply of zero.

## Evidence

- [permit](https://etherscan.io/address/0xe448d9d80f84510cc0027c4e3315df1428c10349#code) recovers the signer with ecrecover and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe448d9d80f84510cc0027c4e3315df1428c10349#code) sets the caller's own allowance with no signature, pause or other guard.
- [The contract](https://etherscan.io/address/0xe448d9d80f84510cc0027c4e3315df1428c10349) holds 0 ETH and totalSupply returns 0 at this block; deposits stay open.

## Reviewer notes

### Mechanism

permit (WETHX.sol, lines 577-604) checks only the deadline (line 578), builds the EIP-712 digest with the holder's nonce, recovers the signer with ecrecover (line 598), requires it to be non-zero and equal to owner (line 599), and sets allowance[owner][spender] (line 602). approve (lines 547-553) sets allowance[msg.sender][spender] for the caller with no guard: the same act by a direct call. These are the only definitions of permit and approve; the contract inherits only interfaces. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so its permits are refused; a delegated account still recovers. State at block 26,438,999: 0 ETH, totalSupply 0, flashMinted 0, isNativeTokenEther true and MNPAddress unset, so deposit is open. The DAO (an account with no code, nonce 7) holds the onlyDAO setters (lines 707-761); none touches permit or approve, so no setter can close or reopen the signed path: it is open, and dormant only in that nothing is wrapped at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code.
- Ruled out: a guard on the signed path (pause, flag, window, cap): permit checks only the deadline and the nonce (lines 577-604); the onlyDAO setters (lines 707-761) change DAO, the native-token flag, the ticket, the supply adjustments and domain records, none of which permit or approve reads.
- Ruled out: a direct path that does not do the same act: approve (line 549) writes the same allowance slot that permit writes (line 602), for the caller.
- Ruled out: a project name: the only names in the source are Dapphub (the WETH10 original) and 'Ethereum Community'; neither names this deployment's team, so project is left empty.
- Ruled out: copies: the dossier lists no other address running this code; the earlier row's count of 2 could not be checked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

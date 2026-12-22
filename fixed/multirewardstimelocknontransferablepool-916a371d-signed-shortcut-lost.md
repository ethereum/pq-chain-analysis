---
id: multirewardstimelocknontransferablepool-916a371d-signed-shortcut-lost
format: 2
title: SZEUM LP holders whose accounts take real code lose permit and signed delegation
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
  address: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  name: MultiRewardsTimeLockNonTransferablePool
  code: verified
  code_url: https://etherscan.io/address/0x916a371daab48bbf537ee76d418a3d4b2aa9fb22#code
  copies: 3
  family: 2ed4881ff5324e2cb3548bbae02ffbf2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  calls keep working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  has: 1626ba7e
  absent: true
  says: the contract holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  has: 20c13b0b
  absent: true
  says: the contract holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has the permit function
  for:
  - action
  - what
- id: approve-fn
  selector: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  fn: approve(address,uint256)
  says: the contract has a direct approve
  for:
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 40
  - 59
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 58
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: ecrecover
  source: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: approve-body
  source: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 131
  - 134
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-fn
  selector: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has the delegateBySig function
  for:
  - what
- id: bysig-body
  source: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 143
  - 160
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 152
  - 157
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 159
  has: return _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - action
  - evidence-2
  - what
- id: delegate-fn
  selector: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  fn: delegate(address)
  says: the contract has a direct delegate
  for:
  - evidence-3
  - justification
  - what
- id: delegate-body
  source: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 136
  - 138
  has: _delegate(_msgSender(), delegatee);
  says: delegate sets the caller's own delegate without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nontransferable
  source: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  file: contracts/MultiRewardsTimeLockNonTransferablePool.sol
  lines:
  - 22
  - 24
  has: revert("NON_TRANSFERABLE");
  says: transfers revert, so the pool shares are non-transferable
  for:
  - what
- id: symbol
  call: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  fn: symbol()(string)
  is: SZEUM LP
  says: the pool token's symbol is SZEUM LP
  for:
  - what
- id: supply
  call: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  fn: totalSupply()(uint256)
  is: 90747544073562071
  says: the pool has shares outstanding at the block
  for:
  - what
- id: zero-balance
  call: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: no pool shares sit at the zero address
  for:
  - notes
- id: deposit-token
  call: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  fn: depositToken()(address)
  is: '0x0dfe1eb120ce8c43671bf9f4c51c27583ca72cd2'
  says: the pool's deposit token address
  for:
  - what
- id: deposit-symbol
  call: '0x0dfe1eb120ce8c43671bf9f4c51c27583ca72cd2'
  fn: symbol()(string)
  is: UNI-V2
  says: the deposit token's symbol is UNI-V2
  for:
  - what
- id: deposit-balance
  call: '0x0dfe1eb120ce8c43671bf9f4c51c27583ca72cd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  is: 45961042936199774
  says: the pool holds UNI-V2 LP tokens at the block
  for:
  - what
- id: reward-token-0
  call: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  fn: rewardTokens(uint256)(address)
  args:
  - 0
  is: '0x436da116249044e8b4464f0cf21dd93311d88190'
  says: the pool's first reward token address
  for:
  - what
- id: zeum-symbol
  call: '0x436da116249044e8b4464f0cf21dd93311d88190'
  fn: symbol()(string)
  is: ZEUM
  says: the reward token's symbol is ZEUM
  for:
  - what
- id: zeum-balance
  call: '0x436da116249044e8b4464f0cf21dd93311d88190'
  fn: balanceOf(address)(uint256)
  args:
  - '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  is: 1106591197809673216871927
  says: the pool holds ZEUM tokens at the block
  for:
  - what
- id: deposit-fn
  source: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  file: contracts/MultiRewardsTimeLockPool.sol
  lines:
  - 45
  - 65
  has: depositToken.safeTransferFrom(_msgSender(), address(this), _amount);
  says: deposit pulls the deposit token from the caller and mints shares
  for:
  - notes
- id: withdraw-fn
  source: '0x916a371daab48bbf537ee76d418a3d4b2aa9fb22'
  file: contracts/MultiRewardsTimeLockPool.sol
  lines:
  - 67
  - 86
  has: depositToken.safeTransfer(_receiver, userDeposit.amount);
  says: withdraw burns the caller's shares and returns the deposit token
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
- who: r-916a371d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This pool is in use at the block (totalSupply 90,747,544,073,562,071 shares, and it holds UNI-V2
    LP and ZEUM tokens). A holder acts by ECDSA permit or delegateBySig, both of which recover with ECDSA and require
    the holder named in the call, with no ERC-1271 path; a holder whose account takes real code loses those signed
    paths, while direct approve and delegate act for msg.sender. Migration notice, PQ-19, INFORMATIONAL (the study''s
    LOW is replaced). The fix is a notice: use the direct approve or delegate call once the account takes real code.
    Corrections to the author''s draft: none; the refuter agreed without objection. Ruled out: not a proxy, clone
    or 7702 account and not an implementation (the two other copies are separate direct deployments), no fixed gas,
    no signature checked later.'
- who: "reader-121"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA and require the named holder (draft-ERC20Permit.sol 55-56), no ERC-1271 selector is in the code, approve and delegate act for msg.sender, and the pool holds LP and ZEUM at the block."
  claims: "222431ce602520aef568d390d42b0b11ce0d8cfaafca9586116a0cb00b83bdd3"
related: []
---

## What happens

The non-transferable SZEUM LP pool holds 0.04596 UNI-V2 LP and 1,106,591 ZEUM. A holder can approve a spender and delegate votes by ECDSA signature or by direct approve and delegate calls. A holder whose account takes real code loses permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x916a371daab48bbf537ee76d418a3d4b2aa9fb22#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x916a371daab48bbf537ee76d418a3d4b2aa9fb22#code) recovers the signer with ECDSA and delegates that signer's votes; it never asks the signer's account.
- [approve](https://etherscan.io/address/0x916a371daab48bbf537ee76d418a3d4b2aa9fb22#code) sets the caller's own allowance and delegate sets the caller's own delegate, with no signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin draft-ERC20Permit.sol, lines 40-59) checks the deadline, builds the EIP-712 digest with the holder's nonce (line 51), recovers the signer with ECDSA.recover (line 55; ECDSA.tryRecover calls the ecrecover builtin at ECDSA.sol line 170, which forwards all gas), requires signer == owner (line 56), then sets the allowance (line 58). delegateBySig (ERC20Votes.sol, lines 143-160) checks expiry (line 151), recovers the signer with ECDSA.recover (lines 152-157), checks the nonce (line 158) and calls _delegate(signer, delegatee) (line 159). Direct approve (ERC20.sol lines 131-134) and delegate (ERC20Votes.sol lines 136-138) act for the caller with no signature. Neither signed function has an ERC-1271 or code-size branch. The contract is MultiRewardsTimeLockNonTransferablePool, a non-transferable staking pool whose _transfer always reverts (MultiRewardsTimeLockNonTransferablePool.sol lines 22-24). At block 26,438,999 it has totalSupply 90,747,544,073,562,071 shares (balanceOf(0) is 0), holds 45,961,042,936,199,774 UNI-V2 LP tokens (depositToken 0x0dfe1eB120Ce8C43671BF9F4C51C27583Ca72cD2) and 1,106,591,197,809,673,216,871,927 ZEUM (rewardTokens[0] 0x436dA116249044E8B4464F0Cf21Dd93311d88190); deposit and withdraw use _msgSender(), no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: fixed gas: ECDSA.recover calls the ecrecover builtin, which forwards all gas (ECDSA.sol line 170); no gas constant is set.
- Ruled out: breaks by itself: the dossier lists no replays or traced recoveries for this family; nothing fails on activation day.
- Ruled out: ERC-1271 for holders with real code: neither isValidSignature selector is in the code, and neither signed function tests the account code.
- Ruled out: direct path: approve and delegate exist and act for the caller with no signature.
- Ruled out: proxy, clone or unused implementation: not a proxy (no DELEGATECALL or upgrade selector; EIP-1967 slots empty per the scaffold); the study's table lists no proxy, clone or EIP-7702 account running this code; the two other copies are direct deployments by the same deployer.
- Ruled out: retired copy: this address has totalSupply 90,747,544,073,562,071 shares, balanceOf(0) is 0, and holds 45,961,042,936,199,774 UNI-V2 LP and 1,106,591,197,809,673,216,871,927 ZEUM at the block, so it is in use; the row records 0 calls in 90 days, but depositors' assets and shares remain.
- Ruled out: signature rechecked later: permit and delegateBySig consume the nonce and act in the same call; nothing relies on them later in this contract.
- Ruled out: other signed functions: the only recoveries in the verified source are permit and delegateBySig, both through the ECDSA library.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

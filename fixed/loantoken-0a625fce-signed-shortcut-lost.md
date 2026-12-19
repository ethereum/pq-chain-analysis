---
id: loantoken-0a625fce-signed-shortcut-lost
format: 2
title: iUNI holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a625fcec657053fe2d9fffdeb1dbb4e412cf8a8'
  name: LoanToken
  code: verified
  code_url: https://etherscan.io/address/0x3d01efc7f176a200af301409726fb6ad60fdb0e1#code
  proxy_of: '0x3d01efc7f176a200af301409726fb6ad60fdb0e1'
  copies: 16
  family: 4825b7e39652bc789e2b6f86365a810b
  upgradeable: 'yes'
  admin: '0xfedc4dd5247b93feb41e899a09c44cfabec29cbc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell iUNI holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x0a625fcec657053fe2d9fffdeb1dbb4e412cf8a8'
  slot: '0x14'
  is: '0x0000000000000000000000003d01efc7f176a200af301409726fb6ad60fdb0e1'
  says: the proxy's target_ slot holds the implementation address
  for:
  - proxy_of
  - what
- id: delegate
  source: '0x0a625fcec657053fe2d9fffdeb1dbb4e412cf8a8'
  file: LoanToken.sol
  line: 635
  has: delegatecall(gas, target
  says: the fallback delegate-calls every call to the stored target
  for:
  - proxy_of
  - what
- id: set-target
  source: '0x0a625fcec657053fe2d9fffdeb1dbb4e412cf8a8'
  file: LoanToken.sol
  lines:
  - 645
  - 649
  has: onlyOwner
  says: setTarget is callable by the owner
  for:
  - upgradeable
- id: set-target-store
  source: '0x0a625fcec657053fe2d9fffdeb1dbb4e412cf8a8'
  file: LoanToken.sol
  line: 658
  has: target_ = _newTarget;
  says: setTarget replaces the implementation
  for:
  - upgradeable
- id: owner
  call: '0x0a625fcec657053fe2d9fffdeb1dbb4e412cf8a8'
  fn: owner()(address)
  is: '0xfedc4dd5247b93feb41e899a09c44cfabec29cbc'
  says: the owner who can call setTarget is set at the block
  for:
  - upgradeable
- id: permit-fn
  selector: '0x3d01efc7f176a200af301409726fb6ad60fdb0e1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3d01efc7f176a200af301409726fb6ad60fdb0e1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x3d01efc7f176a200af301409726fb6ad60fdb0e1'
  file: LoanTokenLogicStandard.sol
  line: 951
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3d01efc7f176a200af301409726fb6ad60fdb0e1'
  file: LoanTokenLogicStandard.sol
  line: 960
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3d01efc7f176a200af301409726fb6ad60fdb0e1'
  file: LoanTokenLogicStandard.sol
  line: 961
  has: recoveredAddress == owner
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x3d01efc7f176a200af301409726fb6ad60fdb0e1'
  file: AdvancedToken.sol
  line: 57
  has: _approve(_msgSender(), spender, amount);
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3d01efc7f176a200af301409726fb6ad60fdb0e1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3d01efc7f176a200af301409726fb6ad60fdb0e1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x0a625fcec657053fe2d9fffdeb1dbb4e412cf8a8'
  fn: totalSupply()(uint256)
  is: 597054263891998450337
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x0a625fcec657053fe2d9fffdeb1dbb4e412cf8a8'
  fn: symbol()(string)
  is: iUNI
  says: the token's symbol is iUNI
  for:
  - what
- id: domain
  call: '0x0a625fcec657053fe2d9fffdeb1dbb4e412cf8a8'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x5c328f00293eb239bde7eae23aa3132ff6a055a63b7a7cdc40f9e328263d327a'
  says: the permit domain is initialized at this address
  for:
  - what
- id: not-paused
  call: '0x0a625fcec657053fe2d9fffdeb1dbb4e412cf8a8'
  fn: _isPaused(bytes4)(bool)
  args:
  - '0xd505accf'
  is: false
  says: permit's selector is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a625fce, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: bZx/Fulcrum iUNI LoanToken proxy (slot 0x14 points at LoanTokenLogicStandard 0x3d01efc7...; the
    timelock owner can replace it with setTarget, so proxy_of and upgradeable yes are set with checks). permit accepts
    only ecrecover(digest) == owner with no ERC-1271 path, so a holder whose account takes real code loses permit;
    direct approve still works and is not paused. Re-rated LOW to INFORMATIONAL PQ-19 (a lost signed shortcut with
    a direct path). 597 iUNI in supply, permit domain initialized, so in use. Refuter agreed with no objections;
    no corrections. The relayed UNI permit belongs on UNI''s card.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: slot 0x14 points at LoanTokenLogicStandard via a delegatecall fallback with an owner-only setTarget; permit requires ecrecover == holder with no ERC-1271 selector; approve is a direct call; iUNI has supply and an initialized domain and permit is not paused. INFORMATIONAL PQ-19 fits."
  claims: "8b6c904cfe79baa8d5f5685055d72199c6f86d25dcf5ed855ce38eef56e5d3a8"
related: []
---

## What happens

The iUNI token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3d01efc7f176a200af301409726fb6ad60fdb0e1#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3d01efc7f176a200af301409726fb6ad60fdb0e1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a LoanToken proxy: its fallback delegate-calls the target stored in slot 0x14 (LoanToken.sol line 635), which at the block is 0x3d01efc7…, LoanTokenLogicStandard. setTarget (line 645, onlyOwner) replaces it; owner() is 0xfedc4dd5…. permit (LoanTokenLogicStandard.sol line 951) builds the EIP-712 digest, recovers the signer with ecrecover on line 960, requires it to be non-zero and equal to the holder on line 961, then sets the allowance. approve (AdvancedToken.sol line 56-57) sets the caller's own allowance. DOMAIN_SEPARATOR is set at this address, so permit is live. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector (1626ba7e, 20c13b0b) is in the implementation's code, and permit has no such branch (lines 951-963).
- Ruled out: another signed function: ecrecover appears only in permit in the source; _checkPermit (line 774) calls permit on another token, which is that token's own check, not this contract's.
- Ruled out: a pause on permit: permit carries no pausable modifier, and _isPaused(0xd505accf) reads false at the block.
- Ruled out: an unused copy: totalSupply() at this address is 597,054,263,891,998,450,337 base units; its 15 copies are other iTokens with their own state and are not judged here.
- Ruled out: something that breaks with nobody migrating: Solidity's ecrecover forwards all gas, so the higher recovery price fixes no gas amount here.
- Ruled out: the dossier lists no call to this address in the 90 days before the block; the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

---
id: xerc20-f09ab4f8-signed-shortcut-lost
format: 2
title: xRAI holders whose accounts take real code lose permit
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
  address: '0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d'
  name: XERC20
  code: verified
  code_url: https://etherscan.io/address/0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d#code
  copies: 2
  family: 4d89897194c43212cfdce74963d8b943
  upgradeable: 'no'
  admin: '0xa57a4e6170930ac547c147cdf26ae4682fa8262e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d'
  fn: symbol()(string)
  is: xRAI
  says: the token's symbol is xRAI
  for:
  - what
- id: supply
  call: '0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d'
  fn: totalSupply()(uint256)
  is: 0
  says: the token had no supply at the block
  for:
  - evidence-3
  - what
- id: permit-fn
  selector: '0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-recover
  source: '0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match-holder
  source: '0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 138
  has: _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance, no signature
  for:
  - action
  - evidence-2
  - what
- id: lockbox-set
  call: '0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d'
  fn: lockbox()(address)
  is: '0x4674587c34190fcff43407d484854e9538566632'
  says: the token's lockbox is set at the block
  for:
  - evidence-3
  - what
- id: lockbox-mint
  source: '0x4674587c34190fcff43407d484854e9538566632'
  file: solidity/contracts/XERC20Lockbox.sol
  line: 143
  has: XERC20.mint(_to, _amount);
  says: a deposit into the lockbox mints this token
  for:
  - evidence-3
  - what
- id: mint-caller
  source: '0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d'
  file: solidity/contracts/XERC20.sol
  lines:
  - 285
  - 291
  has: if (_caller != lockbox) { uint256 _currentLimit = mintingCurrentLimitOf(_caller); if (_currentLimit < _amount)
    revert IXERC20_NotHighEnoughLimits(); _useMinterLimits(_caller, _amount); } _mint(_user, _amount);
  says: the lockbox mints without a limit; any other caller needs a current limit
  for:
  - what
- id: bare-ecrecover
  source: '0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the bare ecrecover opcode call, no gas amount fixed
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
- who: r-0xf09ab4f8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: xRAI, an XERC20 with OZ permit: permit recovers with the bare ecrecover opcode and requires the
    signer to equal the owner named in the call, with no ERC-1271 selector in the 8,125-byte runtime code, so a
    holder whose account takes real code loses only the signed path while direct approve keeps working; an EIP-7702
    delegation still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice.
    Dormant, not closed: the token was empty at the block (totalSupply 0), and the lockbox mint path in the verified
    source keeps it restartable. The card carries the dormancy and claims no activity (the row''s 90-day figure
    was not carried onto the card); the row''s copies lead of 2 is unverified without a log scan and noted only,
    and no team is shown by a runnable check, so project stays empty. Author and refuter agree; no correction was
    needed.'
- who: "reader-123"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches the verified source: permit recovers with bare ecrecover and requires signer==owner with no ERC-1271 path, approve needs no signature, and supply was 0 with the lockbox mint open."
  claims: "0d595ce9e4fd55583843f682f642632924f4d9b36da39b4fe73d36e3f7f6644e"
related: []
---

## What happens

The xRAI token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. It had no supply at the block, so nobody held it then; a lockbox deposit mints new tokens.

## Evidence

- [permit](https://etherscan.io/address/0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0xf09ab4f8a11bd49477fec9b25ad0f2c453e1291d#code) was 0 at the block; the token's lockbox mints on a deposit, so holders can appear.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, line 49) builds the EIP-712 digest, consumes the holder's nonce and recovers the signer with ECDSA (line 64); line 65 requires the recovered address to equal the holder before the allowance is set. The recovery is the bare ecrecover opcode call (ECDSA.sol, line 139), so no gas amount is fixed in code. Nothing in the code asks the holder's account: neither ERC-1271 isValidSignature selector is in the bytecode. Under EIP-8151 the recovery returns nothing for an account with real code, so that holder's permit reverts; an account holding an EIP-7702 delegation still recovers. approve (ERC20.sol, line 136) sets the caller's own allowance with no signature. The token itself had no supply at block 26,438,999; new tokens appear when the lockbox mints on a deposit (XERC20Lockbox.sol, line 143), and any other minter needs a current limit (XERC20.sol, lines 285-291), so the signed path can be used again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the bytecode, and permit has no branch on the signer's code (lines 64-65).
- Ruled out: another signed function left out of this card: the only recover call in the verified source is permit's; the rest is the ECDSA and EIP-712 library code.
- Ruled out: a fixed gas stipend on the recovery, which would fail for everyone under the change: the recovery is the bare ecrecover opcode call (ECDSA.sol, line 139), so no gas amount is fixed in code.
- Ruled out: the path being closed for good: the lockbox mint path is open and permit is callable by any holder once tokens exist again.
- Ruled out: an in-use token: totalSupply() read at the block is 0, so the card states the dormancy instead of claiming users.
- Ruled out: a second copy of this code, which the row's family table lists: every fact on this card was read at this address alone; the copy's state was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

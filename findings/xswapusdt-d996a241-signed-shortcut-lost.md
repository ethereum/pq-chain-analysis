---
id: xswapusdt-d996a241-signed-shortcut-lost
format: 2
title: xPEPE holders whose accounts take real code lose permit and transferWithPermit
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move to real code lose the signed calls; approve and transfer still do the same
  acts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  name: XSwapUSDT
  code: verified
  code_url: https://etherscan.io/address/0xd996a241c09ac5bc7eea73afc05078b80297d0ea#code
  copies: 5
  family: e3c6f7e605bbe7868aa170c23171d2ea
  upgradeable: 'no'
  admin: '0xe71a1fd09f8183492bb29d2ddde42dd9f6e9fdaf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and transferWithPermit stop once their account takes real code; approve and transfer
  keep working.
evidence_level: source
checks:
- id: name
  call: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  fn: symbol()(string)
  is: xPEPE
  says: the token's symbol is xPEPE
  for:
  - what
- id: supply
  call: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  fn: totalSupply()(uint256)
  is: '0'
  says: no xPEPE exists at the block
  for:
  - what
- id: underlying
  call: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  fn: underlying()(address)
  is: '0x6982508145454Ce325dDbE47a25d4ec3d2311933'
  says: the underlying token is PEPE
  for:
  - evidence-3
  - what
- id: pepe-bal
  call: '0x6982508145454ce325ddbe47a25d4ec3d2311933'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  is: '0'
  says: the contract holds no PEPE
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: permit-body
  source: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  file: XSwapUSDT.sol
  lines:
  - 352
  - 368
  has: function permit(address target, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) external override {
  says: permit sets the holder's allowance after the signature check
  for:
  - what
- id: permit-require
  source: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  file: XSwapUSDT.sol
  line: 364
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit reverts unless one of the two ECDSA checks passes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twp-body
  source: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  file: XSwapUSDT.sol
  lines:
  - 371
  - 395
  has: function transferWithPermit(address target, address to, uint256 value, uint256 deadline, uint8 v, bytes32
    r, bytes32 s) external override returns (bool) {
  says: transferWithPermit moves the holder's balance after the signature check
  for:
  - what
- id: twp-require
  source: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  file: XSwapUSDT.sol
  line: 383
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit reverts unless one of the two ECDSA checks passes
  for:
  - action
  - evidence-1
  - what
- id: recover-712
  source: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  file: XSwapUSDT.sol
  lines:
  - 403
  - 404
  has: return (signer != address(0) && signer == target);
  says: the EIP-712 check passes only when ecrecover returns the holder, and fails on a zero recovery
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-personal
  source: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  file: XSwapUSDT.sol
  lines:
  - 409
  - 410
  has: address signer = ecrecover(hash, v, r, s);
  says: the personal-sign check also passes only when ecrecover returns the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  file: XSwapUSDT.sol
  lines:
  - 336
  - 342
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-body
  source: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  file: XSwapUSDT.sol
  lines:
  - 418
  - 428
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own balance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-body
  source: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  file: XSwapUSDT.sol
  lines:
  - 278
  - 296
  has: IERC20(underlying).safeTransferFrom(msg.sender, address(this), amount);
  says: deposit takes PEPE from any caller and mints the same amount of xPEPE
  for:
  - evidence-3
  - what
- id: sim-deposit
  call: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  fn: deposit(uint256)(uint256)
  args:
  - '1000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x6982508145454ce325ddbe47a25d4ec3d2311933':
      stateDiff:
        '0x858c5a7702dbcc7e542bf7cd777756ad7a1cf5ac44f955cea0b7008d7156d4a8': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0xf76f2941f51c3f29dd8b787e9f85ac5040e009d1a57c668375f472dff2d81d35': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: '1000000000000000000'
  says: an arbitrary address given 1 PEPE and an allowance deposits it and gets 1 xPEPE
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd996a241c09ac5bc7eea73afc05078b80297d0ea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: pepe-no-permit
  selector: '0x6982508145454ce325ddbe47a25d4ec3d2311933'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: PEPE has no permit function
  for:
  - notes
- id: pepe-no-twp
  selector: '0x6982508145454ce325ddbe47a25d4ec3d2311933'
  fn: transferWithPermit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: PEPE has no transferWithPermit function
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
- who: r-d996a241, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XSwapUSDT deployed as xPEPE at 0xd996a241, an Anyswap-style wrapper of PEPE (0x6982...). permit
    (lines 352-368) and transferWithPermit (lines 371-395) call ecrecover, through either the EIP-712 or the personal-sign
    check, and go ahead only when the result is nonzero and equals the holder. So a zero recovery under EIP-8151
    makes them revert. There is no ERC-1271 selector. approve and transfer do the same acts with no signature. The
    code is not upgradeable. Owner/vault/minter is 0xe71a1fd0. At block 26,438,999 totalSupply is 0, and the contract
    holds no PEPE and no ETH. deposit is open to anyone: a simulated deposit of 1 PEPE mints 1 xPEPE. So the path
    is open but unused. INFORMATIONAL, PQ-19 signed-shortcut-lost, whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish ECDSA-only permits, surviving direct calls, zero supply and open deposits; PQ-19 fits and no duplicate is filed."
  claims: "894e60de4b8e9098eb01e94a20bcaa14326fd668167c77f5907c7acff48971c1"
related: []
---

## What happens

xPEPE lets a holder approve a spender or move tokens with an ECDSA-signed permit, or by calling approve or transfer. No xPEPE exists at the block, but anyone can deposit PEPE for it. A holder whose account takes real code loses the signed calls; an EIP-7702 delegation keeps working.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xd996a241c09ac5bc7eea73afc05078b80297d0ea#code) require ecrecover to return the holder; neither asks the holder's account.
- [approve and transfer](https://etherscan.io/address/0xd996a241c09ac5bc7eea73afc05078b80297d0ea#code) act for the caller with no signature.
- [deposit](https://etherscan.io/address/0xd996a241c09ac5bc7eea73afc05078b80297d0ea#code) mints xPEPE one for one to any caller that sends PEPE.

## Reviewer notes

### Mechanism

XSwapUSDT (deployed as xPEPE) is an Anyswap-style wrapper of PEPE. permit (lines 352-368) and transferWithPermit (lines 371-395) hash the Permit or Transfer struct with the holder's nonce and require verifyEIP712 or verifyPersonalSign to pass. Both helpers call ecrecover and return true only when the result is nonzero and equals the named holder (lines 403-404, 409-410). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so both helpers return false and the call reverts; an EIP-7702 delegation still recovers. permit then sets the allowance; transferWithPermit moves the holder's balance. approve (lines 336-342) sets the caller's own allowance and transfer (lines 418-428) moves the caller's own balance, with no signature. At block 26,438,999 totalSupply() is 0, the contract holds no PEPE and no ETH, and deposit(uint256) (lines 278-281, 292-296) is open to any caller: a simulated deposit of 1 PEPE by an arbitrary address mints 1 xPEPE.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and verifyEIP712 and verifyPersonalSign only compare the ecrecover result (lines 397-411).
- Ruled out: a closed path: totalSupply() is 0 at the block, but deposit is open to any caller and a simulated PEPE deposit mints xPEPE; permit has no pause or guard besides the deadline.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: depositWithPermit and depositWithTransferPermit: they call permit and transferWithPermit on PEPE, which has neither selector, so these paths revert today with or without EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

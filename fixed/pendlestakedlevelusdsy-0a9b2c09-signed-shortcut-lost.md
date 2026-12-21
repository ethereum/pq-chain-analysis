---
id: pendlestakedlevelusdsy-0a9b2c09-signed-shortcut-lost
format: 2
title: SY-slvlUSD holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a9b2c09f8756c743b0702973ed33970d16cf6f9'
  name: PendleStakedLevelUSDSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x1698483da629c70e8626ca3de18761a5068af9a4#code
  proxy_of: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  copies: 2
  family: 4e0bf34b5d6a12c93e2ff318481b1b30
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Tell holders whose accounts will take real code to approve by a direct call; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x0a9b2c09f8756c743b0702973ed33970d16cf6f9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001698483da629c70e8626ca3de18761a5068af9a4'
  says: the proxy's EIP-1967 implementation slot points at PendleStakedLevelUSDSY 0x1698483d, the code whose source
    is cited
  for:
  - what
- id: permit-deadline
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 45
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: 'guard: the deadline is an argument the signer chooses'
  for:
  - what
- id: permit-nonce
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 47
  has: bytes32 structHash = keccak256(abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline));
  says: 'guard: the digest takes the owner''s next nonce, which a fresh signature meets'
  for:
  - what
- id: permit-recover
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender; it is the last step of the signed path
  for:
  - what
- id: ecrecover
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: the recovery is the ecrecover precompile; a zero result is an invalid signature and reverts
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-store
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 272
  - 278
  has: _allowances[owner][spender] = amount;
  says: _approve writes the allowance and calls no transfer hook, so the pause does not reach permit or approve
  for:
  - what
- id: pause-gate
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates token movements only (transfers, mints, burns)
  for:
  - what
- id: pause-owner
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 170
  - 176
  has: function unpause() external onlyOwner {
  says: pause and unpause are the owner's
  for:
  - notes
- id: mint-receiver
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposit mints shares to the depositor's receiver
  for:
  - what
  - whose
- id: yield-const
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Level/PendleStakedLevelUSDSY.sol
  line: 14
  has: address public constant SLVLUSD = 0x4737D9b4592B40d51e110b94c9C043c6654067Ae;
  says: the source names 0x4737d9b4 its staked lvlUSD token
  for:
  - what
- id: yield-ctor
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Level/PendleStakedLevelUSDSY.sol
  line: 23
  has: constructor() PendleERC4626UpgSYV2(SLVLUSD) {}
  says: the token it wraps (its yield token) is that staked lvlUSD token
  for:
  - what
- id: sy-name
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Level/PendleStakedLevelUSDSY.sol
  line: 28
  has: __SYBaseUpg_init("SY Staked lvlUSD", "SY-slvlUSD");
  says: initialize names the token SY Staked lvlUSD, symbol SY-slvlUSD
  for:
  - what
- id: no-1271
  bytecode: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the code that runs
  for:
  - what
- id: approve-sel
  selector: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  fn: approve(address,uint256)
  says: approve is in the code that runs
  for:
  - evidence-2
  - what
- id: symbol
  call: '0x0a9b2c09f8756c743b0702973ed33970d16cf6f9'
  fn: symbol()(string)
  is: SY-slvlUSD
  says: 'the token''s symbol at this address is SY-slvlUSD: it was initialized here'
  for:
  - what
- id: supply
  call: '0x0a9b2c09f8756c743b0702973ed33970d16cf6f9'
  fn: totalSupply()(uint256)
  is: '13653970616568142061508'
  says: 13653970616568142061508 base units of shares are outstanding at this address
  for:
  - whose
- id: held
  call: '0x4737d9b4592b40d51e110b94c9c043c6654067ae'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0a9b2c09f8756c743b0702973ed33970d16cf6f9'
  is: '13653970616568142061508'
  says: 'this address holds as many base units of staked lvlUSD as it has shares outstanding: they back its holders''
    shares'
  for:
  - whose
- id: not-paused
  call: '0x0a9b2c09f8756c743b0702973ed33970d16cf6f9'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: owner
  call: '0x0a9b2c09f8756c743b0702973ed33970d16cf6f9'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the owner, who can pause and unpause token movements
  for:
  - notes
- id: team
  source: '0x1698483da629c70e8626ca3de18761a5068af9a4'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 12
  has: '@dev Pendle''s ERC20 implementation, modified from @openzeppelin implementation'
  says: the verified source names the token code Pendle's
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a9b2c09, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy that runs PendleStakedLevelUSDSY (0x1698483d), a Pendle standardized-yield token (symbol
    SY-slvlUSD). permit recovers the holder''s signature with OpenZeppelin 4.9 ECDSA and requires the owner named
    in the call, with no ERC-1271 path; approve is the direct twin. PQ-19, INFORMATIONAL (was LOW): a holder whose
    account takes real code loses only permit. Live at the block: not paused, a supply exists, and the refuter''s
    permit call reverts only at the signature. The owner''s pause would stop transfers, not permit or approve. Team
    pendle from the verified source line ''Pendle''s ERC20 implementation'', as on the Pendle SY cards already filed;
    the refuter judged the line and agreed. The reader set the team and dropped the simulated approve read; no other
    correction.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20PermitUpg.sol 45-54) needs ECDSA.recover == owner; approve (144-148) is the twin; the pause sits only in _beforeTokenTransfer and paused() is false; proxy slot read."
  claims: "b042a4c2187ab287ea4d7d102c77939f973a27e8974182af8cbeb45fd30a7afa"
related: []
---

## What happens

SY-slvlUSD wraps staked lvlUSD and takes a permit only when an ECDSA signature recovers to the holder named in it. Permit is open and the token is not paused. A holder whose account takes real code loses permit; approve stays open, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x1698483da629c70e8626ca3de18761a5068af9a4#code) recovers the signer with ECDSA and requires it to equal the owner named in the call; nothing asks the owner's account.
- [approve](https://etherscan.io/address/0x1698483da629c70e8626ca3de18761a5068af9a4#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy to PendleStakedLevelUSDSY 0x1698483d. permit (PendleERC20PermitUpg.sol lines 36-55) checks the deadline (line 45), builds the EIP-712 digest with the owner's nonce (line 47), calls OpenZeppelin 4.9 ECDSA.recover (line 51; ecrecover at ECDSA.sol line 139, a zero result reverts), requires the result to equal owner (line 52) and calls _approve (line 54). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20Upg.sol lines 144-148) sets the allowance of msg.sender with no signature. No contract in the inheritance overrides either. Guards on the signed path: the deadline and the nonce, both met by a fresh signature. The owner's pause (SYBaseUpg.sol lines 170-178) sits in _beforeTokenTransfer, which _approve (PendleERC20Upg.sol lines 272-278) does not call: it would stop the spending of an allowance, not permit or approve. paused() is false; the owner is 0x2ad631f7. deposit mints shares to the depositor's receiver (SYBaseUpg.sol line 60); the proxy holds 13653970616568142061508 base units of sLVLUSD, equal to its shares outstanding.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with real code: permit calls only ECDSA.recover (no SignatureChecker in the source), and none of 0x1626ba7e, 0x20c13b0b and the shifted 0x0b135d3f is in the implementation's code.
- Ruled out: another signed function: PendleERC20PermitUpg.sol line 51 is the only recovery in the contract's own files.
- Ruled out: a failure with nobody migrating: Solidity's ecrecover forwards all remaining gas; the family lists no replay.
- Ruled out: the path closed or dormant: no flag, window, cap or role stands on permit; the pause does not reach permit or approve, and paused() is false.
- Ruled out: an unused address: symbol() answers SY-slvlUSD here, and 13653970616568142061508 base units of shares are outstanding against as many of sLVLUSD held; the dossier counts 25 transactions in the 90 days to the block.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: copies: the study counts 2 addresses running the implementation's code; the dossier names no other and I read none.
- Ruled out: a direct approve call was not simulated: the source lines of approve and its selector in the code that runs back the twin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

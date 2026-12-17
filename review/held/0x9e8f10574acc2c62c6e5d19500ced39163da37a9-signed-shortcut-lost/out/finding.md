---
id: pendleweethssy-9e8f1057-signed-shortcut-lost
format: 2
title: SY-weETHs permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops, and only for a holder that takes real code; the direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e8f10574acc2c62c6e5d19500ced39163da37a9'
  name: PendleWEEthsSY
  code: verified
  code_url: https://etherscan.io/address/0x772079c143d9ef931a6df44963bfc37190b3400a#code
  proxy_of: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to call approve directly, not permit, once their account takes real code.
evidence_level: source
checks:
- id: permit-selector
  selector: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has the permit function
  for:
  - what
- id: approve-selector
  selector: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - notes
- id: permit-recover
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
- id: permit-open
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 36
  - 44
  has: ) public virtual override {
  says: permit carries no modifier, so no pause, owner or window gate stops it
  for:
  - what
- id: ecdsa-recover
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result is an error that reverts
  for:
  - what
- id: ecdsa-throws
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: the library reverts when the recovery gives no address back
  for:
  - notes
- id: approve-direct
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code that runs holds no final ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: it holds no legacy isValidSignature selector either
  for:
  - notes
- id: pause-owner
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 171
  - 173
  has: function pause() external onlyOwner {
  says: only the token's owner can pause it
  for:
  - notes
- id: transfer-gate
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 179
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve or permit
  for:
  - what
- id: domain-init
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 28
  - 31
  has: __EIP712_init(name_, "1");
  says: the permit domain's name and version are set once at initialization, from the token's name and version 1
  for:
  - notes
- id: domain-fixed
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol'
  lines:
  - 56
  - 57
  has: cannot be changed except through
  says: 'the library''s note: these domain parameters cannot be changed except through a contract upgrade'
  for:
  - notes
- id: mint-to
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 61
  has: _mint(receiver, amountSharesOut);
  says: deposit mints shares to the receiver the depositor names
  for:
  - whose
- id: burn-from
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 81
  has: _burn(msg.sender, amountSharesToRedeem);
  says: redeem burns the caller's own shares
  for:
  - whose
- id: weeths-const
  source: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/EtherFi/PendleWEEthsSY.sol
  line: 15
  has: address public constant weETHs = 0x917ceE801a67f933F2e6b33fC0cD1ED2d5909D88;
  says: the token's yield token constant is the Super Symbiotic LRT weETHs
  for:
  - notes
- id: name
  call: '0x9e8f10574acc2c62c6e5d19500ced39163da37a9'
  fn: name()(string)
  is: SY Super Symbiotic LRT
  says: the token's name at the block, which the permit domain carries
  for:
  - notes
- id: yield-token
  call: '0x9e8f10574acc2c62c6e5d19500ced39163da37a9'
  fn: yieldToken()(address)
  is: '0x917cee801a67f933f2e6b33fc0cd1ed2d5909d88'
  says: the token's yield token at the block
  for:
  - notes
- id: not-paused
  call: '0x9e8f10574acc2c62c6e5d19500ced39163da37a9'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: owner
  call: '0x9e8f10574acc2c62c6e5d19500ced39163da37a9'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the token's owner, who holds the pause, at the block
  for:
  - notes
- id: owner-contract
  code: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  is: contract
  says: the owner that holds the pause is a contract at the block
  for:
  - notes
- id: supply
  call: '0x9e8f10574acc2c62c6e5d19500ced39163da37a9'
  fn: totalSupply()(uint256)
  is: 8911412962089722229
  says: shares are outstanding at the block, so holders exist and the address is in use
  for:
  - whose
- id: backing
  call: '0x917cee801a67f933f2e6b33fc0cd1ed2d5909d88'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9e8f10574acc2c62c6e5d19500ced39163da37a9'
  is: 8911412962089722229
  says: 'the weETHs held equals the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: impl-slot
  storage: '0x9e8f10574acc2c62c6e5d19500ced39163da37a9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  says: the proxy's implementation slot names the code cited
  for:
  - notes
- id: proxy-fallback
  source: '0x9e8f10574acc2c62c6e5d19500ced39163da37a9'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  lines:
  - 84
  - 107
  has: super._fallback();
  says: every caller except the admin is delegated to the implementation
  for:
  - notes
- id: impl-supply
  call: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the implementation address itself was never initialized: it holds no shares of its own'
  for:
  - notes
- id: impl-owner
  call: '0x772079c143d9ef931a6df44963bfc37190b3400a'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation address itself has no owner set
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9e8f1057-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PendleWEEthsSY proxy (verified source), the copy in use of the removed implementation 0x772079c1
    and the family''s PQ-19 permit card: the live PendleWEEthsSY proxy (SY-weETHs) carries the settled PQ-19 permit
    notice — permit recovers with plain ECDSA and requires the signer to equal the named owner (PendleERC20PermitUpg.sol
    51-52), so a holder whose account takes real code loses permit while direct approve (PendleERC20Upg.sol 144-148)
    keeps working; INFORMATIONAL, impact liveness. This address''s own state at the block: not paused, permit carries
    no modifier, pause is owner-only (owner = contract 0x2ad631f7...31e) and gates transfers only; the permit domain
    (name SY Super Symbiotic LRT, version 1) is set once at init with no setter, changeable only by a proxy upgrade
    through admin 0xa28c08f1...c5e64; supply 8911412962089722229 equals the weETHs backing (whose = users). The
    removed implementation 0x772079c1 was never initialized (its own totalSupply 0, owner unset), and the runtime
    code has no ERC-1271 path (neither 0x1626ba7e nor 0x20c13b0b). The author agent recorded the row''s take step
    under reader-80 to make the same-day addition claimable — a mechanical step, no committed file changed. Refuters:
    both agreed with no objections (the first on the recovery compare, the absent ERC-1271 selector, the ungated
    approve, the pause state and the impl-slot read; the second re-checking the tryRecover path, the signer==owner
    require, the absent fallback, the direct approve and the backing balance); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's signed path is ECDSA.recover==owner (PermitUpg.sol:51-52) with no 1271 selector; direct approve (ERC20Upg.sol:144-146) survives; live path (no modifier, not paused) \u2014 fits PQ-19."
  claims: "b5f43260058e78852298e3ddf224c96cb99f649334dd61eda7b490581b84cc39"
related: []
---

## What happens

SY-weETHs lets a holder approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working. The token is not paused, and permit and approve carry no pause or owner gate.

## Evidence

- [permit](https://etherscan.io/address/0x772079c143d9ef931a6df44963bfc37190b3400a#code) recovers the signer with ECDSA and requires it to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x772079c143d9ef931a6df44963bfc37190b3400a#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy that delegates every call from a non-admin to the implementation at 0x772079c143d9ef931a6df44963bfc37190b3400a, which runs PendleWEEthsSY, a Pendle standardized-yield token wrapping ether.fi's weETHs. permit (PendleERC20PermitUpg.sol, lines 36-55) has no modifier: it checks the deadline (line 45), hashes the permit struct with the owner's nonce (line 47), recovers the signer with ECDSA.recover (line 51; ecrecover at ECDSA.sol line 139, which reverts when it gives no address back, line 27) and requires it to equal the owner named in the call (line 52) before it sets the allowance (line 54). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20Upg.sol, lines 144-148) sets the caller's own allowance with no signature. The owner's pause (SYBaseUpg.sol lines 171-179) gates only token movements, and paused() is false at the block. The permit domain's name and version are set once at initialization (__EIP712_init(name_, "1"), line 30); no function changes them, and the code behind the proxy changes only when the proxy's admin upgrades the implementation. The pause's owner is the contract 0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit has none (lines 36-55), and the runtime code holds neither isValidSignature selector (checks no-1271, no-1271-legacy).
- Ruled out: a dormant or closed path: permit carries no modifier (line 44); paused() is false at the block, and the owner's pause gates transfers only (SYBaseUpg.sol, line 179).
- Ruled out: no rated issue beside the notice: the dossier lists no replay for this code, the recovery is Solidity's ecrecover builtin with all gas forwarded, and no other party holds a signature this contract checks later.
- Ruled out: an unused address: shares are outstanding (8.911 weETHs held, equal to the supply); holders exist and can use both paths.
- Ruled out: a signature another party relies on: a permit only sets an allowance, and the holder can void it by approving again or moving its balance.
- Ruled out: a fixed gas amount: the recovery is Solidity's builtin, not a 3,000-gas staticcall to the precompile, so there is no gas finding.
- Ruled out: wrong code: the proxy's EIP-1967 slot holds 0x772079c143d9ef931a6df44963bfc37190b3400a and its fallback delegates there for every caller but the admin (check proxy-fallback).
- Ruled out: the row's origin: cut from the removed implementation's card; the implementation address was never initialized (totalSupply() 0, owner unset, checks impl-supply and impl-owner), and this proxy is the copy in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

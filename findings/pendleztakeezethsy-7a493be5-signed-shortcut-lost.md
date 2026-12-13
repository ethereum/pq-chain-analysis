---
id: pendleztakeezethsy-7a493be5-signed-shortcut-lost
format: 2
title: Pendle SY ezETH permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for a holder that moves to real code; a direct approve does the same
  act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a493be5c2ce014cd049bf178a1ac0db1b434744'
  name: PendleZtakeEzETHSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xa64f69e34bfbcff2f0298b525644653349c9f675#code
  proxy_of: '0xa64f69e34bfbcff2f0298b525644653349c9f675'
  copies: 2
  family: d51c1f9572019fae304df1ead3fed547
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1389
impact: liveness
action: Tell holders that permit stops for accounts with real code, and that a direct approve call still works.
evidence_level: source
checks:
- id: permit-recover
  source: '0xa64f69e34bfbcff2f0298b525644653349c9f675'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 54
  has: 'address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature");
    _approve(owner, spender, value);'
  says: permit recovers the signer with ECDSA, requires it to equal the owner and then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-lib
  source: '0xa64f69e34bfbcff2f0298b525644653349c9f675'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.9.0) (utils/cryptography/ECDSA.sol)
  says: the recovery library is OpenZeppelin ECDSA 4.9.0, which has no ERC-1271 path
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0xa64f69e34bfbcff2f0298b525644653349c9f675'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery becomes the InvalidSignature error
  for:
  - what
- id: ecdsa-revert
  source: '0xa64f69e34bfbcff2f0298b525644653349c9f675'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on that error
  for:
  - what
- id: bad-sig-reverts
  call: '0x7a493be5c2ce014cd049bf178a1ac0db1b434744'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a permit whose recovery returns nothing reverts with ''ECDSA: invalid signature'' at this address'
  for:
  - what
- id: approve-direct
  source: '0xa64f69e34bfbcff2f0298b525644653349c9f675'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 147
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: a holder sets the same allowance by calling approve, with no signature
  for:
  - action
  - justification
  - what
  - whose
- id: approve-no-pause
  source: '0xa64f69e34bfbcff2f0298b525644653349c9f675'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 272
  - 277
  has: _allowances[owner][spender] = amount;
  says: _approve only sets the allowance and calls no pause hook
  for:
  - justification
- id: paused
  call: '0x7a493be5c2ce014cd049bf178a1ac0db1b434744'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - justification
- id: supply
  call: '0x7a493be5c2ce014cd049bf178a1ac0db1b434744'
  fn: totalSupply()(uint256)
  is: 217137291815402040997
  says: holders hold about 217 SY tokens at the block
  for:
  - whose
- id: name
  source: '0xa64f69e34bfbcff2f0298b525644653349c9f675'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Zircuit/PendleZtakeEzETHSY.sol
  line: 10
  has: contract PendleZtakeEzETHSY is SYBaseUpg {
  says: the implementation is Pendle's PendleZtakeEzETHSY
  for:
  - name
  - project
- id: impl
  storage: '0x7a493be5c2ce014cd049bf178a1ac0db1b434744'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa64f69e34bfbcff2f0298b525644653349c9f675'
  says: the proxy runs the PendleZtakeEzETHSY implementation
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7a493be5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY ezETH proxy: permit OZ 4.9 ECDSA only, approve stays and is not paused; PQ-19 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Pendle SY ezETH proxy: permit OZ 4.9 ECDSA only, approve stays and is not paused; PQ-19 INFORMATIONAL. Refuter agreed."
  claims: "d7a7422f9ed9001e3dd898702f6830371fdcffd5b431431daadc1d662b92f7fc"
related: []
---

## What happens

This Pendle token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. Once a holder's account takes real code, its permit reverts; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xa64f69e34bfbcff2f0298b525644653349c9f675#code) recovers the signer with ECDSA, requires it to equal the owner and asks no ERC-1271.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy (implementation slot holds 0xa64f69e3..., admin slot holds the ProxyAdmin 0xa28c08f1..., whose owner is 0x8119ec16...). The implementation PendleZtakeEzETHSY inherits SYBaseUpg, which inherits PendleERC20PermitUpg. permit (lines 36-55) checks the deadline, consumes the owner's nonce, recovers the EIP-712 digest with OpenZeppelin ECDSA 4.9.0 (ECDSA.recover, v/r/s overload) and requires the result to equal owner, then calls _approve. There is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an owner with real code, tryRecover returns InvalidSignature, and recover reverts with 'ECDSA: invalid signature'. approve (PendleERC20Upg lines 144-148) sets the same allowance for msg.sender with no signature. _approve does not call _beforeTokenTransfer, so the owner's pause (SYBaseUpg lines 171-179, onlyOwner) gates neither permit nor approve; paused() is false at the block anyway.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-first path: permit has none (PendleERC20PermitUpg lines 47-54); OpenZeppelin 4.9.0 ECDSA, not SignatureChecker.
- Ruled out: a dormant or closed path: permit's guards are the caller's deadline, the per-owner nonce and the signature; the pause does not reach _approve and paused() is false.
- Ruled out: a break with nobody migrating: recovery forwards all gas through Solidity's ecrecover, no fixed gas amount; the dossier lists no replays.
- Ruled out: an unused implementation: the proxy itself has a supply of about 217 SY tokens and 1,389 transactions in 90 days per the dossier.
- Ruled out: the other address of the code family: the dossier names no copy; it is not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

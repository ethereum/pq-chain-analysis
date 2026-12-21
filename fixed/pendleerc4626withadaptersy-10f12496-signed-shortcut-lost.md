---
id: pendleerc4626withadaptersy-10f12496-signed-shortcut-lost
format: 2
title: SY-mixWETH holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10f124962d911f32ae96982d37b4562c6b9d1296'
  name: PendleERC4626WithAdapterSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x298ef4d1b719fd1070165b885ea4178b5640491c#code
  proxy_of: '0x298ef4d1b719fd1070165b885ea4178b5640491c'
  copies: 44
  family: 0e6bc755a84026fe6166e72960cce724
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell SY-mixWETH holders whose accounts will take real code to call approve instead of signing permits; an
  EIP-7702 delegation keeps permit.
evidence_level: source
checks:
- id: symbol
  call: '0x10f124962d911f32ae96982d37b4562c6b9d1296'
  fn: symbol()(string)
  is: SY-mixWETH
  says: the token at this address is SY-mixWETH and is initialized
  for:
  - what
- id: supply
  call: '0x10f124962d911f32ae96982d37b4562c6b9d1296'
  fn: totalSupply()(uint256)
  is: '2118918015243'
  says: 2,118,918,015,243 base units are in supply
  for:
  - what
- id: decimals
  call: '0x10f124962d911f32ae96982d37b4562c6b9d1296'
  fn: decimals()(uint8)
  is: '18'
  says: the token has 18 decimals, so the supply is about 0.000002 SY-mixWETH
  for:
  - what
- id: paused
  call: '0x10f124962d911f32ae96982d37b4562c6b9d1296'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: impl
  storage: '0x10f124962d911f32ae96982d37b4562c6b9d1296'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000298ef4d1b719fd1070165b885ea4178b5640491c'
  says: the proxy runs PendleERC4626WithAdapterSY 0x298ef4d1
  for:
  - what
- id: permit
  source: '0x298ef4d1b719fd1070165b885ea4178b5640491c'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer and reverts unless it equals the holder named in the call, then sets that holder's
    allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x298ef4d1b719fd1070165b885ea4178b5640491c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x298ef4d1b719fd1070165b885ea4178b5640491c'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x298ef4d1b719fd1070165b885ea4178b5640491c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has permit
  for:
  - what
- id: sel-approve
  selector: '0x298ef4d1b719fd1070165b885ea4178b5640491c'
  fn: approve(address,uint256)
  says: the running implementation has approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x298ef4d1b719fd1070165b885ea4178b5640491c'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x298ef4d1b719fd1070165b885ea4178b5640491c'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: team
  source: '0x298ef4d1b719fd1070165b885ea4178b5640491c'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 12
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10f12496, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-mixWETH (verified PendleERC4626WithAdapterSY behind its proxy): permit requires the
    ecrecover signer to equal the holder, with no ERC-1271 path; approve stays open and the pause flag guards only
    transfers. A PQ-19 migration notice, INFORMATIONAL (was LOW). The explorer label (SY-coreUSDC) does not match
    the symbol on chain and is left out. The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ECDSA signer == owner (PendleERC20PermitUpg.sol:51-54) with no ERC-1271 selector; approve (PendleERC20Upg.sol:144-148) keeps the act open; node reads match"
  claims: "fe8a0d9ca2ee0055289daaff1b722b1df001df880ebcdfae201f3e8477868ef4"
related: []
---

## What happens

Pendle's SY-mixWETH token lets a holder approve a spender by a permit signature, checked only with ECDSA. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve stays open. The token is not paused; about 0.000002 SY-mixWETH is in supply.

## Evidence

- [permit](https://etherscan.io/address/0x298ef4d1b719fd1070165b885ea4178b5640491c#code) recovers the signer with ecrecover and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0x298ef4d1b719fd1070165b885ea4178b5640491c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy 0x10f12496 runs PendleERC4626WithAdapterSY 0x298ef4d1 (EIP-1967 slot). permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, builds the EIP-712 hash with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile with all gas (ECDSA.sol line 139), requires signer == owner and calls _approve. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for that holder. approve (PendleERC20Upg.sol, lines 144-148) sets the caller's own allowance with no signature, so the same act stays open. Nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 44 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the implementation holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 139); the scanner found no gas constant.
- Ruled out: an unused address: the proxy is initialized (symbol SY-mixWETH) and has a supply at the block; the explorer label 'SY-coreUSDC' does not match the on-chain symbol and is not used.
- Ruled out: a signature another party holds and acts on later: a permit is used once by whoever submits it; the holder loses only the signed shortcut, not a right.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

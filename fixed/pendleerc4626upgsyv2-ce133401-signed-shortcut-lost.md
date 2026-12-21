---
id: pendleerc4626upgsyv2-ce133401-signed-shortcut-lost
format: 2
title: SY-sBOLD holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce133401b2214ada39cacb23add4c9984f562293'
  name: PendleERC4626UpgSYV2
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x7e21fd2b92e68be89401e20c890f7bc1d88c8601#code
  proxy_of: '0x7e21fd2b92e68be89401e20c890f7bc1d88c8601'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell SY-sBOLD holders whose accounts will take real code to call approve instead of signing permits; an
  EIP-7702 delegation keeps permit.
evidence_level: source
checks:
- id: symbol
  call: '0xce133401b2214ada39cacb23add4c9984f562293'
  fn: symbol()(string)
  is: SY-sBOLD
  says: the token at this address is SY-sBOLD and is initialized
  for:
  - what
- id: supply
  call: '0xce133401b2214ada39cacb23add4c9984f562293'
  fn: totalSupply()(uint256)
  is: '94853676587298542669595'
  says: 94,853.68 SY-sBOLD are in supply
  for:
  - what
  - whose
- id: sbold-symbol
  call: '0x50bd66d59911f5e086ec87ae43c811e0d059dd11'
  fn: symbol()(string)
  is: sBOLD
  says: 0x50bd66d5 is the sBOLD vault token
  for:
  - what
  - whose
- id: sbold-held
  call: '0x50bd66d59911f5e086ec87ae43c811e0d059dd11'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce133401b2214ada39cacb23add4c9984f562293'
  is: '94853676587298542669595'
  says: the proxy holds 94,853.68 sBOLD, equal to the SY supply, which backs the SY holders
  for:
  - what
  - whose
- id: impl
  storage: '0xce133401b2214ada39cacb23add4c9984f562293'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007e21fd2b92e68be89401e20c890f7bc1d88c8601'
  says: the proxy runs PendleERC4626UpgSYV2 0x7e21fd2b
  for:
  - what
- id: permit
  source: '0x7e21fd2b92e68be89401e20c890f7bc1d88c8601'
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
  source: '0x7e21fd2b92e68be89401e20c890f7bc1d88c8601'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7e21fd2b92e68be89401e20c890f7bc1d88c8601'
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
  selector: '0x7e21fd2b92e68be89401e20c890f7bc1d88c8601'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has permit
  for:
  - what
- id: sel-approve
  selector: '0x7e21fd2b92e68be89401e20c890f7bc1d88c8601'
  fn: approve(address,uint256)
  says: the running implementation has approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x7e21fd2b92e68be89401e20c890f7bc1d88c8601'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x7e21fd2b92e68be89401e20c890f7bc1d88c8601'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: team
  source: '0x7e21fd2b92e68be89401e20c890f7bc1d88c8601'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 12
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ce133401, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY-sBOLD proxy (PendleERC4626UpgSYV2 at 0x7e21fd2b): ECDSA-only permit, no ERC-1271; approve
    open, pause gates only transfers. Holds sBOLD equal to the 94,853.68 SY supply, so users'' money. INFORMATIONAL
    PQ-19. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20PermitUpg.sol:51-52) requires ECDSA.recover == owner, no ERC-1271 selector in code; approve (PendleERC20Upg.sol:144-148) stays as the direct call; all checks ok"
  claims: "cf1ca4355d3d01b40d952eacfefd35c6712786d676703fdc97940e576a66984e"
related: []
---

## What happens

SY-sBOLD (94,853.68 in supply) lets a holder approve a spender by calling approve or by signing a permit. A permit counts only if the ECDSA signer is the holder; there is no ERC-1271 path. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7e21fd2b92e68be89401e20c890f7bc1d88c8601#code) recovers the signer with ECDSA and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0x7e21fd2b92e68be89401e20c890f7bc1d88c8601#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The transparent proxy delegates to PendleERC4626UpgSYV2 0x7e21fd2b (SYBaseUpg, which inherits PendleERC20PermitUpg). permit (PendleERC20PermitUpg.sol lines 36-55) checks the deadline, hashes the EIP-712 Permit struct with the holder's nonce, calls ECDSA.recover (plain ecrecover with no fixed gas amount, ECDSA.sol line 139) and requires the recovered address to equal owner, then sets the allowance. approve (PendleERC20Upg.sol lines 144-148) sets the same allowance for msg.sender with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. Neither isValidSignature selector is in the implementation's code. At the block: symbol SY-sBOLD, totalSupply 94,853.68, not paused (pause gates only transfers, not approve or permit), yieldToken sBOLD 0x50bd66d5, of which the proxy holds 94,853.68, the same as the SY supply, held for SY holders. The proxy admin 0xa28c08f1 is a ProxyAdmin owned by 0x8119ec16, so the code can be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover uses plain ecrecover with no fixed gas amount.
- Ruled out: another signed function: permit is the only function in the implementation's sources that recovers a signature.
- Ruled out: a locked balance: a holder with real code keeps transfer, approve and redeem, which take no signature.
- Ruled out: an unused address: the proxy is initialized (symbol SY-sBOLD) and has 94,853.68 SY in supply.
- Ruled out: the held value as $0: the proxy holds sBOLD, which is not a priced token; the money at stake is the holders' SY supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

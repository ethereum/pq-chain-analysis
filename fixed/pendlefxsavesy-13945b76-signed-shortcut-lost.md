---
id: pendlefxsavesy-13945b76-signed-shortcut-lost
format: 2
title: SY-fxSAVE holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13945b761b2ed3219a497a46d15a8923f418d2ab'
  name: PendleFXSaveSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x19583bc379646e38f7c3f79ebad35191dc141501#code
  proxy_of: '0x19583bc379646e38f7c3f79ebad35191dc141501'
  copies: 2
  family: 1799bc302c8012caaccb30d757093783
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1053
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x19583bc379646e38f7c3f79ebad35191dc141501'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require-owner
  source: '0x19583bc379646e38f7c3f79ebad35191dc141501'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the holder
  for:
  - evidence-1
- id: approve-body
  source: '0x19583bc379646e38f7c3f79ebad35191dc141501'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0x19583bc379646e38f7c3f79ebad35191dc141501'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x19583bc379646e38f7c3f79ebad35191dc141501'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x19583bc379646e38f7c3f79ebad35191dc141501'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x19583bc379646e38f7c3f79ebad35191dc141501'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x13945b761b2ed3219a497a46d15a8923f418d2ab'
  fn: symbol()(string)
  is: SY-fxSAVE
  says: the token's symbol is SY-fxSAVE
  for:
  - what
- id: supply
  call: '0x13945b761b2ed3219a497a46d15a8923f418d2ab'
  fn: totalSupply()(uint256)
  is: '72269126799368816815370'
  says: holders hold SY tokens at this address
  for:
  - whose
- id: held
  call: '0x7743e50f534a7f9f1791dde7dcd89f7783eefc39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x13945b761b2ed3219a497a46d15a8923f418d2ab'
  is: '72269126799368816815370'
  says: the SY holds its holders' deposited fxSAVE
  for:
  - whose
- id: name
  source: '0x19583bc379646e38f7c3f79ebad35191dc141501'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/FX/PendleFXSaveSY.sol
  line: 21
  has: contract PendleFXSaveSY is PendleERC4626UpgSYV2, PendleFxCurvePoolHelper {
  says: the verified source names the contract PendleFXSaveSY
  for:
  - name
- id: team
  source: '0x19583bc379646e38f7c3f79ebad35191dc141501'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 12
  has: Pendle's ERC20 implementation
  says: the verified source names Pendle as the code's team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-13945b76, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-fxSAVE (PendleFXSaveSY proxy): permit ECDSA only, approve direct. PQ-19 INFORMATIONAL;
    whose users (supply equals fxSAVE held). Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified Pendle source: permit recovers with ECDSA and requires the holder, no 1271; approve direct. Project pendle backed by the source line. PQ-19 INFORMATIONAL fits."
  claims: "9e33e4dec9aed0bf6f7cf5a0026244bdf2b3ceec390246d3a28031406d33c395"
related: []
---

## What happens

The SY-fxSAVE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x19583bc379646e38f7c3f79ebad35191dc141501#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x19583bc379646e38f7c3f79ebad35191dc141501#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running PendleFXSaveSY. permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 51 and requires it to equal the owner on line 52 before _approve sets the allowance. approve (PendleERC20Upg.sol, lines 144-148) sets the caller's own allowance with no signature. No function calls the holder's account: neither isValidSignature selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so permit reverts for it; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: the only recovery in the project's own source is permit (line 51); the imported OpenZeppelin ERC20Permit is not inherited.
- Ruled out: an unused address: totalSupply at this proxy is 72,269,126,799,368,816,815,370 and it holds the same amount of fxSAVE; the contract is not paused.
- Ruled out: a rated issue: permit forwards all gas to the recovery and checks no signature another party already acted on; no replay is listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

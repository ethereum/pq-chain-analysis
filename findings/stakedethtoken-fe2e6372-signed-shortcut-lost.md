---
id: stakedethtoken-fe2e6372-signed-shortcut-lost
format: 2
title: sETH2 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe2e637202056d30016725477c5da089ab0a043a'
  name: StakedEthToken
  project: stakewise
  code: verified
  code_url: https://etherscan.io/address/0x82fe8c78cae0013471179e76224ef89941baaa75#code
  proxy_of: '0x82fe8c78cae0013471179e76224ef89941baaa75'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3eb0175dcd67d3ab139aa03165e24aa2188a4c22'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x82fe8c78cae0013471179e76224ef89941baaa75'
  file: contracts/tokens/ERC20PermitUpgradeable.sol
  line: 50
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s)
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x82fe8c78cae0013471179e76224ef89941baaa75'
  file: contracts/tokens/ERC20PermitUpgradeable.sol
  line: 67
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x82fe8c78cae0013471179e76224ef89941baaa75'
  file: contracts/tokens/ERC20PermitUpgradeable.sol
  line: 68
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x82fe8c78cae0013471179e76224ef89941baaa75'
  file: contracts/tokens/ERC20Upgradeable.sol
  lines:
  - 124
  - 125
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x82fe8c78cae0013471179e76224ef89941baaa75'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x82fe8c78cae0013471179e76224ef89941baaa75'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x82fe8c78cae0013471179e76224ef89941baaa75'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xfe2e637202056d30016725477c5da089ab0a043a'
  fn: totalSupply()(uint256)
  is: 1634112390833032376076
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xfe2e637202056d30016725477c5da089ab0a043a'
  fn: symbol()(string)
  is: sETH2
  says: the token's symbol is sETH2
  for:
  - what
- id: name
  call: '0xfe2e637202056d30016725477c5da089ab0a043a'
  fn: name()(string)
  is: StakeWise Staked ETH2
  says: the token names StakeWise on chain
  for:
  - project
- id: paused
  call: '0xfe2e637202056d30016725477c5da089ab0a043a'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fe2e6372, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StakeWise sETH2 proxy (StakedEthToken 0x82fe8c78), supply 1,634.1: permit accepts only an ECDSA signature
    recovering to the holder; approve stays open and neither checks the pause. INFORMATIONAL PQ-19, project stakewise
    from name(). Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:67-68), no 1271 selector; approve (ERC20Upgradeable.sol:124-125) stays; not paused"
  claims: "f76a67b111a1ef0c10e8983807946c84b152cad09a2fa73efc125eed1ce03d5e"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: sETH2's permit recovers the holder's ECDSA with no ERC-1271 path and approve stays open; supply about 1,634.11 sETH2 at 18 decimals"
  claims: "f76a67b111a1ef0c10e8983807946c84b152cad09a2fa73efc125eed1ce03d5e"
related: []
---

## What happens

StakeWise's sETH2 token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call; it is not paused and has a supply. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x82fe8c78cae0013471179e76224ef89941baaa75#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x82fe8c78cae0013471179e76224ef89941baaa75#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to StakedEthToken. permit (ERC20PermitUpgradeable.sol, line 50) builds the EIP-712 digest and recovers the signer on line 67; the recovered address must equal the holder (line 68) before the allowance is set. approve (ERC20Upgradeable.sol, lines 124-127) sets the caller's own allowance with no signature. Neither permit nor approve checks the pause flag, and paused() is false at the block. Nothing in the code calls the holder's account: neither isValidSignature selector is in the implementation. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch (lines 50-72).
- Ruled out: another signed function: permit is the only recovery in the token's own source.
- Ruled out: an unused address: totalSupply() is 1,634,112,390,833,032,376,076 base units and paused() is false at the block.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover that forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

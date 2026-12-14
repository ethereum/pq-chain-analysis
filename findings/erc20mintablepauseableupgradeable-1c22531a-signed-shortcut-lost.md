---
id: erc20mintablepauseableupgradeable-1c22531a-signed-shortcut-lost
format: 2
title: Sumerian ETH permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c22531aa9747d76fff8f0a43b37954ca67d28e0'
  name: ERC20MintablePauseableUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0xbeb120827ce309c306baec7a4c4d0eec9fc37f0a#code
  proxy_of: '0xbeb120827ce309c306baec7a4c4d0eec9fc37f0a'
  copies: 5
  family: 5e7f8cbe1fb1fb26fe124af39d078457
  upgradeable: 'yes'
  admin: '0xf70b2473e7808edaea4a5cea95996a9b1843d96c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call approve directly, or use another approval flow, for any holder account that moves to real code.
evidence_level: source
checks:
- id: name
  call: '0x1c22531aa9747d76fff8f0a43b37954ca67d28e0'
  fn: name()(string)
  is: Sumerian ETH
  says: the token's name at the block
  for:
  - what
- id: recover
  source: '0xbeb120827ce309c306baec7a4c4d0eec9fc37f0a'
  file: contracts/ERC20MintablePauseableUpgradeable.sol
  line: 104
  has: address signer = ECDSAUpgradeable.recover(hash, signature);
  says: permit recovers the signer of the holder's signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: match
  source: '0xbeb120827ce309c306baec7a4c4d0eec9fc37f0a'
  file: contracts/ERC20MintablePauseableUpgradeable.sol
  lines:
  - 105
  - 106
  has: 'require(owner == signer, "Permit: invalid signature");'
  says: the recovered address must equal the owner, then the allowance is set
  for:
  - evidence-1
  - what
- id: permitfn
  source: '0xbeb120827ce309c306baec7a4c4d0eec9fc37f0a'
  file: contracts/ERC20MintablePauseableUpgradeable.sol
  lines:
  - 83
  - 89
  has: ) public {
  says: permit is public with no pause or role modifier
  for:
  - what
- id: approve
  source: '0xbeb120827ce309c306baec7a4c4d0eec9fc37f0a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets an allowance from the caller's own address without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x1c22531aa9747d76fff8f0a43b37954ca67d28e0'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0x1c22531aa9747d76fff8f0a43b37954ca67d28e0'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c22531aa9747d76fff8f0a43b37954ca67d28e0'
  is: '0'
  says: the token contract holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c22531a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: suETH permit is ECDSA-only, direct approve open, not paused; the
    refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "a27eda0ecb2389408c399995b365006b3655296b570ee5be9b4e900b0f853f5e"
related: []
---

## What happens

Sumerian ETH approves a spender on a holder's ECDSA-signed permit, with no ERC-1271 fallback. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. The path is live, not paused, but idle: the supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0xbeb120827ce309c306baec7a4c4d0eec9fc37f0a#code) recovers the signer with ECDSA and requires it to equal the owner before approving.
- [approve](https://etherscan.io/address/0xbeb120827ce309c306baec7a4c4d0eec9fc37f0a#code) lets the caller set an allowance for its own tokens without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to ERC20MintablePauseableUpgradeable. permit (lines 83-107) builds an EIP-712 hash over owner, spender, value, nonce and deadline, recovers the signer with ECDSAUpgradeable.recover (line 104), requires owner == signer (line 105) and calls _approve. There is no code-size branch and no isValidSignature call. The inherited ERC20 approve (line 141-143) sets an allowance from msg.sender with no signature. Under EIP-8151 recovery returns nothing for an account with real code, so permit reverts for such holders, while approve stays open to them.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 83-107); the only recovery is line 104.
- Ruled out: a gas limit fixed in code: ECDSAUpgradeable calls ecrecover through Solidity, which forwards all gas.
- Ruled out: a pause closing the path: permit does not use whenNotPaused, and paused() is false at the block.
- Ruled out: funds held: the proxy holds 0 ETH and the token's total supply is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

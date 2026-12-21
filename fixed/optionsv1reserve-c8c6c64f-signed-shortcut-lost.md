---
id: optionsv1reserve-c8c6c64f-signed-shortcut-lost
format: 2
title: OptionsV1Reserve share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; approve from the account still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8c6c64f83e65cb82b96ba7abb7c9c28bb2b6c92'
  name: OptionsV1Reserve
  code: verified
  code_url: https://etherscan.io/address/0xc8c6c64f83e65cb82b96ba7abb7c9c28bb2b6c92#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call from the holder's own account once it moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc8c6c64f83e65cb82b96ba7abb7c9c28bb2b6c92'
  file: OptionsV1Reserve.sol
  lines:
  - 2036
  - 2038
  has: 'require(signatory == owner, "::permit: unauthorized");'
  says: permit recovers the signer with ecrecover and requires it to equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0xc8c6c64f83e65cb82b96ba7abb7c9c28bb2b6c92'
  file: OptionsV1Reserve.sol
  lines:
  - 2039
  - 2041
  has: allowances[owner][spender] = amount;
  says: after the deadline check permit sets the owner's allowance for the spender
  for:
  - evidence-1
- id: approve
  source: '0xc8c6c64f83e65cb82b96ba7abb7c9c28bb2b6c92'
  file: OptionsV1Reserve.sol
  lines:
  - 2015
  - 2016
  has: allowances[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xc8c6c64f83e65cb82b96ba7abb7c9c28bb2b6c92'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pool shares exist at the block
  for:
  - what
- id: reserves
  call: '0xc8c6c64f83e65cb82b96ba7abb7c9c28bb2b6c92'
  fn: reserves()(uint256)
  is: '0'
  says: the pool holds none of its reserve token at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc8c6c64f83e65cb82b96ba7abb7c9c28bb2b6c92'
  is: '0'
  says: the address holds no ETH at the block
  for:
  - what
- id: options
  call: '0xc8c6c64f83e65cb82b96ba7abb7c9c28bb2b6c92'
  fn: count()(uint256)
  is: '0'
  says: no option has been created at the block
  for:
  - notes
- id: no-proxy
  storage: '0xc8c6c64f83e65cb82b96ba7abb7c9c28bb2b6c92'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0xc8c6c64f83e65cb82b96ba7abb7c9c28bb2b6c92'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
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
- who: r-c8c6c64f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "dc4ca151b31f4feedeba99e8928a168579e93b9d0e6d3715bd725db002842d2e"
related: []
---

## What happens

A holder of OptionsV1Reserve pool shares can approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At this block no shares exist and it holds no ETH or reserve token.

## Evidence

- [permit](https://etherscan.io/address/0xc8c6c64f83e65cb82b96ba7abb7c9c28bb2b6c92#code) sets an allowance only when the ECDSA-recovered address equals the owner named in the call.
- [approve](https://etherscan.io/address/0xc8c6c64f83e65cb82b96ba7abb7c9c28bb2b6c92#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 2032-2044) builds an EIP-712 digest over owner, spender, amount, nonces[owner]++ and deadline, recovers it with ecrecover, requires a non-zero result equal to owner and now <= deadline, then writes allowances[owner][spender]. The only guards are the nonce, the deadline and the recovery itself: no pause flag, owner or role exists in the contract. approve (lines 2015-2019) writes allowances[msg.sender][spender] with no signature, so a holder whose account has real code keeps the same act by calling approve. transferFrom spends either allowance. Shares are minted only by deposit (line 1886). At the block totalSupply is 0, reserves() is 0, no option was created (count 0) and the address holds no ETH, so no holder is affected today; anyone can still deposit and receive shares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 2032-2044).
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo.
- Ruled out: a fixed gas amount: ecrecover is a plain Solidity call that forwards the gas it needs, so nothing breaks with nobody migrating.
- Ruled out: the option NFT contract this one deploys: its approve takes no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

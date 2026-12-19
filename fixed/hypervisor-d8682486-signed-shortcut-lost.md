---
id: hypervisor-d8682486-signed-shortcut-lost
format: 2
title: Hypervisor share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd86824862f6b6ae74a242e62eebdf8415b5fb149'
  name: Hypervisor
  code: verified
  code_url: https://etherscan.io/address/0xd86824862f6b6ae74a242e62eebdf8415b5fb149#code
  copies: 12
  family: c850e6609684a1d8b7eddd3b6902aa73
  upgradeable: 'no'
  admin: '0xb0852c115d4aaa7b9e39ceade8ce8d6a98e71cbf'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0xd86824862f6b6ae74a242e62eebdf8415b5fb149'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  line: 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0xd86824862f6b6ae74a242e62eebdf8415b5fb149'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  lines:
  - 57
  - 61
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd86824862f6b6ae74a242e62eebdf8415b5fb149'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 134
  - 137
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xd86824862f6b6ae74a242e62eebdf8415b5fb149'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xd86824862f6b6ae74a242e62eebdf8415b5fb149'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0xd86824862f6b6ae74a242e62eebdf8415b5fb149'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-3
  - what
- id: deposit-open
  source: '0xd86824862f6b6ae74a242e62eebdf8415b5fb149'
  file: contracts/Hypervisor.sol
  lines:
  - 84
  - 86
  has: require(!whitelisted || list[msg.sender], "must be on the list");
  says: deposit is limited only by the per-deposit maximums and, when on, the whitelist
  for:
  - what
  - whose
- id: mint
  source: '0xd86824862f6b6ae74a242e62eebdf8415b5fb149'
  file: contracts/Hypervisor.sol
  line: 117
  has: _mint(to, shares);
  says: deposit mints shares to the depositor's chosen address
  for:
  - whose
- id: whitelist-off
  call: '0xd86824862f6b6ae74a242e62eebdf8415b5fb149'
  fn: whitelisted()(bool)
  is: 'false'
  says: the deposit whitelist is off
  for:
  - what
- id: cap-off
  call: '0xd86824862f6b6ae74a242e62eebdf8415b5fb149'
  fn: maxTotalSupply()(uint256)
  is: '0'
  says: no share supply cap is set
  for:
  - what
- id: owner
  call: '0xd86824862f6b6ae74a242e62eebdf8415b5fb149'
  fn: owner()(address)
  is: '0xb0852c115d4aaa7b9e39ceade8ce8d6a98e71cbf'
  says: the vault's owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xb0852c115d4aaa7b9e39ceade8ce8d6a98e71cbf'
  is: empty
  says: the owner is an account without code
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
- who: r-d8682486, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-19; permit live, deposits open though no shares exist yet.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder by ECDSA with no ERC-1271 branch (ERC20Permit.sol:57-61), approve stays (ERC20.sol:134-137); permit is live, supply 0, deposit open at the block"
  claims: "a1c99dac716a267895cd3fa3ab3365ef26dc68d9098d08a565dbcb74340f1970"
related: []
---

## What happens

The vault's shares get an allowance by approve, or by permit when ECDSA recovers the holder. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working. Permit is live, but no shares exist at the block; anyone can deposit to mint some.

## Evidence

- [permit](https://etherscan.io/address/0xd86824862f6b6ae74a242e62eebdf8415b5fb149#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xd86824862f6b6ae74a242e62eebdf8415b5fb149#code) sets the caller's own allowance directly, with no signature.
- [The vault](https://etherscan.io/address/0xd86824862f6b6ae74a242e62eebdf8415b5fb149#readContract) has a share supply of zero at the block.

## Reviewer notes

### Mechanism

Hypervisor inherits OpenZeppelin 3.x ERC20Permit and overrides neither permit nor approve. permit (ERC20Permit.sol lines 40-62) checks only the deadline, hashes the EIP-712 permit with the holder's nonce, recovers the signer with ECDSA.recover (plain ecrecover, all gas), requires it to equal the owner argument and sets that owner's allowance. No ERC-1271 branch. approve (ERC20.sol lines 134-137) sets the caller's allowance with no signature. Shares are minted by deposit (Hypervisor.sol lines 78-121) to any address; at block 26,438,999 whitelisted is false, deposit0Max and deposit1Max are the maximum uint256 and maxTotalSupply is 0 (no cap), so deposit is open to anyone. totalSupply is 0, so nobody holds shares at the block. The owner, an account without code (nonce 76), can turn on the whitelist or set caps with toggleWhitelist, setDepositMax and setMaxTotalSupply; none of these touch permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 40-62) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas, no fixed gas amount.
- Ruled out: a second signed path: the only recovery in the source is permit; withdraw checks the caller or IUniversalVault(from).owner(), not a signature.
- Ruled out: implementation code unused alone: not a proxy; the vault holds its own pool, tokens and owner set in its constructor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

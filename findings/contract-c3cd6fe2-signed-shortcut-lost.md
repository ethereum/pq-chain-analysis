---
id: contract-c3cd6fe2-signed-shortcut-lost
format: 2
title: EVEE holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71'
  code: bytecode
  code_url: https://etherscan.io/address/0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71#code
  copies: 3
  family: 22cce0ec3b586c1ac5352d733e9e15fd
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  calls keep working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71'
  fn: symbol()(string)
  is: EVEE
  says: the token at this address is EVEE
  for:
  - what
- id: supply
  call: '0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71'
  fn: totalSupply()(uint256)
  is: '0'
  says: no EVEE exists at this address at the block
  for:
  - what
- id: vee
  call: '0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71'
  fn: depositToken()(address)
  is: '0x7616113782AaDAB041d7B10d474F8A0c04EFf258'
  says: the deposit token is VEE
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71'
  is: '0'
  says: the address holds no ETH
  for:
  - notes
- id: vee-held
  call: '0x7616113782aadab041d7b10d474f8a0c04eff258'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71'
  is: '0'
  says: the address holds no VEE
  for:
  - notes
- id: permit-sel
  selector: '0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-sel
  selector: '0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-sel
  selector: '0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-sel
  selector: '0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71'
  fn: deposit(uint256,uint256,address)
  says: the code has deposit
  for:
  - what
- id: no-1271
  bytecode: '0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: deposit-src
  source: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  file: contracts/TimeLockNonTransferablePool.sol
  lines:
  - 60
  - 68
  has: depositToken.safeTransferFrom(_msgSender(), address(this), _amount);
  says: in the verified copy, deposit is open to any caller and takes the caller's own deposit tokens
  for:
  - what
  - whose
- id: permit-src
  source: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: in the verified copy, permit requires the recovered signer to be the holder
  for:
  - notes
- id: bysig-src
  source: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 152
  has: address signer = ECDSA.recover(
  says: in the verified copy, delegateBySig recovers the signer with ECDSA
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c3cd6fe2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-19, dormant (supply 0; any VEE deposit reopens
    it); the copy in use 0x992b4ce4 gets its own row.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20Permit.sol:55-56) and delegateBySig (ERC20Votes.sol:152-159) beside approve/delegate; supply 0 with open deposit states the path dormant; no 1271"
  claims: "f0c5e506036272f5b48b78b3e7e75f16ee18633c639972b200f7734e884a81b7"
related: []
---

## What happens

This EVEE staking token lets a holder approve a spender and delegate votes by ECDSA signature, or by direct approve and delegate calls. Its supply is zero: nobody holds it, but anyone can deposit VEE. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71#code) has permit and delegateBySig and no ERC-1271 isValidSignature selector, so it never asks the holder's account.
- [The code](https://etherscan.io/address/0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71#code) also has direct approve and delegate functions that take no signature.

## Reviewer notes

### Mechanism

The address is unverified. Its runtime code has the same length as the copy 0x992b4ce4 (verified on Sourcify as TimeLockNonTransferablePool) and differs only in constructor immutables. In that source, permit (draft-ERC20Permit.sol line 55) recovers the signer with ECDSA and requires it to equal the holder (line 56); delegateBySig (ERC20Votes.sol line 152) recovers the signer and delegates that signer's votes (line 159). approve (ERC20.sol line 131) and delegate (ERC20Votes.sol line 136) act for the caller. deposit (TimeLockNonTransferablePool.sol lines 60-68) is open to anyone: it pulls the deposit token from the caller and mints shares to the receiver. At this address depositToken() is VEE and totalSupply() is 0, so no holder exists at the block and both paths act on nothing; a deposit by anyone reopens them. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the runtime code.
- Ruled out: funds at stake here: the address holds no ETH and no VEE at the block; Etherscan lists no token transfer to it and only its creation transaction (leads).
- Ruled out: copies: 0x992b4ce4aae948404d831b97aee23fe367a49505 (EVEE, same deployer, supply 205,036,188 EVEE, verified on Sourcify) and 0x0e1364fac4167259ba37cc186ef6ea267bb19428 (EFISHY, supply 0) run the same code with other immutables; 0x992b4ce4 is the copy in use and has no row of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

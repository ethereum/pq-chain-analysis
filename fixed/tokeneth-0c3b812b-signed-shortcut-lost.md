---
id: tokeneth-0c3b812b-signed-shortcut-lost
format: 2
title: TokenETH holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve and delegate
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  name: TokenETH
  code: verified
  code_url: https://etherscan.io/address/0x0c3b812b684575a7fb06acdb68627f5a9796cbd5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d13823b042cea0bfab5f3d99c1a48b0e5c8cfa8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 129
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dbs-recover
  source: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 154
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: dbs-signer
  source: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 161
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the recovered signer
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 135
  - 137
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: receive-mint
  source: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  file: src/TokenETH.sol
  line: 24
  has: _mintTokensForETH(msg.sender, msg.value);
  says: ETH sent to the contract mints the same amount of tokens to the sender
  for:
  - what
- id: refund-route
  source: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  file: src/TokenETH.sol
  lines:
  - 64
  - 65
  has: _refundETH(from, value);
  says: tokens sent to the contract's own address are refunded
  for:
  - what
- id: refund-pay
  source: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  file: src/TokenETH.sol
  line: 57
  has: '(bool success,) = recipient.call{value: amount}("");'
  says: the refund burns the tokens and pays the same amount of ETH to the holder
  for:
  - what
- id: yield-div
  source: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  file: src/ERC20Yield.sol
  line: 120
  has: uint256 intervalsPassed = (block.timestamp - lastUpdated) / params.interval;
  says: balanceOf, which both delegate paths read, divides by the yield interval
  for:
  - notes
- id: yield-setter
  source: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  file: src/ERC20Yield.sol
  line: 70
  has: function setDefaultYieldParams(int256 rate, uint256 interval) public onlyOwner {
  says: the owner sets the default yield interval
  for:
  - notes
- id: code
  code: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  is: contract
  says: the address holds contract code at the block
  for:
  - what
- id: no-proxy
  storage: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: supply
  call: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens are in circulation at the block
  for:
  - what
- id: yield-default
  call: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  fn: getYieldParams()(int256,uint256)
  is:
  - 0
  - 3600
  says: the default yield interval is 3,600 seconds, above zero, so the delegate paths can run
  for:
  - what
- id: owner
  call: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  fn: owner()(address)
  is: '0x9d13823b042cea0bfab5f3d99c1a48b0e5c8cfa8'
  says: the owner who can change the yield interval
  for:
  - notes
- id: permit-sel
  selector: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - notes
- id: dbs-sel
  selector: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - notes
- id: no-1271
  bytecode: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x0c3b812b684575a7fb06acdb68627f5a9796cbd5'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector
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
- who: r-0c3b812b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenETH, a standalone token set up by its own constructor (supply 0 at the block): permit and
    delegateBySig recover with ECDSA only, approve and delegate the twins; the yield interval is 3,600, so signed
    delegation is live. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA; approve and delegate direct; yield interval 3,600 read so delegation runs; supply 0 stated"
  claims: "d56a7fa8febbcd718f4932e5ec205d3dcbf3c4e0c7fa35e1590a7ad986144968"
related: []
---

## What happens

TokenETH mints a token per ETH sent and pays ETH back for tokens sent to it; it has no supply now. A holder approves or delegates by ECDSA signature or direct call; both signed paths are open. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0c3b812b684575a7fb06acdb68627f5a9796cbd5#code) recovers the signer with ECDSA and requires it to be the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x0c3b812b684575a7fb06acdb68627f5a9796cbd5#code) delegates the recovered signer's votes; approve and delegate do the same acts by a direct call.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol 44-67) checks the deadline, recovers the signer with ECDSA (line 61), requires it to equal the owner argument (62) and sets the allowance; approve (ERC20.sol 127-131) sets the caller's allowance directly. delegateBySig (Votes.sol 143-162) checks the expiry, recovers the signer (154), uses its nonce and delegates its votes (160-161); delegate (135-138) does the same for the caller. Both delegate paths read the holder's balance through balanceOf, which divides by the yield interval (ERC20Yield.sol 120); the default interval is 3,600 at the block (rate 0), and the owner (0x9d13…cfa8) can change it with setDefaultYieldParams (70-80, at least 3,600). No pause or other guard sits on either signed path. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: no isValidSignature in the source; selectors 1626ba7e and 20c13b0b are absent from the code.
- Ruled out: a proxy or implementation: the EIP-1967 slot is empty and the contract was set up by its own constructor; its supply is 0 and it holds no ETH at the block, which does not remove a card.
- Ruled out: another signed function: the only recoveries are permit and delegateBySig through ECDSA.recover; src/ has none of its own.
- Ruled out: a lock: holders exit by sending tokens to the contract, a direct call (TokenETH.sol 64-65), and approve and delegate need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

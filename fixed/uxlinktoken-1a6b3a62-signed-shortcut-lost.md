---
id: uxlinktoken-1a6b3a62-signed-shortcut-lost
format: 2
title: UXLINK holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  name: UXLINKToken
  code: verified
  code_url: https://etherscan.io/address/0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1#code
  copies: 1
value:
  usd: 254
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before minting, tell holders that permit and delegateBySig stop once their account takes real code; approve
  and delegate keep working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: dbs-recover
  source: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 176
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: dbs-delegate
  source: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 183
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of whoever signed
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 160
  - 161
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - evidence-2
- id: delegate-fn
  selector: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  fn: delegate(address)
  says: the code has delegate
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  fn: symbol()(string)
  is: UXLINK
  says: the token's symbol is UXLINK
  for:
  - what
- id: supply
  call: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  fn: totalSupply()(uint256)
  is: '0'
  says: no UXLINK token exists at the block
  for:
  - action
  - what
- id: no-checkpoints
  storage: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the total-supply checkpoint array is empty, so no mint or burn ever happened
  for:
  - what
- id: mint-fn
  source: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  file: contracts/uxlink/UXLINKToken.sol
  line: 21
  has: function mint(address _account, uint256 _amount) public onlyManager {
  says: a manager can mint
  for:
  - action
  - what
- id: manager-set
  source: '0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1'
  file: contracts/uxlink/UXLINKToken.sol
  line: 18
  has: setManager(msg.sender,true);
  says: the deployer is made a manager
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a6b3a62, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UXLINK permit and delegateBySig are ECDSA-only; approve and delegate work by direct call: INFORMATIONAL
    under PQ-19 (was LOW). Never minted at the block; a manager can still mint. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:64-65) and delegateBySig (ERC20Votes.sol:176,183) use ECDSA.recover, no 1271 selector in code; approve/delegate act for msg.sender; supply 0, mint onlyManager"
  claims: "f54982b3a3289db77a136817272bef25f76d56a0b04c1e30ee3ed339b028e008"
related: []
---

## What happens

The UXLINK token lets a holder approve a spender or delegate votes with an ECDSA signature, or by a direct call. A holder whose account takes real code loses only the signed way; an EIP-7702 delegation keeps working. No token has ever been minted here, but a manager can still mint.

## Evidence

- [permit](https://etherscan.io/address/0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1#code) recovers the signer with ECDSA and requires the holder; delegateBySig delegates for whoever signed.
- [approve and delegate](https://etherscan.io/address/0x1a6b3a62391eccaaa992ade44cd4afe6bec8cff1#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 49-68) recovers the signer with ECDSA.recover on line 64 and requires it to equal the named owner on line 65 before setting the allowance. delegateBySig (ERC20Votes.sol, lines 167-184) recovers the signer on line 176 and delegates that account's votes on line 183. approve (ERC20.sol, line 136-140) and delegate (ERC20Votes.sol, line 160-162) do the same for msg.sender with no signature. Neither isValidSignature selector is in the runtime code, so an account with real code is never asked. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers. totalSupply is 0 and the total-supply checkpoint array (slot 11) is empty, so no mint ever happened. mint (UXLINKToken.sol, line 21) is open to managers; the constructor made the deployer a manager (line 18) and setManager adds or removes them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a path closed for good: mint is open to any manager; the managers are a private mapping without events, and no read shows that none is left, so a manager is presumed able to mint.
- Ruled out: a break with nobody migrating: the code uses ECDSA.recover with all gas forwarded, no fixed gas amount; nothing at this address was called in the last 90 days.
- Ruled out: the USDT this address holds is not reachable through the signed paths: they only set allowances and delegations of UXLINK itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

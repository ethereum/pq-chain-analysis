---
id: stakedavail-3742f3fc-signed-shortcut-lost
format: 2
title: stAVAIL holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose permit; approve stays open to them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3742f3fcc56b2d46c7b8ca77c23be60cd43ca80a'
  name: StakedAvail
  project: deq-protocol
  code: verified
  code_url: https://etherscan.io/address/0x3ce617ef3bb29333fd24370a570036f237110e21#code
  proxy_of: '0x3ce617ef3bb29333fd24370a570036f237110e21'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1212cf47dde5b7b47472a1d1a3bf73bc3be5f005'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not permit, before moving an account to real
  code.
evidence_level: source
checks:
- id: impl
  storage: '0x3742f3fcc56b2d46c7b8ca77c23be60cd43ca80a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003ce617ef3bb29333fd24370a570036f237110e21'
  says: the proxy runs the StakedAvail implementation at 0x3ce617ef
  for:
  - notes
- id: name
  call: '0x3742f3fcc56b2d46c7b8ca77c23be60cd43ca80a'
  fn: name()(string)
  is: Staked Avail
  says: the token's name is Staked Avail
  for:
  - what
- id: supply
  call: '0x3742f3fcc56b2d46c7b8ca77c23be60cd43ca80a'
  fn: totalSupply()(uint256)
  is: '26926221897017564154030197'
  says: about 26.9 million stAVAIL are held by their holders at the block
  for:
  - whose
- id: unpaused
  call: '0x3742f3fcc56b2d46c7b8ca77c23be60cd43ca80a'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: gov
  call: '0x3742f3fcc56b2d46c7b8ca77c23be60cd43ca80a'
  fn: defaultAdmin()(address)
  is: '0x5F5A162488E23664b674924D71FdCA6C30D7D4B7'
  says: 'the proxy was initialized: its governance account is set'
  for:
  - notes
- id: author
  source: '0x3ce617ef3bb29333fd24370a570036f237110e21'
  file: src/StakedAvail.sol
  line: 21
  has: /// @author Deq Protocol
  says: the verified source names Deq Protocol as its author
  for:
  - project
- id: inherits
  source: '0x3ce617ef3bb29333fd24370a570036f237110e21'
  file: src/StakedAvail.sol
  line: 26
  has: ERC20PermitUpgradeable,
  says: StakedAvail inherits OpenZeppelin's permit
  for:
  - what
- id: permit-sel
  selector: '0x3ce617ef3bb29333fd24370a570036f237110e21'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has permit
  for:
  - what
- id: no-1271
  selector: '0x3ce617ef3bb29333fd24370a570036f237110e21'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code has no ERC-1271 isValidSignature
  for:
  - notes
- id: recover
  source: '0x3ce617ef3bb29333fd24370a570036f237110e21'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x3ce617ef3bb29333fd24370a570036f237110e21'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder whose allowance is set
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: set
  source: '0x3ce617ef3bb29333fd24370a570036f237110e21'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
- id: approve
  source: '0x3ce617ef3bb29333fd24370a570036f237110e21'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 159
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3742f3fc, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: stAVAIL: ECDSA-only permit, direct approve stays. PQ-19 migration notice, INFORMATIONAL (was
    LOW): nothing breaks unless a holder moves its account to real code; the direct call stays. Refuter agreed;
    check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner, approve is direct, no ERC-1271 path; the token is unpaused and initialized"
  claims: "f1c6df524ba5890b792af269c4f00d6d4a97a0a9524ce05cfb500e06dad682f5"
related: []
---

## What happens

Staked Avail (stAVAIL) is a staking token whose holders can approve a spender by calling approve or by signing a permit. Permit is checked with ECDSA only, so a holder whose account takes real code loses it; approve keeps working, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x3ce617ef3bb29333fd24370a570036f237110e21#code) recovers the signer with ECDSA and requires it to be the owner before setting the allowance.
- [approve](https://etherscan.io/address/0x3ce617ef3bb29333fd24370a570036f237110e21#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy to the StakedAvail implementation, which inherits ERC20PermitUpgradeable (OpenZeppelin v5). permit (ERC20PermitUpgradeable.sol, lines 49-72) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 66, which calls ecrecover), reverts unless it equals owner (line 67), then calls _approve(owner, spender, value) (line 71). There is no ERC-1271 branch. approve (ERC20Upgradeable.sol, lines 155-159) calls the same _approve for msg.sender. Neither path is gated by the pause; the token is not paused at the block and its supply is about 26.9 million stAVAIL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20PermitUpgradeable.sol lines 49-72), and the implementation's code holds no isValidSignature selector.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: a lost right: approve (ERC20Upgradeable.sol lines 155-159) sets the same allowance without a signature, so nothing is locked.
- Ruled out: mintWithPermit (StakedAvail.sol line 178): it calls the AVAIL token's permit inside try/catch and then transferFrom, so it checks the AVAIL token's signature, not this contract's; a staker can approve AVAIL directly and call mint. That is the AVAIL token's own row.
- Ruled out: an unused address: the proxy points at the implementation at the block, is initialized (default admin set) and reports a supply of about 26.9 million stAVAIL; the never-initialized proxy 0x0a5567b1 running the same code is a separate row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

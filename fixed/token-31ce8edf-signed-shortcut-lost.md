---
id: token-31ce8edf-signed-shortcut-lost
format: 2
title: nokSAFO holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31ce8edf6c90c887eb6e941f1c14c15fd4e364de'
  name: Token
  project: spiko
  code: verified
  code_url: https://etherscan.io/address/0xb9a1b9230b9fe4d9b42c28c075f73c4f8125d109#code
  proxy_of: '0xb9a1b9230b9fe4d9b42c28c075f73c4f8125d109'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xb9a1b9230b9fe4d9b42c28c075f73c4f8125d109'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb9a1b9230b9fe4d9b42c28c075f73c4f8125d109'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xb9a1b9230b9fe4d9b42c28c075f73c4f8125d109'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb9a1b9230b9fe4d9b42c28c075f73c4f8125d109'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: recover
  source: '0xb9a1b9230b9fe4d9b42c28c075f73c4f8125d109'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb9a1b9230b9fe4d9b42c28c075f73c4f8125d109'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb9a1b9230b9fe4d9b42c28c075f73c4f8125d109'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xb9a1b9230b9fe4d9b42c28c075f73c4f8125d109'
  file: contracts/token/Token.sol
  line: 18
  has: security@spiko.tech
  says: the verified token source names Spiko as its security contact
  for:
  - project
  - what
- id: symbol
  call: '0x31ce8edf6c90c887eb6e941f1c14c15fd4e364de'
  fn: symbol()(string)
  is: nokSAFO
  says: the token at this address is nokSAFO
  for:
  - what
- id: supply
  call: '0x31ce8edf6c90c887eb6e941f1c14c15fd4e364de'
  fn: totalSupply()(uint256)
  is: 0
  says: no nokSAFO is minted at the block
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
- who: r-31ce8edf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Spiko nokSAFO token proxy: OpenZeppelin ECDSA-only permit, so a holder with real code loses permit
    but approve stays open; supply 0 at the block. Relayed calls through the trusted forwarder 0x42db5a5a are that
    forwarder''s own issue. INFORMATIONAL PQ-19, project spiko from the source''s security contact. Refuter agreed;
    no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover to equal owner (ERC20PermitUpgradeable.sol:64-65), no isValidSignature path; approve (ERC20Upgradeable.sol:143-147) remains as the direct call"
  claims: "a414c95d9e0bd8c8c13e99f688e00c291d987881f4896ac78ab6b299edd9200e"
related: []
---

## What happens

Spiko's nokSAFO token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call; no tokens are minted at this block. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb9a1b9230b9fe4d9b42c28c075f73c4f8125d109#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb9a1b9230b9fe4d9b42c28c075f73c4f8125d109#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is Token (Spiko). permit (ERC20PermitUpgradeable.sol, lines 47-70) builds the EIP-712 digest, recovers the signer with ECDSA on line 64 and requires it to equal the holder on line 65 before setting the allowance. approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's own allowance; it does not pass through the transfer whitelist in _update, and pausing only affects _update. Nothing in the code calls the holder's account: neither isValidSignature selector is in the implementation. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function in this contract: only permit calls ECDSA.recover in the verified source; relayed calls arrive from the trusted forwarder 0x42db5a5af4d82e8ed42405dfa37278c360d923c3, which checks their signatures itself and is not this card's code.
- Ruled out: an unused address: the proxy is initialized at the block (symbol nokSAFO, name Spiko Amundi Overnight Swap Fund (NOK)), but totalSupply is 0, so no holder has anything to approve yet.
- Ruled out: a rated effect with nobody migrating: the contract gives the recovery no fixed gas amount (ECDSA.sol line 148 uses Solidity's ecrecover, which forwards all gas) and checks no signature another party already holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

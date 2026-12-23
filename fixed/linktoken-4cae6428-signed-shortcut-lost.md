---
id: linktoken-4cae6428-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit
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
  address: '0x4cae64282a66597813399d4863744fefeefaff57'
  name: LinkToken
  code: verified
  code_url: https://etherscan.io/address/0x4cae64282a66597813399d4863744fefeefaff57#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5c08594e0bd0e7bc45aa0547ee5653934f08ff33'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  source: '0x4cae64282a66597813399d4863744fefeefaff57'
  file: SLINK.sol
  line: 11
  has: contract LinkToken
  says: the contract is named LinkToken
  for:
  - notes
- id: recover
  source: '0x4cae64282a66597813399d4863744fefeefaff57'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4cae64282a66597813399d4863744fefeefaff57'
  file: ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x4cae64282a66597813399d4863744fefeefaff57'
  file: ERC20Permit.sol
  line: 53
  has: if (block.timestamp > deadline) {
  says: permit refuses a signature past its deadline
  for:
  - notes
- id: nonce
  source: '0x4cae64282a66597813399d4863744fefeefaff57'
  file: ERC20Permit.sol
  line: 57
  has: _useNonce(owner)
  says: permit spends the holder's nonce
  for:
  - notes
- id: approve-body
  source: '0x4cae64282a66597813399d4863744fefeefaff57'
  file: ERC20.sol
  lines:
  - 132
  - 135
  has: address owner = _msgSender(); _approve(owner, spender, value); return true;
  says: approve sets the caller's own allowance and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-scope
  source: '0x4cae64282a66597813399d4863744fefeefaff57'
  file: ERC20Pausable.sol
  line: 30
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause stops only token movements
  for:
  - notes
- id: no-1271
  bytecode: '0x4cae64282a66597813399d4863744fefeefaff57'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4cae64282a66597813399d4863744fefeefaff57'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x4cae64282a66597813399d4863744fefeefaff57'
  fn: totalSupply()(uint256)
  is: 999999999997999999798000000
  says: the token has a supply
  for:
  - what
- id: not-paused
  call: '0x4cae64282a66597813399d4863744fefeefaff57'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - notes
- id: permit-live
  call: '0x4cae64282a66597813399d4863744fefeefaff57'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0x021f72350201dc800460c105b606c358b8fd0fc96140e51945521f9beb742911'
  - '0x1f1f17abb919ea7a9cc9139dfa1efdc944880469b771f90cd16c909087a00742'
  is: []
  says: permit accepts a valid ECDSA signature of a holder
  for:
  - what
- id: approve-live
  call: '0x4cae64282a66597813399d4863744fefeefaff57'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: the same holder approves directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bad-plain
  call: '0x4cae64282a66597813399d4863744fefeefaff57'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0x021f72350201dc800460c105b606c358b8fd0fc96140e51945521f9beb742911'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0x4b800e46'
  says: with a wrong signature permit reverts as an invalid signer
  for:
  - what
- id: bad-stub
  call: '0x4cae64282a66597813399d4863744fefeefaff57'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0x021f72350201dc800460c105b606c358b8fd0fc96140e51945521f9beb742911'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: the same call still reverts when the holder's address has code that answers the ERC-1271 magic value
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x4cae6428, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit or signed route is ECDSA-only (no ERC-1271 branch: a same-call
    differential with and without code at the owner) while the direct call (approve, delegate or vote) still works;
    the card states its live or dormant state from the guards read; unverified code stays a candidate at bytecode
    level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer==owner (ERC20Permit.sol:61-62), no 1271 selector, bad-stub still reverts; approve (ERC20.sol:132-135) works; permit live, not paused"
  claims: "d2e2a0313b147810d200e5bae42adf4c3e0325d226763740934aeba3029e3952"
related: []
---

## What happens

The token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x4cae64282a66597813399d4863744fefeefaff57#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x4cae64282a66597813399d4863744fefeefaff57#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit recovers the signer (recover) and requires it to equal the holder (match), after the deadline (deadline) and nonce (nonce) steps. It runs for a valid signature (permit-live) and approve works from the same holder (approve-live). The code holds neither isValidSignature selector (no-1271, no-1271-legacy), and a holder address stubbed with code that answers the magic value changes nothing (bad-plain, bad-stub). Under EIP-8151 the recovery returns no address for an account with real code, so permit is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: no-1271, no-1271-legacy and bad-stub show none.
- Ruled out: a closed path: permit-live runs for a valid signature, not-paused reads false and pause-scope shows the pause touches only token movements.
- Ruled out: a dormant token: supply reads a non-zero supply at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

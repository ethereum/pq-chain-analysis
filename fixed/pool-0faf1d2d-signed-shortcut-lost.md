---
id: pool-0faf1d2d-signed-shortcut-lost
format: 2
title: Stargate Dai LP holders whose accounts take real code lose permit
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
  address: '0x0faf1d2d3ced330824de3b8200fc8dc6e397850d'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0x0faf1d2d3ced330824de3b8200fc8dc6e397850d#code
  copies: 13
  family: 11a7e6bbe8681cac6a0afa602401cfbd
  upgradeable: 'no'
value:
  usd: 2672
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x0faf1d2d3ced330824de3b8200fc8dc6e397850d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0faf1d2d3ced330824de3b8200fc8dc6e397850d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x0faf1d2d3ced330824de3b8200fc8dc6e397850d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x0faf1d2d3ced330824de3b8200fc8dc6e397850d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x0faf1d2d3ced330824de3b8200fc8dc6e397850d'
  file: contracts/LPTokenERC20.sol
  line: 81
  has: function approve(address spender, uint256 value)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: recover
  source: '0x0faf1d2d3ced330824de3b8200fc8dc6e397850d'
  file: contracts/LPTokenERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0faf1d2d3ced330824de3b8200fc8dc6e397850d'
  file: contracts/LPTokenERC20.sol
  line: 131
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "Bridge: INVALID_SIGNATURE");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0x0faf1d2d3ced330824de3b8200fc8dc6e397850d'
  fn: totalSupply()(uint256)
  is: 4374926598
  says: 'the token has a supply at this address: it is in use here'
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
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (LPTokenERC20.sol:130-131), no ERC-1271 selector, direct approve at line 81 remains; token in use (supply 4374926598); no other card."
  claims: "af4aea90df1ad2a556eca67116b4c6fe6ce0616257a92ec6ec83a53f942b945c"
related: []
---

## What happens

The Dai LP token (S*DAI) lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0faf1d2d3ced330824de3b8200fc8dc6e397850d#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x0faf1d2d3ced330824de3b8200fc8dc6e397850d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/LPTokenERC20.sol, line 113) recovers the signer with ecrecover on line 130 and requires it to equal the holder (line 131) before setting the allowance. approve (line 81) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in this code.
- Ruled out: unused copy: totalSupply() is nonzero at this address.
- Ruled out: parent card's facts not reused: this deployment has its own name, symbol and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

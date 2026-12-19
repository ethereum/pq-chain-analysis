---
id: pool-430ebff5-signed-shortcut-lost
format: 2
title: Tether LP token holders whose accounts take real code lose permit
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
  address: '0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d#code
  copies: 13
  family: 11a7e6bbe8681cac6a0afa602401cfbd
  upgradeable: 'no'
value:
  usd: 5844
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d'
  fn: name()(string)
  is: Tether USD-LP
  says: the token is named Tether USD-LP
  for:
  - what
- id: no-1271
  bytecode: '0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d'
  file: contracts/LPTokenERC20.sol
  line: 113
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d'
  file: contracts/LPTokenERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d'
  file: contracts/LPTokenERC20.sol
  line: 81
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: match
  source: '0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d'
  file: contracts/LPTokenERC20.sol
  line: 131
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "Bridge: INVALID_SIGNATURE");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply-old
  call: '0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d'
  fn: totalSupply()(uint256)
  at: 25000000
  is: 5965171993
  says: the supply at block 25,000,000
  for:
  - what
- id: supply
  call: '0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d'
  fn: totalSupply()(uint256)
  is: 5805604558
  says: the supply at the pinned block differs, so the token moved since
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (LPTokenERC20.sol:130-131) beside a direct approve (line 81); no ERC-1271 selector in the code; supply moved after block 25M"
  claims: "c2a3f669e60c343474cf4a82f84d83fda0c4709ef30aba4588e42fb2b3554e4d"
related: []
---

## What happens

The Tether LP token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply changed after block 25,000,000, so it is in use.

## Evidence

- [permit](https://etherscan.io/address/0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x430ebff5e3e80a6c58e7e6ada1d90f5c28aa116d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/LPTokenERC20.sol, line 113) builds its digest and recovers the signer on line 130; the recovered address must equal the holder (line 131) before the allowance is set. approve (line 81) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code and permit has no such branch.
- Ruled out: an unused copy: totalSupply() differs between blocks 25,000,000 and 26,438,999.
- Ruled out: same code as the filed Metis card: this deployment's code hash differs from that card's address, so every fact here is read at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: jdola-6f80a22a-signed-shortcut-lost
format: 2
title: Junior Dola holders whose accounts take real code lose permit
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
  address: '0x6f80a22a57c7f0257094ea8d426af3f747defbc7'
  name: JDola
  code: verified
  code_url: https://etherscan.io/address/0x6f80a22a57c7f0257094ea8d426af3f747defbc7#code
  copies: 4
  family: 302bc1bff7acef3451d060ff91eefd37
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x6f80a22a57c7f0257094ea8d426af3f747defbc7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6f80a22a57c7f0257094ea8d426af3f747defbc7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x6f80a22a57c7f0257094ea8d426af3f747defbc7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x6f80a22a57c7f0257094ea8d426af3f747defbc7'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x6f80a22a57c7f0257094ea8d426af3f747defbc7'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x6f80a22a57c7f0257094ea8d426af3f747defbc7'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x6f80a22a57c7f0257094ea8d426af3f747defbc7'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: match
  source: '0x6f80a22a57c7f0257094ea8d426af3f747defbc7'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0x6f80a22a57c7f0257094ea8d426af3f747defbc7'
  fn: totalSupply()(uint256)
  is: '154372810252816628553932'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x6f80a22a57c7f0257094ea8d426af3f747defbc7'
  fn: symbol()(string)
  is: jrDOLA
  says: the token's symbol is jrDOLA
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner match (ERC20.sol:130,154); no ERC-1271 selector; direct approve (line 68) remains, so PQ-19 fits."
  claims: "ef7355228b7d98365026efca0e2b3e44961f48adea68043d344076dde3100c80"
related: []
---

## What happens

The Junior Dola token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6f80a22a57c7f0257094ea8d426af3f747defbc7#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6f80a22a57c7f0257094ea8d426af3f747defbc7#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, line 116) builds its digest and recovers the signer on line 130; the recovered address must equal the holder (line 154) before the allowance is set. approve (line 68) sets the caller's own allowance. Neither isValidSignature selector is in the deployed code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the deployed code.
- Ruled out: an unused copy: totalSupply() here is nonzero at the block; it differs from the parent card's token supply and name, so this is its own deployment (same symbol jrDOLA, runtime code hash differs from the parent's).
- Ruled out: another signed function: the source has only permit as a recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

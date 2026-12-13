---
id: fewwrappedtoken-51d05c51-signed-shortcut-lost
format: 2
title: fwGOOGLon holders whose accounts take real code lose permit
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
  address: '0x51d05c51c07077e74c613e2151d7daef15b9605d'
  name: FewWrappedToken
  code: verified
  code_url: https://etherscan.io/address/0x51d05c51c07077e74c613e2151d7daef15b9605d#code
  copies: 84
  family: c4951830efa7c69e363474d0cb69227b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x51d05c51c07077e74c613e2151d7daef15b9605d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x51d05c51c07077e74c613e2151d7daef15b9605d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x51d05c51c07077e74c613e2151d7daef15b9605d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x51d05c51c07077e74c613e2151d7daef15b9605d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x51d05c51c07077e74c613e2151d7daef15b9605d'
  file: contracts/FewWrappedToken.sol
  line: 124
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x51d05c51c07077e74c613e2151d7daef15b9605d'
  file: contracts/FewWrappedToken.sol
  line: 97
  has: function approve(address spender, uint value)
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: match
  source: '0x51d05c51c07077e74c613e2151d7daef15b9605d'
  file: contracts/FewWrappedToken.sol
  line: 125
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''Few: INVALID_SIGNATURE'');'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0x51d05c51c07077e74c613e2151d7daef15b9605d'
  fn: totalSupply()(uint256)
  is: '6244658312808505393882'
  says: the token has a supply at the pinned block
  for:
  - what
- id: supply-old
  call: '0x51d05c51c07077e74c613e2151d7daef15b9605d'
  fn: totalSupply()(uint256)
  is: '6000000254763264457866'
  at: 25000000
  says: the supply was different at block 25,000,000
  for:
  - what
- id: symbol
  call: '0x51d05c51c07077e74c613e2151d7daef15b9605d'
  fn: symbol()(string)
  is: fwGOOGLon
  says: the token's symbol is fwGOOGLon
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (FewWrappedToken.sol:124-125) with no ERC-1271 selector; direct approve at line 97 remains, matching PQ-19."
  claims: "6fbbea6860eab254ae25a4084c63cc7cf28319bfc17a5392a61bd2e8603a0883"
related: []
---

## What happens

The fwGOOGLon token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The supply is 6.2e21 base units and moved since block 25,000,000.

## Evidence

- [permit](https://etherscan.io/address/0x51d05c51c07077e74c613e2151d7daef15b9605d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x51d05c51c07077e74c613e2151d7daef15b9605d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/FewWrappedToken.sol, line 115) builds its digest and recovers the signer on line 124; the recovered address must equal the holder (line 125) before the allowance is set. approve (line 97) sets the caller's own allowance. Neither isValidSignature selector is present, so the holder's account is never asked. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() differs between blocks 25,000,000 and 26,438,999, so the token is in use here.
- Ruled out: a different product from the parent (fwSOL at another address): this one is fwGOOGLon, with its own supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

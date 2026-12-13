---
id: boringvault-2da04ca5-signed-shortcut-lost
format: 2
title: aprimeUSD holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2da04ca581a0083edfadaf767c41c657c3b9b505'
  name: BoringVault
  code: verified
  code_url: https://etherscan.io/address/0x2da04ca581a0083edfadaf767c41c657c3b9b505#code
  copies: 27
  family: 94042787139162a3d7728d64a19688f5
  upgradeable: 'no'
  admin: '0xcfec3cd48bf8b9f78ba2a1089f3f10dbc7cf5b77'
value:
  usd: 12811
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x2da04ca581a0083edfadaf767c41c657c3b9b505'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x2da04ca581a0083edfadaf767c41c657c3b9b505'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
- id: permit-fn
  selector: '0x2da04ca581a0083edfadaf767c41c657c3b9b505'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: approve-fn
  selector: '0x2da04ca581a0083edfadaf767c41c657c3b9b505'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x2da04ca581a0083edfadaf767c41c657c3b9b505'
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
  source: '0x2da04ca581a0083edfadaf767c41c657c3b9b505'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: function approve
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: match
  source: '0x2da04ca581a0083edfadaf767c41c657c3b9b505'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: recoveredAddress == owner
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x2da04ca581a0083edfadaf767c41c657c3b9b505'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the pinned block
  for:
  - what
- id: supply-earlier
  call: '0x2da04ca581a0083edfadaf767c41c657c3b9b505'
  fn: totalSupply()(uint256)
  at: 26200000
  is: '0'
  says: the supply was also zero at block 26,200,000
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires recoveredAddress == owner (ERC20.sol:130,154); direct approve at line 68; no isValidSignature in source; matches PQ-19."
  claims: "9072d9dae9255e4c418dd2e89da9b751b1a7a674a250791f8978125570327f4d"
related: []
---

## What happens

The aprimeUSD vault token lets a holder approve with an ECDSA permit or a direct approve. Its supply is zero, so nobody holds it until the vault mints again. A holder whose account takes real code then loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2da04ca581a0083edfadaf767c41c657c3b9b505#code) recovers the signer with ECDSA and requires it to equal the holder.
- [approve](https://etherscan.io/address/0x2da04ca581a0083edfadaf767c41c657c3b9b505#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (solmate ERC20.sol, line 116) recovers the signer on line 130 and requires it to equal the holder (line 154) before setting the allowance. approve (line 68) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 27 addresses run this code.
- Ruled out: an ERC-1271 path: neither selector is in the runtime code.
- Ruled out: a live supply: totalSupply is 0 at the pinned block and at block 26,200,000, so this deployment is idle; its owner and authority are contracts with code, so minting through enter could restart it (who may call enter is not shown here).

### Questions

- Who may call enter on the vault's authority, and why is the supply zero? Not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

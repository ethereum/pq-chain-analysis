---
id: boringvault-170d847a-signed-shortcut-lost
format: 2
title: unifiBTC holders whose accounts take real code lose permit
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
  address: '0x170d847a8320f3b6a77ee15b0cae430e3ec933a0'
  name: BoringVault
  code: verified
  code_url: https://etherscan.io/address/0x170d847a8320f3b6a77ee15b0cae430e3ec933a0#code
  copies: 31
  family: 2155ee7947b2cf0419386c1a12c63252
  upgradeable: 'no'
  admin: '0x0000000000417626ef34d62c4dc189b021603f2f'
value:
  usd: 1229
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x170d847a8320f3b6a77ee15b0cae430e3ec933a0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x170d847a8320f3b6a77ee15b0cae430e3ec933a0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x170d847a8320f3b6a77ee15b0cae430e3ec933a0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x170d847a8320f3b6a77ee15b0cae430e3ec933a0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x170d847a8320f3b6a77ee15b0cae430e3ec933a0'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x170d847a8320f3b6a77ee15b0cae430e3ec933a0'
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
  source: '0x170d847a8320f3b6a77ee15b0cae430e3ec933a0'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: function approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x170d847a8320f3b6a77ee15b0cae430e3ec933a0'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x170d847a8320f3b6a77ee15b0cae430e3ec933a0'
  fn: totalSupply()(uint256)
  is: '1550764'
  says: the token has a supply at this address
  for:
  - what
- id: supply-earlier
  call: '0x170d847a8320f3b6a77ee15b0cae430e3ec933a0'
  fn: totalSupply()(uint256)
  at: 25000000
  is: '391818116'
  says: the supply was larger earlier, so it moved
  for:
  - what
- id: symbol
  call: '0x170d847a8320f3b6a77ee15b0cae430e3ec933a0'
  fn: symbol()(string)
  is: unifiBTC
  says: the token's symbol is unifiBTC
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (ERC20.sol:130) and requires owner match (:154), no ERC-1271; direct approve (:68) remains, as PQ-19 describes."
  claims: "b46fdd486dca723be658a9534e6821247f8e6db70a792f2c05b9c1d7df803eb1"
related: []
---

## What happens

The unifiBTC token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x170d847a8320f3b6a77ee15b0cae430e3ec933a0#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x170d847a8320f3b6a77ee15b0cae430e3ec933a0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, line 116) recovers the signer on line 130; the recovered address must equal the holder (line 154) before the allowance is set. approve (line 68) sets the caller's own allowance. No isValidSignature selector is in the code, so the holder's account is never asked. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 31 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code.
- Ruled out: an unused copy: totalSupply() reads 391,818,116 at block 25,000,000 and 1,550,764 at the pinned block, so the supply moved and the token is in use here.
- Ruled out: this deployment differs from the parent card's nTBILL: name and symbol here are Unifi BTC / unifiBTC; the code is the same BoringVault family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

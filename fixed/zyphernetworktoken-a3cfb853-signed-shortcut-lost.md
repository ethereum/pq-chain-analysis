---
id: zyphernetworktoken-a3cfb853-signed-shortcut-lost
format: 2
title: POP holders whose accounts take real code lose permit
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
  address: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  name: ZypherNetworkToken
  code: verified
  code_url: https://etherscan.io/address/0xa3cfb853339b77f385b994799b015cb04b208fe6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x765b570a2e673de9095e1593f8853791955a1707'
value:
  usd: 944
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 127
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  file: contracts/ZypherNetworkToken.sol
  line: 19
  has: function mint(address to, uint256 amount) external onlyOwner {
  says: the owner can mint
  for:
  - what
- id: supply
  call: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - what
- id: owner
  call: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  fn: owner()(address)
  is: '0x765b570a2e673DE9095E1593f8853791955A1707'
  says: the owner is this address
  for:
  - what
- id: owner-code
  code: '0x765b570a2e673de9095e1593f8853791955a1707'
  is: contract
  says: the owner is a contract, not a plain account
  for:
  - what
- id: symbol
  call: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  fn: symbol()(string)
  is: POP
  says: the token's symbol is POP
  for:
  - what
- id: supply-earlier
  call: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  fn: totalSupply()(uint256)
  is: '0'
  at: 24000000
  says: no supply at block 24,000,000 either
  for:
  - what
- id: owner-same-earlier
  call: '0xa3cfb853339b77f385b994799b015cb04b208fe6'
  fn: owner()(address)
  is: '0x765b570a2e673DE9095E1593f8853791955A1707'
  at: 24000000
  says: the owner is the same contract at block 24,000,000
  for:
  - what
- id: owner-safe-nonce-now
  call: '0x765b570a2e673de9095e1593f8853791955a1707'
  fn: nonce()(uint256)
  is: '0'
  says: the owner Safe has executed no transaction at the block
  for:
  - what
- id: owner-safe-nonce-earlier
  call: '0x765b570a2e673de9095e1593f8853791955a1707'
  fn: nonce()(uint256)
  is: '0'
  at: 24000000
  says: nor at block 24,000,000
  for:
  - what
- id: owner-safe-threshold
  call: '0x765b570a2e673de9095e1593f8853791955a1707'
  fn: getThreshold()(uint256)
  is: '1'
  says: the owner Safe is initialized with threshold 1, so it can act
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a3cfb853, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the card must say the token is dormant: supply 0 at the block and at 24,000,000, owner
    Safe nonce 0 at both (it has executed nothing), though the Safe (threshold 1) could still mint (the card was
    edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: POP holders whose accounts take real code lose permit. The POP token lets a holder approve a spender
    with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; a 7702 delegation
    keeps working. Supply is zero, as at block 24M; its owner Safe has executed nothing but can still mint. Filed
    INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter: disagree. Refuter''s objection
    applied.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol:61-62 recovers by ECDSA only, no isValidSignature selector, approve direct; checks pass, no duplicate."
  claims: "a9a2020f625303915d63b18c1ac47981d55b6cba26f3c4888c3ea6b451d1df67"
related: []
---

## What happens

The POP token lets a holder approve a spender with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; a 7702 delegation keeps working. Supply is zero, as at block 24M; its owner Safe has executed nothing but can still mint.

## Evidence

- [permit](https://etherscan.io/address/0xa3cfb853339b77f385b994799b015cb04b208fe6#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xa3cfb853339b77f385b994799b015cb04b208fe6#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

ERC20Permit.permit (OpenZeppelin Contracts 5.1.0, line 61) recovers the signer with ECDSA.recover and line 62 requires it to equal the holder before _approve sets the allowance. ERC20.approve (line 127) sets the caller's own allowance. Neither isValidSignature selector is in the deployed code, so a holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. At the block totalSupply is 0 and the contract has had no calls in 90 days; the owner (a contract) can mint up to the 1e28 cap through mint (line 19), so the token can still start.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and permit has no such branch.
- Ruled out: another signed function: the only recovery is permit's ECDSA.recover; the signature hash is the token's EIP-712 domain.
- Ruled out: closed for good: supply is zero, but the owner is a contract that can call mint, and the token is not upgradeable, so it is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

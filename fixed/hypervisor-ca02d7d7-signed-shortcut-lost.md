---
id: hypervisor-ca02d7d7-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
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
  address: '0xca02d7d726eff80e391fa62ad65676b19e994c94'
  name: Hypervisor
  code: verified
  code_url: https://etherscan.io/address/0xca02d7d726eff80e391fa62ad65676b19e994c94#code
  copies: 13
  family: ca32b0e783819b2f6a9a30ed7eca9f9f
  upgradeable: 'no'
  admin: '0x5a6eade27773eab2e4038ec7cf388781eca02f63'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xca02d7d726eff80e391fa62ad65676b19e994c94'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  line: 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0xca02d7d726eff80e391fa62ad65676b19e994c94'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  line: 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
- id: approve-body
  source: '0xca02d7d726eff80e391fa62ad65676b19e994c94'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 134
  - 135
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the allowance from the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xca02d7d726eff80e391fa62ad65676b19e994c94'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xca02d7d726eff80e391fa62ad65676b19e994c94'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xca02d7d726eff80e391fa62ad65676b19e994c94'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: supply-before
  call: '0xca02d7d726eff80e391fa62ad65676b19e994c94'
  fn: totalSupply()(uint256)
  is: '300000000000000'
  at: 23000000
  says: shares existed at block 23,000,000
  for:
  - what
- id: whitelist
  call: '0xca02d7d726eff80e391fa62ad65676b19e994c94'
  fn: whitelistedAddress()(address)
  is: '0x25cB64Aa24f560A0719e92F4EBFf2876f0dA4267'
  says: a deposit address is whitelisted at the block
  for:
  - what
- id: wl-src
  source: '0xca02d7d726eff80e391fa62ad65676b19e994c94'
  file: contracts/Hypervisor.sol
  line: 116
  has: require(msg.sender == whitelistedAddress, "WHE");
  says: deposit accepts only the whitelisted address
  for:
  - what
- id: mint-src
  source: '0xca02d7d726eff80e391fa62ad65676b19e994c94'
  file: contracts/Hypervisor.sol
  line: 158
  has: _mint(to, shares);
  says: deposit mints shares
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ca02d7d7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Hypervisor vault (verified): permit recovers with ECDSA only and never asks the owner''s code, approve
    open; idle (totalSupply 0 at the block and 3e14 at block 23,000,000), the whitelisted depositor can still mint
    and the owner can change it, so not closed; the old label does not match the contract and is left out; whose
    and project unestablished. INFORMATIONAL PQ-19; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol:57-58 recovers and requires owner; approve at ERC20.sol:134 is direct; no 1271; all checks ok"
  claims: "fd9fd5dbe621ce694dead08e19c7369c9092a976f1ce362883c79cf88f130666"
related: []
---

## What happens

The vault's share token takes an ECDSA-signed permit or a direct approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No shares exist at the block; the whitelisted depositor can mint again.

## Evidence

- [permit](https://etherscan.io/address/0xca02d7d726eff80e391fa62ad65676b19e994c94#code) recovers the signer with ECDSA and requires it to equal the owner; no ERC-1271 fallback.
- [approve](https://etherscan.io/address/0xca02d7d726eff80e391fa62ad65676b19e994c94#code) is a direct call of the holder that sets the allowance with no signature.

## Reviewer notes

### Mechanism

Hypervisor inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol, lines 40-62) builds the typed hash, recovers the signer with ECDSA.recover and requires it to equal the owner argument, then approves. The code never asks an owner that has code. Under EIP-8151 a holder whose account takes real code recovers nothing, so permit reverts for it. approve (ERC20.sol, line 134) sets the allowance from the caller, so the same act stays open. Idle: totalSupply is 0 at the block (it was 3e14 at block 23,000,000); deposit mints shares only for msg.sender == whitelistedAddress, which the owner can set or clear.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: ERC-1271: permit never asks the owner's code (ERC20Permit.sol lines 57-58); the bytecode holds neither isValidSignature selector.
- Ruled out: path closed for good: the whitelisted depositor can still call deposit, and the owner can change that address (Hypervisor.sol lines 116, 658-665), so the supply can come back.
- Ruled out: not a proxy: the scaffold found no proxy slots and no delegate call; this address runs its own code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

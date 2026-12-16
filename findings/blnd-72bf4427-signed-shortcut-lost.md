---
id: blnd-72bf4427-signed-shortcut-lost
format: 2
title: Blender holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose permit and delegateBySig; approve and delegate
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72bf4427d6f433f6ee0229f2d81c267299aed9d1'
  name: Blnd
  code: verified
  code_url: https://etherscan.io/address/0x72bf4427d6f433f6ee0229f2d81c267299aed9d1#code
  copies: 2
  family: fd095ca01909b6b1c7fdd1dc07b37b0a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate directly once their accounts take real code, since signed permits
  stop working.
evidence_level: source
checks:
- id: name
  call: '0x72bf4427d6f433f6ee0229f2d81c267299aed9d1'
  fn: name()(string)
  is: Blender
  says: the token is named Blender
  for:
  - what
- id: supply
  call: '0x72bf4427d6f433f6ee0229f2d81c267299aed9d1'
  fn: totalSupply()(uint256)
  is: '420000000000000000000000000'
  says: 420 million BLND exist at the block
  for:
  - notes
- id: permit-rec
  source: '0x72bf4427d6f433f6ee0229f2d81c267299aed9d1'
  file: Blnd.sol
  line: 389
  has: address signatory = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x72bf4427d6f433f6ee0229f2d81c267299aed9d1'
  file: Blnd.sol
  line: 391
  has: 'require(signatory == owner, "Blnd::permit: unauthorized");'
  says: permit requires the recovered address to equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: deleg-rec
  source: '0x72bf4427d6f433f6ee0229f2d81c267299aed9d1'
  file: Blnd.sol
  line: 496
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - what
- id: deleg-use
  source: '0x72bf4427d6f433f6ee0229f2d81c267299aed9d1'
  file: Blnd.sol
  line: 506
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates the votes of the recovered address
  for:
  - what
- id: approve
  source: '0x72bf4427d6f433f6ee0229f2d81c267299aed9d1'
  file: Blnd.sol
  line: 336
  has: _allowances[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x72bf4427d6f433f6ee0229f2d81c267299aed9d1'
  file: Blnd.sol
  line: 462
  has: return _delegate(msg.sender, delegatee);
  says: delegate moves the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x72bf4427d6f433f6ee0229f2d81c267299aed9d1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token never asks an account with code through ERC-1271
  for:
  - action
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
- who: r-72bf4427, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Blender (BLND) permit (line 391) and delegateBySig (498) ECDSA-only, approve (336)
    and delegate (462) open. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: blnd-72bf4427-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "c80dff1bc5b9a21de055ffed04c340ed8ceb13cec59a3b078fb9723254d364aa"
related: []
---

## What happens

The Blender (BLND) token lets a holder approve a spender or delegate votes with an ECDSA signature. If a holder's account takes real code, permit and delegateBySig fail for it; an EIP-7702 delegation keeps working. The holder can still call approve and delegate itself.

## Evidence

- [permit](https://etherscan.io/address/0x72bf4427d6f433f6ee0229f2d81c267299aed9d1#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve and delegate](https://etherscan.io/address/0x72bf4427d6f433f6ee0229f2d81c267299aed9d1#code) act for the caller itself, with no signature.

## Reviewer notes

### Mechanism

permit (lines 352-397) builds an EIP-712 digest, recovers the signer with ecrecover (line 389), requires it to equal the owner argument (line 391) and sets the owner's allowance (line 394). delegateBySig (lines 474-507) recovers the signer (line 496), checks its nonce and delegates its votes (line 506). Under EIP-8151 ecrecover returns nothing for an account with real code, so both revert for such holders. approve (line 336) and delegate (line 462) act for msg.sender and need no signature. The contract has no ERC-1271 path. Not a proxy; no owner; the minter (a contract) can only mint and change the minter, it cannot change the signed paths. Total supply at the block is 420,000,000 BLND; the contract itself holds no ETH or priced tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the runtime code has no isValidSignature selector, and the source calls only ecrecover.
- Ruled out: a fixed gas amount for the recovery: both recoveries are Solidity ecrecover calls that forward all gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a signature another party holds and acts on later: a permit or delegation takes effect when submitted; the holder can always re-approve or re-delegate directly.
- Ruled out: an upgrade path: the code has no DELEGATECALL and no owner, so the signed paths cannot be changed; holders keep the direct paths.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

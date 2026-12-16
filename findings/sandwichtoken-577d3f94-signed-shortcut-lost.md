---
id: sandwichtoken-577d3f94-signed-shortcut-lost
format: 2
title: SWH holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct delegate
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  name: SandwichToken
  code: verified
  code_url: https://etherscan.io/address/0x577d3f944020f3a30423a884fabfa58edc0de110#code
  copies: 2
  family: b784166454a6eb9ed2000ca17c19207a
  upgradeable: 'no'
  admin: '0xa97815506e7697b24a68a8edce3e09fa799d8f6b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: token
  source: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  file: SandwichToken.sol
  line: 801
  has: contract SandwichToken is ERC20("SandwichToken", "SWH"), Ownable {
  says: the token is SandwichToken, symbol SWH
  for:
  - what
- id: bysig-body
  source: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  file: SandwichToken.sol
  line: 879
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - evidence-1
  - what
- id: bysig-recover
  source: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  file: SandwichToken.sol
  line: 915
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-guards
  source: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  file: SandwichToken.sol
  lines:
  - 916
  - 918
  has: 'require(now <= expiry, "SANDWICH::delegateBySig: signature expired");'
  says: the signed path checks only a non-zero signer, its nonce and the expiry
  for:
  - what
- id: bysig-acts
  source: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  file: SandwichToken.sol
  line: 919
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
  - what
- id: delegate-body
  source: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  file: SandwichToken.sol
  lines:
  - 866
  - 867
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: votes
  source: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  file: SandwichToken.sol
  line: 933
  has: 'return nCheckpoints > 0 ? checkpoints[account][nCheckpoints - 1].votes : 0;'
  says: getCurrentVotes reads the checkpoints delegation writes
  for:
  - what
- id: code
  code: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  is: contract
  says: the token's code is present at the block
  for:
  - what
- id: bysig-fn
  selector: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  has: 630b135d3f60e11b
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x577d3f944020f3a30423a884fabfa58edc0de110'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000
  says: the token has a supply of 10^24 base units at this address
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
- who: r-577d3f94, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-119, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): SandwichToken''s delegateBySig recovers
    the holder with ECDSA only; delegate does the same directly. Live (nonce and expiry only). Reader correction
    after the card check: the notes said the owner''s functions are only mint and burn; they also include transferring
    and giving up ownership (lines 786, 777), none on the signed path. The refuter agreed; the card check accepted
    the corrected card.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover only (SandwichToken.sol:915-919, no 1271 bytes) and has no guard but nonce/expiry; delegate (866-867) stays as the direct path"
  claims: "4d8162a4d63a528907e328897ea63929883a25e0dfd417b6728f32432facc42c"
related: []
---

## What happens

The SWH token lets a holder delegate its votes by an ECDSA-signed message or by a direct delegate call. Signed delegation stops for a holder whose account takes real code; an EIP-7702 delegation keeps working. The signed path checks only the signature, its nonce and its expiry, so it is live.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x577d3f944020f3a30423a884fabfa58edc0de110#code) recovers the signer with ECDSA and delegates that signer's votes; it never asks the signer's account.
- [delegate](https://etherscan.io/address/0x577d3f944020f3a30423a884fabfa58edc0de110#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

delegateBySig (SandwichToken.sol, line 879) builds an EIP-712 digest, recovers the signer with ecrecover on line 915, requires a non-zero result, the signer's next nonce and an unexpired signature (lines 916-918), and delegates the signer's votes on line 919. delegate (lines 866-867) delegates the caller's own votes. getCurrentVotes (line 933) reads the checkpoints these functions write. No contract state, pause or owner setting sits on the signed path; the owner's functions are mint and burn (lines 803, 809) and transferring or giving up ownership (lines 786, 777), none of which touches the signed path. Under EIP-8151 the recovery returns no address for an account with real code, so line 916 rejects its signature; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for signers with code: the source has no isValidSignature, and neither selector (nor its shifted form, 0x0b135d3f shifted left) is in the code.
- Ruled out: another signed function: line 915 is the only ecrecover in the source and no ECDSA library is included.
- Ruled out: an implementation not in use: the token is set up by its constructors (no initializer) and totalSupply() is 10^24 base units at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

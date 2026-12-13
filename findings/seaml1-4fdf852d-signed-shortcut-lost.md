---
id: seaml1-4fdf852d-signed-shortcut-lost
format: 2
title: SEAM holders on Ethereum whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to approve, and only by moving its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  name: SeamL1
  project: seamless-protocol
  code: verified
  code_url: https://etherscan.io/address/0x4fdf852d7ce01b1594d38808be5cca9812417708#code
  copies: 2
  family: 2c2db1909cf163e68794d31d7f65cdb8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: deadline
  source: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 52
  - 55
  has: if (block.timestamp > deadline) {
  says: permit's only guard besides the signature is the signer's own deadline
  for:
  - what
- id: recover
  source: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 63
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 135
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
- id: only-bridge
  source: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  file: src/SeamL1.sol
  lines:
  - 36
  - 52
  has: if (msg.sender != bridge) revert NotBridge();
  says: mint is open only to the bridge
  for:
  - evidence-3
  - what
- id: bridge
  call: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  fn: bridge()(address)
  is: '0x99C9fc46f92E8a1c0deC1b1747d010903E884bE1'
  says: the bridge allowed to mint
  for:
  - evidence-3
  - what
- id: supply
  call: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at this address at the block
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  fn: symbol()(string)
  is: SEAM
  says: the token's symbol is SEAM
  for:
  - what
- id: team
  source: '0x4fdf852d7ce01b1594d38808be5cca9812417708'
  file: src/SeamL1.sol
  line: 11
  has: '@author Seamless Protocol'
  says: the verified source names Seamless Protocol as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4fdf852d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The SEAM token SeamL1 0x4fdf852d accepts permit only on an ECDSA signature
    of the holder (ERC20Permit.sol lines 61-63), with no ERC-1271 path, while approve works directly (ERC20.sol
    lines 132-135): PQ-19, INFORMATIONAL. Permit is live (no pause or owner; only the signer''s deadline); supply
    is 0 at the block and only the fixed bridge 0x99C9...4bE1 can mint. The refuter agreed with no objections, noting
    the bridge''s remote token may be on another L2, so nothing may ever be minted here; that changes no sentence.
    No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and requires signer == owner (ERC20Permit.sol:61-62), no 1271 path; approve (ERC20.sol:132-135) stays; supply 0, bridge-only mint, permit unguarded"
  claims: "b25fc69758a634682b24a1004fa65f2b88c1a3b3505b37c0dea881d1a1430d23"
- who: "skylenet:T-01a2634b-b3f1-7685-a800-e7ef96381b10, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is OpenZeppelin ERC20Permit with the signer required to equal the holder; direct approve remains; both isValidSignature selectors absent; supply is 0 and mint is bridge-only"
  claims: "b25fc69758a634682b24a1004fa65f2b88c1a3b3505b37c0dea881d1a1430d23"
related: []
---

## What happens

This SEAM token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No tokens exist here at the block; only the bridge can mint them, and permit stays open.

## Evidence

- [permit](https://etherscan.io/address/0x4fdf852d7ce01b1594d38808be5cca9812417708#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x4fdf852d7ce01b1594d38808be5cca9812417708#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0x4fdf852d7ce01b1594d38808be5cca9812417708#readContract) is zero at the block; mint is open only to the bridge.

## Reviewer notes

### Mechanism

SeamL1 inherits OpenZeppelin ERC20Permit without overriding permit. permit (ERC20Permit.sol, lines 44-67) checks only the deadline (line 53), builds the digest with the holder's nonce, recovers the signer with ECDSA.recover (line 61) and requires it to equal the holder (line 62) before setting the allowance. approve (ERC20.sol, lines 132-136) sets the caller's own allowance with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so that holder's permits are refused; a delegated account still recovers. The contract has no pause and no owner: nothing closes permit. At the block totalSupply is 0, so nobody holds tokens here; mint and burn are open only to the immutable bridge (SeamL1.sol lines 36-38, 52), 0x99c9fc46f92e8a1c0dec1b1747d010903e884be1, which has code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit has no such branch (lines 44-67).
- Ruled out: another signed function: SeamL1.sol adds only mint, burn and supportsInterface; the only recovery is in permit.
- Ruled out: a closed path: permit has no pause, owner or window beyond the per-signature deadline; the contract is not upgradeable.
- Ruled out: a rated issue: ECDSA.recover calls the precompile with all gas, and no other party holds a signature that is checked later.
- Ruled out: activity: the dossier lists no call to this address in the 90 days to the block and no recovery; the row's figure of 123 transactions is not backed by any read here, so the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

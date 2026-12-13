---
id: contract-b5c86d9a-signed-shortcut-lost
format: 2
title: Holders moving to real code lose permit and signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed paths stop for a holder whose account takes real code; approve and delegate still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5c86d9ae25c28649db609c1551170722070e129'
  name: "DropERC20"
  code: verified
  code_url: https://etherscan.io/address/0xb5c86d9ae25c28649db609c1551170722070e129#code
  copies: 166
  family: 1afe6ed7e355dc2266592bee4edd3fdb
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 109
impact: liveness
action: Tell holders to use approve and delegate by direct call once their accounts take real code; signed permits
  stop then.
evidence_level: source
checks:
- id: clone
  bytecode: '0xb5c86d9ae25c28649db609c1551170722070e129'
  has: 733de12ec4085edb23c512f28409ff5ef7c9dd15c55af4
  says: the address's 44-byte code delegate-calls 0x3de1…15c5 with all gas and has no setter for that target
  for:
  - evidence-2
  - upgradeable
- id: contract-type
  call: '0xb5c86d9ae25c28649db609c1551170722070e129'
  fn: contractType()(bytes32)
  args: []
  is: '0x44726f7045524332300000000000000000000000000000000000000000000000'
  says: the clone answers as thirdweb's DropERC20
  for:
  - evidence-2
- id: supply
  call: '0xb5c86d9ae25c28649db609c1551170722070e129'
  fn: totalSupply()(uint256)
  args: []
  is: '100000000000000000000000000000000'
  says: the token is initialized and has a supply of 1e32 base units
  for:
  - evidence-2
- id: permit-recover
  source: '0x3de12ec4085edb23c512f28409ff5ef7c9dd15c5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x3de12ec4085edb23c512f28409ff5ef7c9dd15c5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 72
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit approves only when the recovered signer is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: delegate-sig
  source: '0x3de12ec4085edb23c512f28409ff5ef7c9dd15c5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 182
  - 189
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x3de12ec4085edb23c512f28409ff5ef7c9dd15c5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile with all gas
  for:
  - what
- id: approve
  source: '0x3de12ec4085edb23c512f28409ff5ef7c9dd15c5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
  - whose
- id: delegate
  source: '0x3de12ec4085edb23c512f28409ff5ef7c9dd15c5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 166
  - 168
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's own votes with no signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5c86d9a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed; approve and delegate stay open; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA (ERC20PermitUpgradeable:71-74, ERC20VotesUpgradeable:182-189); approve and delegate act for the caller with no signature"
  claims: "cbda4e54cdf32940d41653047286f4a6bbb5470e3e766fee8fdbfaf05493fa5b"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone's permit and delegateBySig recover with ECDSA in verified source, the direct approve and delegate do the same, and the live supply is checked"
  claims: "138ff2d056c7067fbbe95c90c61bb20ae49a4d5abd0a573d91c36bede1a688c5"
related: []
---

## What happens

This token lets a holder approve spending by an ECDSA-signed permit and delegate votes by an ECDSA-signed message, or do both by direct calls to approve and delegate. A holder whose account takes real code loses both signed paths and keeps the direct calls; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3de12ec4085edb23c512f28409ff5ef7c9dd15c5#code) recovers the signer with ECDSA and requires it to be the owner; delegateBySig delegates for the recovered signer.
- This [address](https://etherscan.io/address/0xb5c86d9ae25c28649db609c1551170722070e129#code) is a clone that runs that code with its own state; it is an initialized token.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal clone that delegate-calls the DropERC20 implementation at 0x3de1…15c5 (thirdweb prebuilt). permit (ERC20PermitUpgradeable, lines 56-74) builds the EIP-712 digest, recovers with ECDSAUpgradeable.recover (ecrecover, line 139 of the library) and requires signer == owner before _approve. delegateBySig (ERC20VotesUpgradeable, lines 173-190) recovers the signer, checks its nonce and calls _delegate(signer, delegatee). Under EIP-8151 a holder whose account has real code recovers nothing, so recover reverts and both signed paths fail for that holder. approve (ERC20Upgradeable, lines 141-145) and delegate (ERC20VotesUpgradeable, lines 166-168) act for _msgSender() and take no signature, so the same acts stay open by a direct call. At the block the token is initialized: name and contractType DropERC20 answer through the clone, and totalSupply is 1e32.

### Checks

- Header facts: this address alone, at block 26,438,999; 166 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig call only ECDSAUpgradeable.recover, and no isValidSignature appears in the verified sources.
- Ruled out: a rated issue: nothing here is a signature another party holds and the contract rechecks later, and no gas amount is fixed for the recovery; the library calls ecrecover with all gas (line 139).
- Ruled out: unused implementation: this address is the initialized clone itself (name, contractType and totalSupply answer at the block, 109 transactions in 90 days per the dossier); the 165 other clones of the same code are their own rows.
- Ruled out: ERC-2771 trusted forwarders: a forwarder checks its signatures in its own contract, not here; this token only reads the appended sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

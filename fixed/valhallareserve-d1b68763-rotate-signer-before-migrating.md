---
id: valhallareserve-d1b68763-rotate-signer-before-migrating
format: 2
title: 'ValhallaReserve: no signer is set; replace a later one before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing can break while no signer is set; one set later can be replaced before its account moves
  to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1b68763c7170b963ac6ca6b1c2ea25796a18a17'
  name: ValhallaReserve
  code: verified
  code_url: https://etherscan.io/address/0xd1b68763c7170b963ac6ca6b1c2ea25796a18a17#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff59b4b3d52728f78020414c720164a17c08f499'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 76
impact: liveness
action: If a signer is set again, replace it with setSigner before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd1b68763c7170b963ac6ca6b1c2ea25796a18a17'
  file: contracts/Armory.sol
  line: 342
  has: if (hash.recover(sig) != signer) revert InvalidSignature();
  says: mintSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd1b68763c7170b963ac6ca6b1c2ea25796a18a17'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd1b68763c7170b963ac6ca6b1c2ea25796a18a17'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd1b68763c7170b963ac6ca6b1c2ea25796a18a17'
  file: contracts/Armory.sol
  line: 281
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd1b68763c7170b963ac6ca6b1c2ea25796a18a17'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: zero-signer
  source: '0xd1b68763c7170b963ac6ca6b1c2ea25796a18a17'
  file: contracts/utils/ECDSA.sol
  lines:
  - 153
  - 154
  has: 'if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);'
  says: recover never returns the zero address; it reports an invalid signature instead
  for:
  - what
  - evidence-3
  - notes
- id: zero-revert
  source: '0xd1b68763c7170b963ac6ca6b1c2ea25796a18a17'
  file: contracts/utils/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts, so no signature can match a zero signer
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0xd1b68763c7170b963ac6ca6b1c2ea25796a18a17'
  fn: owner()(address)
  is: '0xff59b4b3d52728f78020414c720164a17c08f499'
  says: the owner, who can set a signer, at the block
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-code
  code: '0xff59b4b3d52728f78020414c720164a17c08f499'
  is: contract
  says: the owner is a contract, a Safe
  for:
  - evidence-2
  - notes
- id: owner-threshold
  call: '0xff59b4b3d52728f78020414c720164a17c08f499'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two of its owners to act
  for:
  - notes
- id: owner-live
  call: '0xff59b4b3d52728f78020414c720164a17c08f499'
  fn: nonce()(uint256)
  is: '101'
  says: the owner Safe has executed 101 transactions, so it is in use
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintSignature compares hash.recover(sig) to stored signer (Armory.sol:342), setSigner is onlyOwner (281), signer() is zero at the block, owner is a live 2-threshold Safe; no 1271 path"
  claims: "d2fd998134e890ad172afe909ddcb8d08910ab0be1ca91c4d404c0ee0dcca946"
related: []
---

## What happens

ValhallaReserve checks the stored signer's ECDSA signature for mintSignature, but the path is shut at the block: no signer is set, so no signature passes. The owner, a Safe in use, can set one with setSigner; a signer that later takes real code is refused. EIP-7702 delegations still work.

## Evidence

- [mintSignature](https://etherscan.io/address/0xd1b68763c7170b963ac6ca6b1c2ea25796a18a17#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xd1b68763c7170b963ac6ca6b1c2ea25796a18a17#code) sets the signer; only the owner can call it, the Safe [0xff59…f499](https://etherscan.io/address/0xff59b4b3d52728f78020414c720164a17c08f499).
- No signer is set at the block: [signer()](https://etherscan.io/address/0xd1b68763c7170b963ac6ca6b1c2ea25796a18a17#readContract) returns the zero address, which recovery never returns.

## Reviewer notes

### Mechanism

mintSignature (contracts/Armory.sol, line 308) recovers a signer on line 342 and tests it on line 342 against the signer it keeps in storage (signer() returns 0x0000000000000000000000000000000000000000). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Armory.sol, line 281) writes it. No signer is set at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintSignature requires the recovered address to equal signer (Armory.sol, line 342), signer() is the zero address at the block, and recover reverts rather than return the zero address (ECDSA.sol, lines 153-154 and 27). The owner, a 2-of-4 Safe that has executed 101 transactions, can set a signer with setSigner (line 281); the path is not closed for good. Tier, version and supply guards were not needed to settle this.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#518) states the unset signer and the owner Safe's way to set one; migration notice and rating stand.

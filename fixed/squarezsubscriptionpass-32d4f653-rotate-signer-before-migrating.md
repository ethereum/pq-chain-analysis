---
id: squarezsubscriptionpass-32d4f653-rotate-signer-before-migrating
format: 2
title: 'SquarezSubscriptionPass: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The mint state is 0. If the owner reopens it, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32d4f65322422343ebe1092d20df787f3f73a0a6'
  name: SquarezSubscriptionPass
  code: verified
  code_url: https://etherscan.io/address/0x32d4f65322422343ebe1092d20df787f3f73a0a6#code
  copies: 2
  family: 826fc2af58776b223248bf3899515807
  upgradeable: 'no'
  admin: '0x05d645df25a1f5cf77d263d4d7790f53d57d61f1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x32d4f65322422343ebe1092d20df787f3f73a0a6'
  file: contracts/squarezSubscriptionPass.sol
  line: 104
  has: return signerAddress == keccak256(abi.encodePacked(sender)).recover(signature);
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x32d4f65322422343ebe1092d20df787f3f73a0a6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x32d4f65322422343ebe1092d20df787f3f73a0a6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x32d4f65322422343ebe1092d20df787f3f73a0a6'
  file: contracts/squarezSubscriptionPass.sol
  line: 100
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x32d4f65322422343ebe1092d20df787f3f73a0a6'
  fn: signerAddress()(address)
  is: '0xbe56195fb8da052cad59d796cbc8c0f89fc37c33'
  says: The signer it keeps in storage is 0xbe56195fb8da052cad59d796cbc8c0f89fc37c33 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbe56195fb8da052cad59d796cbc8c0f89fc37c33'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: p2-condition
  source: '0x32d4f65322422343ebe1092d20df787f3f73a0a6'
  file: contracts/squarezSubscriptionPass.sol
  line: 75
  has: 'require (state == 2, "Not whitelist mint phase");'
  says: whiteListMintP2 needs state 2
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: p3-condition
  source: '0x32d4f65322422343ebe1092d20df787f3f73a0a6'
  file: contracts/squarezSubscriptionPass.sol
  line: 91
  has: 'require (state == 3, "Not whitelist mint phase");'
  says: whiteListMintP3 needs state 3
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-zero
  call: '0x32d4f65322422343ebe1092d20df787f3f73a0a6'
  fn: state()(uint256)
  is: '0'
  says: state is 0 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: state-setter
  source: '0x32d4f65322422343ebe1092d20df787f3f73a0a6'
  file: contracts/squarezSubscriptionPass.sol
  lines:
  - 43
  - 44
  has: 'function changeState(uint256 _state) external onlyOwner{ state = _state;'
  says: The owner can set the state
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x32d4f65322422343ebe1092d20df787f3f73a0a6'
  fn: owner()(address)
  is: '0x05d645df25a1f5cf77d263d4d7790f53d57d61f1'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x05d645df25a1f5cf77d263d4d7790f53d57d61f1'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x05d645df25a1f5cf77d263d4d7790f53d57d61f1'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 104 compares the ECDSA-recovered signer with the stored signerAddress; the owner can change it with setSignerAddress (line 100); the signer 0xbe56\u20267c33 has no code; there is no 1271 path."
  claims: "a09bdfa9d65c0e69d8b416303c359e0fd91203527241442acc9bd9bd225a6526"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelist mints need state 2/3 (state 0, lines 75,91) then signer ECDSA (104); owner codeless can changeState and setSignerAddress"
  claims: "f790e846603dd451816e978a4475970245340b1bb054b249f82084b61126b4b4"
related: []
---

## What happens

SquarezSubscriptionPass's whiteListMintP2 and whiteListMintP3 are dormant: the mint state is 0. Once the owner reopens them, the stored signer's signature fails if that account takes real code; delegations still work. setSignerAddress can replace the signer first.

## Evidence

- [whiteListMintP2 and whiteListMintP3](https://etherscan.io/address/0x32d4f65322422343ebe1092d20df787f3f73a0a6#code) need state 2 or 3 before their ECDSA signature against the stored signer is accepted.
- [changeState](https://etherscan.io/address/0x32d4f65322422343ebe1092d20df787f3f73a0a6#code) reopens the path; only the owner can call it. setSignerAddress replaces the signer.
- The state is 0; the owner is [0x05d6…61f1](https://etherscan.io/address/0x05d645df25a1f5cf77d263d4d7790f53d57d61f1), an account without code.

## Reviewer notes

### Mechanism

isAuthorized (contracts/squarezSubscriptionPass.sol, line 103) recovers a signer on line 104 and tests it on line 104 against the signer it keeps in storage (signerAddress() returns 0xbe56195fb8da052cad59d796cbc8c0f89fc37c33). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/squarezSubscriptionPass.sol, line 100) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: state is 0; whiteListMintP2 (line 75) needs 2 and whiteListMintP3 (line 91) needs 3 before the signature is checked. The owner, an account without code that has sent transactions, can reopen it with changeState (line 43); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the mint state of 0 and the owner's changeState that reopens it; migration notice and rating stand.

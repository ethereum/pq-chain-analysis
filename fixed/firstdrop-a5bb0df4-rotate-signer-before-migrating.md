---
id: firstdrop-a5bb0df4-rotate-signer-before-migrating
format: 2
title: 'FirstDrop: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The avatar cap is below the supply at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5bb0df45740380e366878028f09258d3dbe60b2'
  name: FirstDrop
  code: verified
  code_url: https://etherscan.io/address/0xa5bb0df45740380e366878028f09258d3dbe60b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x139c8919ce2b7fb8a04f929d83b8c54c116c692b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa5bb0df45740380e366878028f09258d3dbe60b2'
  file: contracts/FirstDrop.sol
  line: 95
  has: address recoveredWallet = ECDSA.recover(messageHash, _signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa5bb0df45740380e366878028f09258d3dbe60b2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa5bb0df45740380e366878028f09258d3dbe60b2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa5bb0df45740380e366878028f09258d3dbe60b2'
  file: contracts/FirstDrop.sol
  line: 97
  has: require(recoveredWallet == signerAddress, "Invalid signature for the caller");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa5bb0df45740380e366878028f09258d3dbe60b2'
  file: contracts/FirstDrop.sol
  line: 60
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa5bb0df45740380e366878028f09258d3dbe60b2'
  fn: signerAddress()(address)
  is: '0xcca01763bc9be95f0dc07851c6bf61273d47b5a1'
  says: The signer it keeps in storage is 0xcca01763bc9be95f0dc07851c6bf61273d47b5a1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xcca01763bc9be95f0dc07851c6bf61273d47b5a1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xa5bb0df45740380e366878028f09258d3dbe60b2'
  file: 'FirstDrop.sol'
  line: 104
  has: 'uint256 tokensLeft = totalAvatars - tmpTotalSupply;'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xa5bb0df45740380e366878028f09258d3dbe60b2'
  fn: 'totalAvatars()(uint16)'
  is: 2000
  says: 'totalAvatars at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xa5bb0df45740380e366878028f09258d3dbe60b2'
  file: 'FirstDrop.sol'
  lines: [30, 31]
  has: 'function setTotalAvatars(uint16 _totalAvatars) external onlyOwner { totalAvatars = _totalAvatars;'
  says: 'the owner can raise the cap with setTotalAvatars'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xa5bb0df45740380e366878028f09258d3dbe60b2'
  fn: 'owner()(address)'
  is: '0x139c8919ce2b7fb8a04f929d83b8c54c116c692b'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-avatar-supply
  call: '0xbb869f884186c3cba0ffa89ab84980cb86f8744d'
  fn: 'totalSupply()(uint256)'
  is: 6900
  says: 'the avatar contract holds 6,900 tokens'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint recovers with ECDSA and requires the stored signer (FirstDrop.sol:95,97), with no 1271 selector; onlyOwner setSignerAddress (line 60) rotates it; the signer 0xcca0\u2026b5a1 has no code"
  claims: "cf49c14a7e6af9246e5c9adfa1637ac733b47e5b40d3b24968b8302f9b68ed51"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (totalAvatars() read; FirstDrop.sol:104); the owner can reopen it with setTotalAvatars (line 30); recovery against the signer, no 1271 selector."
  claims: "6ec05747af5f75f91fd39503d794334c07476b4ad011a5720068b63fde06630e"
related: []
---

## What happens

FirstDrop's mint checks the stored signer's ECDSA signature, and at the block mint is shut: the avatar contract already holds more tokens than the cap. The owner can raise the cap; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xa5bb0df45740380e366878028f09258d3dbe60b2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setTotalAvatars](https://etherscan.io/address/0xa5bb0df45740380e366878028f09258d3dbe60b2#code) change the signer and reopen mint, which is shut at the block.
- The signer at the block is [0xcca0…b5a1](https://etherscan.io/address/0xcca01763bc9be95f0dc07851c6bf61273d47b5a1), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/FirstDrop.sol, line 87) recovers a signer on line 95 and tests it on line 97 against the signer it keeps in storage (signerAddress() returns 0xcca01763bc9be95f0dc07851c6bf61273d47b5a1). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/FirstDrop.sol, line 60) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalAvatars() is 2,000 while the avatar contract's totalSupply() is 6,900, so the subtraction at line 104 reverts (Solidity 0.8) and mint cannot run. The owner, an account without code that has sent transactions, can raise the cap with setTotalAvatars (line 30); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.

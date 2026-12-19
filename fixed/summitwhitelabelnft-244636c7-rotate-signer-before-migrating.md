---
id: summitwhitelabelnft-244636c7-rotate-signer-before-migrating
format: 2
title: 'SummitWhitelabelNft: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'tokenInfo.phase is Pause; the signed mint overload needs Whitelist, and the owner reopens it with enterWhitelistPhase.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x244636c790b1235c75dffa13a5ff55f118ca774f'
  name: SummitWhitelabelNft
  code: verified
  code_url: https://etherscan.io/address/0x244636c790b1235c75dffa13a5ff55f118ca774f#code
  copies: 2
  family: 2ebd84f6c3033d175b277234e689b04c
  upgradeable: 'no'
  admin: '0x7dd650564ead5e723374ddead2b753a6854fa99e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x244636c790b1235c75dffa13a5ff55f118ca774f'
  file: src/contracts/SummitWhitelabelNft.sol
  line: 129
  has: return signer == hash.recover(signature);
  says: isSignatureValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x244636c790b1235c75dffa13a5ff55f118ca774f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x244636c790b1235c75dffa13a5ff55f118ca774f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x244636c790b1235c75dffa13a5ff55f118ca774f'
  file: src/contracts/SummitWhitelabelNft.sol
  line: 137
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x244636c790b1235c75dffa13a5ff55f118ca774f'
  fn: signer()(address)
  is: '0x3d2d8991370e34dd34b69b4ca09981d69146dfc1'
  says: The signer it keeps in storage is 0x3d2d8991370e34dd34b69b4ca09981d69146dfc1 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3d2d8991370e34dd34b69b4ca09981d69146dfc1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: phase-condition
  source: '0x244636c790b1235c75dffa13a5ff55f118ca774f'
  file: 'src/contracts/SummitWhitelabelNft.sol'
  line: 91
  has: 'require(tokenInfo.phase == Phase.Whitelist && isSignatureValid(_msgSender(), _signature), "Invalid signature");'
  says: 'The signed mint overload needs Phase.Whitelist, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-zero
  storage: '0x244636c790b1235c75dffa13a5ff55f118ca774f'
  slot: 21
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'tokenInfo.phase (slot 21) is 0 (Pause) at the block'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-setter
  source: '0x244636c790b1235c75dffa13a5ff55f118ca774f'
  file: 'src/contracts/SummitWhitelabelNft.sol'
  lines:
  - 153
  - 157
  has: 'function enterWhitelistPhase() external onlyOwner {'
  says: 'The owner can set the phase to Whitelist'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x244636c790b1235c75dffa13a5ff55f118ca774f'
  fn: 'owner()(address)'
  is: '0x7dd650564ead5e723374ddead2b753a6854fa99e'
  says: 'The owner can reopen the Whitelist phase'
  for:
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x7dd650564ead5e723374ddead2b753a6854fa99e'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x7dd650564ead5e723374ddead2b753a6854fa99e'
  min: 1
  says: 'The owner''s transaction count at the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint(uint256,bytes) (l.91) needs phase Whitelist; slot 21 is 0 (Pause); owner (EOA) reopens with enterWhitelistPhase (l.153); signer 0x3d2d\u2026dfc1 is an EOA"
  claims: "99cacc4c012e9a50dca21bc3c61f5b0b8592354092f6d23b89837bbdda86dd2f"
related: []
---

## What happens

SummitWhitelabelNft's signed mint overload is dormant: tokenInfo.phase is Pause, and it only runs in the Whitelist phase. The owner can set the phase back with enterWhitelistPhase. A signer whose account later takes real code has its signature refused; EIP-7702 delegations still work.

## Evidence

- [mint(uint256,bytes)](https://etherscan.io/address/0x244636c790b1235c75dffa13a5ff55f118ca774f#code) needs tokenInfo.phase == Whitelist, which was Pause at the block.
- [enterWhitelistPhase](https://etherscan.io/address/0x244636c790b1235c75dffa13a5ff55f118ca774f#code) sets the phase to Whitelist; only the owner can call it.
- The signer at the block is [0x3d2d…dfc1](https://etherscan.io/address/0x3d2d8991370e34dd34b69b4ca09981d69146dfc1), an account without code.

## Reviewer notes

### Mechanism

isSignatureValid (src/contracts/SummitWhitelabelNft.sol, line 126) recovers a signer on line 129 and tests it on line 129 against the signer it keeps in storage (signer() returns 0x3d2d8991370e34dd34b69b4ca09981d69146dfc1). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/contracts/SummitWhitelabelNft.sol, line 137) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: tokenInfo.phase (slot 21) is 0 (Pause), and the signed mint overload (line 90) needs Phase.Whitelist. The owner, an account without code that has sent transactions, can set it back with enterWhitelistPhase (line 153); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the phase of Pause and the owner's enterWhitelistPhase that reopens the Whitelist phase and how it reopens; migration notice and rating stand.

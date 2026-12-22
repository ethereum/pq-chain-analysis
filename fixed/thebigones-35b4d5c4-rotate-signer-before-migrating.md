---
id: thebigones-35b4d5c4-rotate-signer-before-migrating
format: 2
title: 'TheBigOnes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist mint has no start yet. If the owner sets one, a signer with real code breaks it; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35b4d5c46a5d2e870137b3e72236aeee171afd86'
  name: TheBigOnes
  code: verified
  code_url: https://etherscan.io/address/0x35b4d5c46a5d2e870137b3e72236aeee171afd86#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfcb47372b425223fda463b1b43c62d441c2aa0cb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setSignatureAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x35b4d5c46a5d2e870137b3e72236aeee171afd86'
  file: contracts/TheBigOnesMintContract.sol
  line: 122
  has: return _signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x35b4d5c46a5d2e870137b3e72236aeee171afd86'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x35b4d5c46a5d2e870137b3e72236aeee171afd86'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x35b4d5c46a5d2e870137b3e72236aeee171afd86'
  file: contracts/TheBigOnesMintContract.sol
  line: 111
  has: function setSignatureAddress
  says: setSignatureAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xee80f7dc6da6b4f231fab7751c4a033d9baa162b'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0x35b4d5c46a5d2e870137b3e72236aeee171afd86'
  file: 'contracts/TheBigOnesMintContract.sol'
  line: 127
  has: 'require(getIsWhitelistMintStarted(), "Sale not started");'
  says: 'whitelistMint needs the whitelist start to have passed'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-started
  source: '0x35b4d5c46a5d2e870137b3e72236aeee171afd86'
  file: 'contracts/TheBigOnesMintContract.sol'
  line: 44
  has: 'return block.timestamp >= WHITELIST_START_TIME;'
  says: 'The start test compares the block time with the start time'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-start
  call: '0x35b4d5c46a5d2e870137b3e72236aeee171afd86'
  fn: 'getTimestampWhitelist()(uint256)'
  is: '9999999999'
  says: 'The whitelist start is 9999999999 (year 2286)'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-minted
  call: '0x35b4d5c46a5d2e870137b3e72236aeee171afd86'
  fn: 'getTotalMinted()(uint256)'
  is: '454'
  says: '454 tokens are minted'
  for:
  - evidence-3
  - notes
- id: dormant-setter
  source: '0x35b4d5c46a5d2e870137b3e72236aeee171afd86'
  file: 'contracts/TheBigOnesMintContract.sol'
  line: 107
  has: 'function setStartWhitelistMint(uint _newTime) public onlyOwner {'
  says: 'The owner can move the start'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x35b4d5c46a5d2e870137b3e72236aeee171afd86'
  fn: 'owner()(address)'
  is: '0xfcb47372b425223fda463b1b43c62d441c2aa0cb'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0xfcb47372b425223fda463b1b43c62d441c2aa0cb'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0xfcb47372b425223fda463b1b43c62d441c2aa0cb'
  min: 1
  says: 'The owner has sent transactions by the block'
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
  note: "tools/verify_card.py, another model, from --prepare: whitelist start 9999999999; owner setStartWhitelistMint reopens; recover vs _signerAddress, setSignatureAddress; checks ok"
  claims: "238a31994661fc0aa554851f0567139324790d0b30a04d6a5ac2faf2a6d9855e"
related: []
---

## What happens

TheBigOnes' whitelistMint is dormant: its start time is set to the year 2286. The owner can move it; mints then need the stored signer's ECDSA signature and fail if that signer takes real code. The owner can replace the signer first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x35b4d5c46a5d2e870137b3e72236aeee171afd86#code) runs only after the whitelist start time, then checks an ECDSA signature against the stored signer.
- [setStartWhitelistMint and setSignatureAddress](https://etherscan.io/address/0x35b4d5c46a5d2e870137b3e72236aeee171afd86#code) set the start and replace the signer; only the owner can call them.
- The start time is 9999999999 and 454 tokens are minted; the owner is [0xfcb4…a0cb](https://etherscan.io/address/0xfcb47372b425223fda463b1b43c62d441c2aa0cb), an account without code.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/TheBigOnesMintContract.sol, line 120) recovers a signer on line 122 and tests it on line 122 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignatureAddress (contracts/TheBigOnesMintContract.sol, line 111) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: WHITELIST_START_TIME is 9999999999, so whitelistMint fails at line 127; 454 of 4444 tokens are minted. The owner, an account without code that has sent transactions, can move the start with setStartWhitelistMint (line 107); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the far-future whitelist start and the owner's setStartWhitelistMint that reopens it; migration notice and rating stand.

---
id: genericnftpumpcontract-11ce9219-rotate-signer-before-migrating
format: 2
title: 'GenericNFTPumpContract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhitelistClaimMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11ce921929a81d3926e80aec264f6e38a8685c07'
  name: GenericNFTPumpContract
  code: verified
  code_url: https://etherscan.io/address/0x11ce921929a81d3926e80aec264f6e38a8685c07#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6302b85f447e50bd45cc130e77d2199e0c89280'
value:
  usd: 97
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x11ce921929a81d3926e80aec264f6e38a8685c07'
  file: contracts/GenericNFTPumpContract.sol
  line: 67
  has: address signer = ecrecover(
  says: _isVerifiedWhitelistClaimPass recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x11ce921929a81d3926e80aec264f6e38a8685c07'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x11ce921929a81d3926e80aec264f6e38a8685c07'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x11ce921929a81d3926e80aec264f6e38a8685c07'
  file: contracts/GenericNFTPumpContract.sol
  line: 74
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x11ce921929a81d3926e80aec264f6e38a8685c07'
  file: contracts/GenericNFTPumpContract.sol
  line: 284
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xc01ac67ba14f13af4fcd5b4ba3784f39a703cda0'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x11ce921929a81d3926e80aec264f6e38a8685c07'
  file: 'GenericNFTPumpContract.sol'
  line: 125
  has: 'require(privateMintIsOpen == true, "Claim Mint Closed");'
  says: 'whitelistClaimMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x11ce921929a81d3926e80aec264f6e38a8685c07'
  fn: 'privateMintIsOpen()(bool)'
  is: false
  says: 'privateMintIsOpen at the block: whitelistClaimMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x11ce921929a81d3926e80aec264f6e38a8685c07'
  file: 'GenericNFTPumpContract.sol'
  lines: [207, 208]
  has: 'function togglePresaleMint() external onlyOwner { privateMintIsOpen = !privateMintIsOpen;'
  says: 'the owner can turn it on with togglePresaleMint'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x11ce921929a81d3926e80aec264f6e38a8685c07'
  fn: 'owner()(address)'
  is: '0xa6302b85f447e50bd45cc130e77d2199e0c89280'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistClaimMint is shut at the block (GenericNFTPumpContract.sol:125); the owner can reopen it with togglePresaleMint (line 207)."
  claims: "6c92bf9de5af5a6e5407f0c250756f2643d5ba794ab0eb2b9dde2669ef0b4207"
related: []
---

## What happens

GenericNFTPumpContract's whitelistClaimMint checks the stored signer's ECDSA signature and is shut at the block: privateMintIsOpen is off. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_isVerifiedWhitelistClaimPass](https://etherscan.io/address/0x11ce921929a81d3926e80aec264f6e38a8685c07#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and togglePresaleMint](https://etherscan.io/address/0x11ce921929a81d3926e80aec264f6e38a8685c07#code) change the signer and reopen whitelistClaimMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xc01a…cda0](https://etherscan.io/address/0xc01ac67ba14f13af4fcd5b4ba3784f39a703cda0), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedWhitelistClaimPass (contracts/GenericNFTPumpContract.sol, line 63) recovers a signer on line 67 and tests it on line 74 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/GenericNFTPumpContract.sol, line 284) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateMintIsOpen() is false at the block, so whitelistClaimMint reverts (line 125). The owner, an account without code that has sent transactions, can turn it on with togglePresaleMint (line 207); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.

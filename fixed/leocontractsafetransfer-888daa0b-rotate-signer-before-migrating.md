---
id: leocontractsafetransfer-888daa0b-rotate-signer-before-migrating
format: 2
title: 'LeoContractSafeTransfer: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: "Mint is sold out (totalMinted==maxSupply==2222); owner's setMaxSupply reopens it, raising the cap."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x888daa0b3b6ee255ebfada22864a99e00dae3cef'
  name: LeoContractSafeTransfer
  code: verified
  code_url: https://etherscan.io/address/0x888daa0b3b6ee255ebfada22864a99e00dae3cef#code
  copies: 2
  family: f5c8e3ee1ddce91158d939ade86f6b0d
  upgradeable: 'no'
  admin: '0x272422f38181f3887da85a7c886619a83ba9feee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x888daa0b3b6ee255ebfada22864a99e00dae3cef'
  file: contracts/LeoContractSafeTransfer.sol
  line: 106
  has: return signerAddress == _messageHash.toEthSignedMessageHash().recover(_signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x888daa0b3b6ee255ebfada22864a99e00dae3cef'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x888daa0b3b6ee255ebfada22864a99e00dae3cef'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x888daa0b3b6ee255ebfada22864a99e00dae3cef'
  file: contracts/LeoContractSafeTransfer.sol
  line: 100
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x272422f38181f3887da85a7c886619a83ba9feee'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply-cap
  call: '0x888daa0b3b6ee255ebfada22864a99e00dae3cef'
  fn: maxSupply()(uint256)
  is: 2222
  says: maxSupply is 2222 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply-reached
  call: '0x888daa0b3b6ee255ebfada22864a99e00dae3cef'
  fn: totalMinted()(uint256)
  is: 2222
  says: totalMinted equals maxSupply at the block, so no mint amount fits
  for:
  - what
  - evidence-1
  - evidence-3
  - justification
  - notes
- id: supply-check
  source: '0x888daa0b3b6ee255ebfada22864a99e00dae3cef'
  file: contracts/LeoContractSafeTransfer.sol
  line: 132
  has: 'require(_totalMinted() + _mintAmount <= maxSupply, "NOT_ENOUGH_MINTS_AVAILABLE");'
  says: mint requires totalMinted plus the requested amount to stay within maxSupply, before the signature check
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: supply-setter
  source: '0x888daa0b3b6ee255ebfada22864a99e00dae3cef'
  file: contracts/LeoContractSafeTransfer.sol
  line: 90
  has: 'function setMaxSupply(uint256 _maxSupply) public onlyOwner {'
  says: The owner can raise maxSupply
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x272422f38181f3887da85a7c886619a83ba9feee'
  min: 44
  says: The owner's transaction count at the block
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
  note: "tools/verify_card.py, another model, from --prepare: totalMinted == maxSupply == 2222 and mint checks supply (line 132) before the only recover (line 106); setMaxSupply/setSignerAddress onlyOwner"
  claims: "f28eaa90eab65962e337c4f0a7857717ab5fde2f29f25813e6c94bb8f4166ac9"
related: []
---

## What happens

LeoContractSafeTransfer's signed mint is dormant: totalMinted equals maxSupply (2222), so NOT_ENOUGH_MINTS_AVAILABLE always reverts. The owner can raise maxSupply; mint then needs the stored signer's ECDSA signature, refused if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0x888daa0b3b6ee255ebfada22864a99e00dae3cef#code) needs totalMinted()+amount<=maxSupply before checking the ECDSA signature.
- [setMaxSupply](https://etherscan.io/address/0x888daa0b3b6ee255ebfada22864a99e00dae3cef#code) raises the cap; only the owner can call it.
- totalMinted and maxSupply are both 2222; the owner is [0x2724…feee](https://etherscan.io/address/0x272422f38181f3887da85a7c886619a83ba9feee), an account without code.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/LeoContractSafeTransfer.sol, line 105) recovers a signer on line 106 and tests it on line 106 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/LeoContractSafeTransfer.sol, line 100) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalMinted (2222) equals maxSupply (2222): mint's NOT_ENOUGH_MINTS_AVAILABLE check (line 132) always fails. The owner, an account without code that has sent 44 transactions, can raise maxSupply with setMaxSupply (line 90); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the mint cap reached (totalMinted equals maxSupply, both 2222) and the owner's setMaxSupply that reopens it; migration notice and rating stand.

---
id: ovr-9ea71b74-fixed-signer
format: 2
title: 'Ovr: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  name: Ovr
  code: verified
  code_url: https://etherscan.io/address/0x9ea71b7481310ef9276a680978ea360d514aff1e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdc9d21267b02efb1343bba2eae7c49e54ecc48b7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  file: contracts/Ovr.sol
  line: 171
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  file: contracts/Ovr.sol
  line: 47
  has: signer = _signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x49f8bbf2f2576f76f2bdd1a58dc26a4258492188'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  file: 'contracts/Ovr.sol'
  lines: [64, 65]
  has: 'if(mintType == 2) { require(isPublicActive, "PUBLIC_MINT_IS_NOT_YET_ACTIVE");'
  says: 'publicMint reverts unless public mint is active'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  fn: 'isPublicActive()(bool)'
  is: false
  says: 'public mint is off at the block: publicMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  file: 'contracts/Ovr.sol'
  lines: [125, 126]
  has: 'function togglePublicMintStatus() external onlyOwner { isPublicActive = !isPublicActive;'
  says: 'the owner can turn public mint on with togglePublicMintStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  fn: 'owner()(address)'
  is: '0xdc9d21267b02efb1343bba2eae7c49e54ecc48b7'
  says: 'the owner who can call togglePublicMintStatus'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0xdc9d21267b02efb1343bba2eae7c49e54ecc48b7'
  is: empty
  says: 'the owner is an account without code'
  for: [what, notes]
- id: shut-owner-nonce
  nonce: '0xdc9d21267b02efb1343bba2eae7c49e54ecc48b7'
  min: 24
  says: 'the owner has sent transactions'
  for: [what, notes]
- id: who-sends
  source: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  file: 'contracts/Ovr.sol'
  line: 96
  has: 'bytes32 digest = keccak256(abi.encodePacked(msg.sender,expireTime));'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isAuthorized (contracts/Ovr.sol:171) compares with signer, written only in the constructor (line 47) with no setter; isPublicActive is false and owner's togglePublicMintStatus (line 125) reopens it"
  claims: "2ffe5c5fb106f6fe91dc60d18d9a9b1fc496f102972775cde58010af2e402343"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "6e8edc12db31909bfd7416cf787e89c28e6b25d92e49ccd66f2dc3b94e8f4ab4"
related: []
---

## What happens

Ovr's publicMint checks an ECDSA signature against a signer fixed at deployment. Public mint is off at the block; the owner can turn it on. If the signer then has real code, publicMint fails and minters can't make it vouch. No function replaces the signer; EIP-7702 delegations still work.

## Evidence

- [isAuthorized](https://etherscan.io/address/0x9ea71b7481310ef9276a680978ea360d514aff1e#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x9ea71b7481310ef9276a680978ea360d514aff1e#code) and never after. Public mint is off at the block; the owner can turn it on with [togglePublicMintStatus](https://etherscan.io/address/0x9ea71b7481310ef9276a680978ea360d514aff1e#code).
- The address recovered in its latest signature check on record is [0x49f8…2188](https://etherscan.io/address/0x49f8bbf2f2576f76f2bdd1a58dc26a4258492188), an account without code.

## Reviewer notes

### Mechanism

isAuthorized (contracts/Ovr.sol, line 170) recovers a signer on line 171 and tests it on line 171 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 47 of contracts/Ovr.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPublicActive() is false at the block, so publicMint reverts (line 65). The owner 0xdc9d…48b7, an account without code that has sent transactions, can turn it on with togglePublicMintStatus (line 125); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).

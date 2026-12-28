---
id: pokegan-02aca535-fixed-signer
format: 2
title: 'PokeGAN: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02aca53594fbe6b132e8e4a9ff7e3a092f8f7762'
  name: PokeGAN
  code: verified
  code_url: https://etherscan.io/address/0x02aca53594fbe6b132e8e4a9ff7e3a092f8f7762#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5ab8df7c8a6d3d7db4ce4c0023f17b7ee53485b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 125
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x02aca53594fbe6b132e8e4a9ff7e3a092f8f7762'
  file: contracts/PokeGAN.sol
  line: 73
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x02aca53594fbe6b132e8e4a9ff7e3a092f8f7762'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x02aca53594fbe6b132e8e4a9ff7e3a092f8f7762'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x02aca53594fbe6b132e8e4a9ff7e3a092f8f7762'
  file: contracts/PokeGAN.sol
  line: 34
  has: signerAddress = _signerAddress;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x5ab8df7c8a6d3d7db4ce4c0023f17b7ee53485b5'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x02aca53594fbe6b132e8e4a9ff7e3a092f8f7762'
  file: 'PokeGAN.sol'
  line: 59
  has: 'require(!paused, "s");'
  says: 'mintAllowList reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x02aca53594fbe6b132e8e4a9ff7e3a092f8f7762'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: mintAllowList is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x02aca53594fbe6b132e8e4a9ff7e3a092f8f7762'
  file: 'PokeGAN.sol'
  lines: [37, 38]
  has: 'function flipPaused() external onlyOwner { paused = !paused;'
  says: 'the owner can unpause it with flipPaused'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x02aca53594fbe6b132e8e4a9ff7e3a092f8f7762'
  fn: 'owner()(address)'
  is: '0x5ab8df7c8a6d3d7db4ce4c0023f17b7ee53485b5'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0x02aca53594fbe6b132e8e4a9ff7e3a092f8f7762"
  file: "contracts/PokeGAN.sol"
  line: 65
  has: "_safeMint(msg.sender, amount);"
  says: "mintAllowList acts for its sender: allowlisted buyers send it with the signature"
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAllowList is shut at the block (paused() read; PokeGAN.sol:59); the owner can reopen it with flipPaused (line 37); recovery against the signer, no 1271 selector."
  claims: "7b343395b18f0414987dce8ca86f67c5333f6ddf88214875cd7a7b4ee15b3519"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "571cc294c451add1eda755dd9139785f59e2831e262398b6792f4b17f8bef4b1"
related: []
---

## What happens

PokeGAN's mintAllowList checks the ECDSA signature of a signer fixed at deployment and is shut at the block: the contract is paused. If the owner reopens it, a signer with real code breaks it; Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x02aca53594fbe6b132e8e4a9ff7e3a092f8f7762#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block the contract is paused; the owner can unpause it with [flipPaused](https://etherscan.io/address/0x02aca53594fbe6b132e8e4a9ff7e3a092f8f7762#code).
- The address recovered in its latest signature check on record is [0x5ab8…85b5](https://etherscan.io/address/0x5ab8df7c8a6d3d7db4ce4c0023f17b7ee53485b5), an account without code.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/PokeGAN.sol, line 72) recovers a signer on line 73 and tests it on line 73 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 34 of contracts/PokeGAN.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the allowlist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so mintAllowList reverts (line 59). The owner, an account without code that has sent transactions, can unpause it with flipPaused (line 37); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

---
id: launchpadpool-6e31c365-fixed-signer
format: 2
title: 'LaunchPadPool: its signer cannot be replaced and must not take real code'
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, depositors lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  name: LaunchPadPool
  code: verified
  code_url: https://etherscan.io/address/0x6e31c365de962bfc7a5848511cd5212b67b05a96#code
  copies: 2
  family: 04fd5bc507f864d2e2adea1aa8b79f08
  upgradeable: 'no'
  admin: '0x19e56fc7fe6d312f444a6a744094278d5dba84ce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  file: LaunchPadPool.sol
  line: 2088
  has: 'require(ecrecover(digest, v, r, s) == cSigner, "LaunchPadPool: Invalid signer");'
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  file: LaunchPadPool.sol
  line: 1972
  has: cSigner = _signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  fn: cSigner()(address)
  is: '0xb4b1fdd45cecdaf07ee6f485c105bb9da6d439fa'
  says: A signer fixed at deployment is 0xb4b1fdd45cecdaf07ee6f485c105bb9da6d439fa at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb4b1fdd45cecdaf07ee6f485c105bb9da6d439fa'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x6e31c365de962bfc7a5848511cd5212b67b05a96"
  file: "LaunchPadPool.sol"
  line: 2086
  has: "keccak256(abi.encode(LAUNCHPAD_CALL_HASH_TYPE, msg.sender, _pid, _rewardAmount, _refundAmount))"
  says: "claim acts for its sender: depositors send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "way-out"
  source: "0x6e31c365de962bfc7a5848511cd5212b67b05a96"
  file: "LaunchPadPool.sol"
  lines: [2136, 2138]
  has: "function withdrawEmergency(address tokenaddress,address to) public onlyOwner{"
  says: "the owner can send a token's whole balance to an address it names"
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related: []
---

## What happens

This launch pool takes buyers' deposits and gives tokens and refunds back by a claim, signed with ECDSA by one key that nothing replaces. If its account takes real code, claims stop and depositors can't make it vouch. The owner can still move the money out and pay them. Its sales ended in 2022.

## Evidence

- [claim](https://etherscan.io/address/0x6e31c365de962bfc7a5848511cd5212b67b05a96#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x6e31c365de962bfc7a5848511cd5212b67b05a96#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0xb4b1…39fa](https://etherscan.io/address/0xb4b1fdd45cecdaf07ee6f485c105bb9da6d439fa), an account without code.

## Reviewer notes

### Mechanism

claim (LaunchPadPool.sol, line 2061) recovers a signer on line 2088 and tests it on line 2088 against a signer fixed at deployment (cSigner() returns 0xb4b1fdd45cecdaf07ee6f485c105bb9da6d439fa). Neither isValidSignature selector is in the code, so that account is never asked. cSigner is written on line 1972 of LaunchPadPool.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: depositors need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Their way out needs no signature of it: the owner's withdrawEmergency, which sends a token's whole balance to an address it names, from where buyers can be paid.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; 0 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

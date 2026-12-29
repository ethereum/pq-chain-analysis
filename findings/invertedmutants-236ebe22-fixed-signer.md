---
id: invertedmutants-236ebe22-fixed-signer
format: 2
title: 'InvertedMutants: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the signed mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28'
  name: InvertedMutants
  code: verified
  code_url: https://etherscan.io/address/0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf9ddaae4cb4eea050810d9f695b84978277cad2e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28'
  file: InvertedMutants.sol
  line: 1340
  has: return PRIVATE_SIGNER == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28'
  file: InvertedMutants.sol
  line: 1318
  has: address private PRIVATE_SIGNER = 0x83d32F9D97B3189CBC9Bd7b8270924153e8f53F9;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x83d32f9d97b3189cbc9bd7b8270924153e8f53f9'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-condition-paid
  source: '0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28'
  file: InvertedMutants.sol
  line: 1346
  has: 'require(_tokensMinted.current() + paidTokensQuantity + freeTokensQuantity <= IM_MAX, "EXCEED_MAX");'
  says: mintFP must keep the minted count within IM_MAX
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-condition-free
  source: '0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28'
  file: InvertedMutants.sol
  line: 1364
  has: 'require(_tokensMinted.current() + freeTokensQuantity <= IM_MAX, "EXCEED_MAX");'
  says: freeMint must keep the minted count within IM_MAX
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: minted
  call: '0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28'
  fn: totalSupply()(uint256)
  is: '1555'
  says: 1,555 tokens are minted at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap
  call: '0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28'
  fn: IM_MAX()(uint256)
  is: '1555'
  says: IM_MAX is 1,555 at the block, so no positive amount fits
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-setter
  source: '0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28'
  file: InvertedMutants.sol
  lines:
  - 1399
  - 1400
  has: 'function setMax(uint256 newCount) external onlyOwner { IM_MAX = newCount;'
  says: The owner can raise the cap
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28'
  fn: owner()(address)
  is: '0xf9ddaae4cb4eea050810d9f695b84978277cad2e'
  says: The owner can raise the cap
  for:
  - what
  - evidence-3
  - notes
- id: owner-code
  code: '0xf9ddaae4cb4eea050810d9f695b84978277cad2e'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xf9ddaae4cb4eea050810d9f695b84978277cad2e'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
- id: "who-sends"
  source: "0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28"
  file: "InvertedMutants.sol"
  line: 1353
  has: "_safeMint(msg.sender, _tokensMinted.current());"
  says: "mintFP acts for its sender: claimants send it with the signature"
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1,555 of IM_MAX 1,555 minted (lines 1346,1364); owner can setMax; PRIVATE_SIGNER is set only at line 1318, no setter"
  claims: "8241fafdc03348085871b65b422b557c5a13a116ddabb483c9b31de09459f1d8"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "31c00d589b29bf7ba6554ee60607e77a1d1ecf40144322453c85ac0138469709"
related: []
---

## What happens

InvertedMutants' signed mints (mintFP, freeMint) are dormant: 1,555 of the 1,555 cap are minted. The owner can raise the cap; then they need the fixed signer's ECDSA signature and fail for good if it takes real code. Claimants cannot make it vouch. No function replaces the signer.

## Evidence

- [mintFP and freeMint](https://etherscan.io/address/0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28#code) need the minted count within IM_MAX, then an ECDSA signature from a signer fixed at deployment.
- [setMax](https://etherscan.io/address/0x236ebe2257ed8bd59299d61fe41baee2ccf8ed28#code) raises the cap; only the owner can call it. No function writes the signer after deployment.
- 1,555 of 1,555 are minted; the owner is [0xf9dd…ad2e](https://etherscan.io/address/0xf9ddaae4cb4eea050810d9f695b84978277cad2e), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (InvertedMutants.sol, line 1335) recovers a signer on line 1340 and tests it on line 1340 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. PRIVATE_SIGNER is written on line 1318 of InvertedMutants.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: claimants need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: IM_MAX is 1,555 and all 1,555 are minted, so mintFP (line 1346) and freeMint (line 1364) admit no positive amount. The owner, an account without code that has sent transactions, can raise it with setMax (line 1399); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the cap of 1,555 reached and the owner's setMax that reopens it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

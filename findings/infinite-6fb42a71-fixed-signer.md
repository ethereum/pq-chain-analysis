---
id: infinite-6fb42a71-fixed-signer
format: 2
title: 'Infinite: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the signed burn and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fb42a71b305dafb98688ba9fa76791342ad52a3'
  name: Infinite
  code: verified
  code_url: https://etherscan.io/address/0x6fb42a71b305dafb98688ba9fa76791342ad52a3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x39469f337fab3d9e7d13b47cb0ab1dc5705a13f0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 36
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x6fb42a71b305dafb98688ba9fa76791342ad52a3'
  file: contracts/Infinite/Infinite.sol
  line: 52
  has: if (keccak256(abi.encodePacked(msg.sender, tokenId)).toEthSignedMessageHash().recover(v, r, s) != signer)
    {
  says: burn recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6fb42a71b305dafb98688ba9fa76791342ad52a3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6fb42a71b305dafb98688ba9fa76791342ad52a3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x6fb42a71b305dafb98688ba9fa76791342ad52a3'
  file: contracts/Infinite/Infinite.sol
  line: 27
  has: signer = signer_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: "who-sends"
  source: "0x6fb42a71b305dafb98688ba9fa76791342ad52a3"
  file: "contracts/Infinite/Infinite.sol"
  line: 52
  has: "if (keccak256(abi.encodePacked(msg.sender, tokenId)).toEthSignedMessageHash().recover(v, r, s) != signer) {"
  says: "burn acts for its sender: holders send it with the signature"
  for:
  - what
  - justification
  - notes
- id: signer-slot
  storage: "0x6fb42a71b305dafb98688ba9fa76791342ad52a3"
  slot: "0x9"
  is: "0x0000000000000000000000001c2bfa53ae78433a443e6aaf460a066d14b2e730"
  says: "the stored signer is 0x1c2b...e730"
  for:
  - what
  - notes
- id: burn-runs
  call: "0x6fb42a71b305dafb98688ba9fa76791342ad52a3"
  data: "0xfcc82dc20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b30a3e1ceef2045d47f3d4cc046ba497c08c219beb3d2e9f4898b8a7ba56625304de0093b39117159ddb6c4f01b4858e5a323c18139b12eb611a85360bfc96fca"
  from: "0x4709d9698b52a553aac67bb89e9a8d691baf136a"
  override:
    '0x6fb42a71b305dafb98688ba9fa76791342ad52a3':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: "0x"
  says: "with a test key stored as the signer, a holder's signed burn of token 1 succeeds: the path is open"
  for:
  - what
  - justification
  - notes
- id: burn-refused
  call: "0x6fb42a71b305dafb98688ba9fa76791342ad52a3"
  data: "0xfcc82dc20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b30a3e1ceef2045d47f3d4cc046ba497c08c219beb3d2e9f4898b8a7ba56625304de0093b39117159ddb6c4f01b4858e5a323c18139b12eb611a85360bfc96fca"
  from: "0x4709d9698b52a553aac67bb89e9a8d691baf136a"
  reverts_with: "0x8aa9c9ac"
  says: "the same burn is refused when the stored signer did not sign"
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Infinite.sol:52 checks the slot-9 signer set only in the constructor (line 27); the override run burns with a test key and the real slot refuses it; no setter exists"
  claims: "e905efa0c39c93ebd30dcf67ada601271c56da6788aef5659f75716a63c24f7d"
related: []
---

## What happens

Infinite accepts a call to burn only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Holders cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [burn](https://etherscan.io/address/0x6fb42a71b305dafb98688ba9fa76791342ad52a3#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x6fb42a71b305dafb98688ba9fa76791342ad52a3#code); the verified source has no function that writes it afterwards.

## Reviewer notes

### Mechanism

burn (contracts/Infinite/Infinite.sol, line 46) recovers a signer on line 52 and tests it on line 52 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 27 of contracts/Infinite/Infinite.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: holders need the key's signature and lose the signed burn when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed burn is open: a run with a test key as the signer burns token 1; it only destroys an NFT, so no money is behind it.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: census reading: the signed burn was run; the path is open.

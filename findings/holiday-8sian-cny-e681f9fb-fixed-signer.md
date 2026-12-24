---
id: holiday-8sian-cny-e681f9fb-fixed-signer
format: 2
title: 'Holiday_8sian_CNY: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe681f9fbc023f8a35db7a217410028e3c6e1008b'
  name: Holiday_8sian_CNY
  code: verified
  code_url: https://etherscan.io/address/0xe681f9fbc023f8a35db7a217410028e3c6e1008b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xe681f9fbc023f8a35db7a217410028e3c6e1008b'
  file: Holiday_8sian_CNY.sol
  line: 1484
  has: return SIGNER_ADDRESS == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe681f9fbc023f8a35db7a217410028e3c6e1008b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe681f9fbc023f8a35db7a217410028e3c6e1008b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xe681f9fbc023f8a35db7a217410028e3c6e1008b'
  file: Holiday_8sian_CNY.sol
  line: 1457
  has: address private SIGNER_ADDRESS = 0x3f22e08Ca09BF365F9Fe3aD69fA4f213444E1062;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x3f22e08ca09bf365f9fe3ad69fa4f213444e1062'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0xe681f9fbc023f8a35db7a217410028e3c6e1008b'
  file: 'Holiday_8sian_CNY.sol'
  line: 1481
  has: 'keccak256(abi.encodePacked(msg.sender, SIG_WORD, _nonce))'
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "f1fd393742b290e5ecfd365073740a2781d5a891e63e35e7b77b1c5f700b1aa8"
related: []
---

## What happens

Holiday_8sian_CNY checks an ECDSA signature in matchAddresSigner and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. The verified source has no function that replaces the signer. Minters can't make the key vouch.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0xe681f9fbc023f8a35db7a217410028e3c6e1008b#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xe681f9fbc023f8a35db7a217410028e3c6e1008b#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x3f22…1062](https://etherscan.io/address/0x3f22e08ca09bf365f9fe3ad69fa4f213444e1062), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (Holiday_8sian_CNY.sol, line 1473) recovers a signer on line 1484 and tests it on line 1484 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. SIGNER_ADDRESS is written on line 1457 of Holiday_8sian_CNY.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2022-03-19, recovering 0x3f22…1062; 5 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).

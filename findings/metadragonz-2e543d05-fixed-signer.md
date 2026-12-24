---
id: metadragonz-2e543d05-fixed-signer
format: 2
title: 'MetaDragonz tickets stop working if their fixed signer takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the claim, level-up or burn and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e543d056da8f1e4bc7b01c0320e64fc5d656e97'
  name: MetaDragonz
  code: verified
  code_url: https://etherscan.io/address/0x2e543d056da8f1e4bc7b01c0320e64fc5d656e97#code
  copies: 2
  family: da3e403e11b2c080632d321bdd1b0132
  upgradeable: 'no'
  admin: '0xd3d22b1307a3bea2af40471db243d74b42748e18'
value:
  usd: 451
  whose: operator
  basis: held
activity:
  txs_90d: 7
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x2e543d056da8f1e4bc7b01c0320e64fc5d656e97'
  file: contracts/MetaDragonz.sol
  line: 89
  has: address signer = ecrecover(_digest, _ticket.v, _ticket.r, _ticket.s);
  says: isVerifiedTicket recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2e543d056da8f1e4bc7b01c0320e64fc5d656e97'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2e543d056da8f1e4bc7b01c0320e64fc5d656e97'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x2e543d056da8f1e4bc7b01c0320e64fc5d656e97'
  file: contracts/MetaDragonz.sol
  line: 90
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x2e543d056da8f1e4bc7b01c0320e64fc5d656e97'
  file: contracts/MetaDragonz.sol
  line: 59
  has: _adminSigner = adminSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x1ceb6996307b7333f82fcb3f098b254e3ba30eba'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x2e543d056da8f1e4bc7b01c0320e64fc5d656e97"
  file: "contracts/MetaDragonz.sol"
  lines: [269, 278]
  has: "require(isVerifiedTicket(_digest, _ticket));"
  says: "levelUp takes the ticket from the token owner who sends it, with no other gate"
  for:
  - what
  - justification
  - notes
- id: "tokens"
  call: "0x2e543d056da8f1e4bc7b01c0320e64fc5d656e97"
  fn: "totalSupply()(uint256)"
  is: 1436
  says: "1,436 tokens exist at the block"
  for:
  - notes
- id: "money"
  source: "0x2e543d056da8f1e4bc7b01c0320e64fc5d656e97"
  file: "/contracts/MetaDragonz.sol"
  line: 307
  has: "function withdraw() public onlyOwner {"
  says: "the owner withdraws the whole ETH balance"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holders send the key's signature and lose the claim, level-up or burn; _adminSigner has no setter; they cannot make the key vouch"
  claims: "ef34ac43e3989c26feecb91fd8f2e59f732040d21a6c9620b3a92e7f167a7baa"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holders send the key's signature and lose the claim, level-up or burn; _adminSigner has no setter; they cannot make the key vouch"
  claims: "2104a10a91a9346c9601872d1da9b4b6cf99ac25079ec011c863179dcce6e1c8"
related: []
---

## What happens

MetaDragonz lets a holder claim, level up or burn a token only with a ticket signed by one key fixed at deployment. If that key's account takes real code, holders lose those acts and cannot make it vouch; an EIP-7702 delegation keeps working. No function replaces the signer.

## Evidence

- [isVerifiedTicket](https://etherscan.io/address/0x2e543d056da8f1e4bc7b01c0320e64fc5d656e97#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x2e543d056da8f1e4bc7b01c0320e64fc5d656e97#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x1ceb…0eba](https://etherscan.io/address/0x1ceb6996307b7333f82fcb3f098b254e3ba30eba), an account without code.

## Reviewer notes

### Mechanism

isVerifiedTicket (contracts/MetaDragonz.sol, line 84) recovers a signer on line 89 and tests it on line 90 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _adminSigner is written on line 59 of contracts/MetaDragonz.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: holders send the key's signature and lose the claim, level-up or burn when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: claim, levelUp and burn have no pause or window; 1,436 tokens exist at the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).

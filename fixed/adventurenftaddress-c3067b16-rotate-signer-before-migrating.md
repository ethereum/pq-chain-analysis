---
id: adventurenftaddress-c3067b16-rotate-signer-before-migrating
format: 2
title: 'adventureNftAddress: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3067b168049203a0a7863cbd46b069644277154'
  name: adventureNftAddress
  code: verified
  code_url: https://etherscan.io/address/0xc3067b168049203a0a7863cbd46b069644277154#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5d3bd2b03dcd272c23f8422cd82bcba84789636f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc3067b168049203a0a7863cbd46b069644277154'
  file: contracts/liveContracat/halflingsAdventureClaim.sol
  line: 282
  has: address ReceivedAddress = ECDSA.recover(Message, userSignature);
  says: adventureNft recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc3067b168049203a0a7863cbd46b069644277154'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc3067b168049203a0a7863cbd46b069644277154'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc3067b168049203a0a7863cbd46b069644277154'
  file: contracts/liveContracat/halflingsAdventureClaim.sol
  line: 283
  has: require(ReceivedAddress == authAddress, "Invalid point signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc3067b168049203a0a7863cbd46b069644277154'
  file: contracts/liveContracat/halflingsAdventureClaim.sol
  line: 317
  has: function setAuthAddress
  says: setAuthAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc3067b168049203a0a7863cbd46b069644277154'
  fn: authAddress()(address)
  is: '0x5a79818aeef65d356a4f7b15f78a9e7f99ba2505'
  says: The signer it keeps in storage is 0x5a79818aeef65d356a4f7b15f78a9e7f99ba2505 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5a79818aeef65d356a4f7b15f78a9e7f99ba2505'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 282-283 compare ECDSA.recover with the stored authAddress (a code-less key, 0x5a79\u20262505). setAuthAddress at line 317 is onlyOwner and the owner is a live EOA. No ERC-1271 path."
  claims: "6b94e273fb8cdeba4937e3c70b70e61a0ea8257d3eb84eb1278b8fac25482705"
related: []
---

## What happens

adventureNftAddress accepts a call to adventureNft only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthAddress changes the signer.

## Evidence

- [adventureNft](https://etherscan.io/address/0xc3067b168049203a0a7863cbd46b069644277154#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthAddress](https://etherscan.io/address/0xc3067b168049203a0a7863cbd46b069644277154#code) changes the signer; only the owner can call it.
- The signer at the block is [0x5a79…2505](https://etherscan.io/address/0x5a79818aeef65d356a4f7b15f78a9e7f99ba2505), an account without code.

## Reviewer notes

### Mechanism

adventureNft (contracts/liveContracat/halflingsAdventureClaim.sol, line 270) recovers a signer on line 282 and tests it on line 283 against the signer it keeps in storage (authAddress() returns 0x5a79818aeef65d356a4f7b15f78a9e7f99ba2505). Neither isValidSignature selector is in the code, so that account is never asked. setAuthAddress (contracts/liveContracat/halflingsAdventureClaim.sol, line 317) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

---
id: blindboxfactory-f914a08d-fixed-signer
format: 2
title: 'BlindBoxFactory: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf914a08de7b725301e42612c17263d5d85de4f5c'
  name: BlindBoxFactory
  code: verified
  code_url: https://etherscan.io/address/0xf914a08de7b725301e42612c17263d5d85de4f5c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8479099f4dac5f1fcbfcfe46f18f3217d228b38f'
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
  source: '0xf914a08de7b725301e42612c17263d5d85de4f5c'
  file: BlindBoxFactory.sol
  line: 509
  has: address _funAddress = ecrecover(msghash, v, r, s);
  says: channelBuy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf914a08de7b725301e42612c17263d5d85de4f5c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf914a08de7b725301e42612c17263d5d85de4f5c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf914a08de7b725301e42612c17263d5d85de4f5c'
  file: BlindBoxFactory.sol
  line: 510
  has: require(funAddress == _funAddress,"data is wrong");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xf914a08de7b725301e42612c17263d5d85de4f5c'
  file: BlindBoxFactory.sol
  line: 487
  has: funAddress = _funAddress;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x0140aeb73b8dc1808cd5240a63e954fb0b480f8d'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0xf914a08de7b725301e42612c17263d5d85de4f5c"
  file: "BlindBoxFactory.sol"
  line: 506
  has: "require(msg.sender ==to,\"to address is not owner\");"
  says: "channelBuy acts for its sender: the user sends it with the signature"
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the purchase; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "3afd12323caaed93b445d83a6e5fe2bdc876a4f693b9b1cc3b3723bf04efb538"
related: []
---

## What happens

BlindBoxFactory accepts a call to channelBuy only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Buyers cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [channelBuy](https://etherscan.io/address/0xf914a08de7b725301e42612c17263d5d85de4f5c#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xf914a08de7b725301e42612c17263d5d85de4f5c#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x0140…0f8d](https://etherscan.io/address/0x0140aeb73b8dc1808cd5240a63e954fb0b480f8d), an account without code.

## Reviewer notes

### Mechanism

channelBuy (BlindBoxFactory.sol, line 503) recovers a signer on line 509 and tests it on line 510 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. funAddress is written on line 487 of BlindBoxFactory.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: buyers send the key's signature and lose the purchase when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: the signed purchase is on in the source, and only the controller can switch it off or change the cap.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).

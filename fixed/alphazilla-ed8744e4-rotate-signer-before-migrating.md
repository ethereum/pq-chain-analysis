---
id: alphazilla-ed8744e4-rotate-signer-before-migrating
format: 2
title: 'Alphazilla: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed8744e4d80bf06e29dc52d831a8608b92f92dd6'
  name: Alphazilla
  code: verified
  code_url: https://etherscan.io/address/0xed8744e4d80bf06e29dc52d831a8608b92f92dd6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92bdce16a97b39c40386bf1980abe9a2536ab1f6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Replace the signer with sudoUpdateSigner if a burn reopens minting and the current signer plans to move its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xed8744e4d80bf06e29dc52d831a8608b92f92dd6'
  file: Alphazilla.sol
  line: 2935
  has: address _signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(data), signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xed8744e4d80bf06e29dc52d831a8608b92f92dd6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xed8744e4d80bf06e29dc52d831a8608b92f92dd6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xed8744e4d80bf06e29dc52d831a8608b92f92dd6'
  file: Alphazilla.sol
  line: 2936
  has: require(_signer == signer, "wrong sig");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xed8744e4d80bf06e29dc52d831a8608b92f92dd6'
  file: Alphazilla.sol
  line: 2893
  has: function sudoUpdateSigner
  says: sudoUpdateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xed8744e4d80bf06e29dc52d831a8608b92f92dd6'
  fn: signer()(address)
  is: '0xd9001e9f2a277d1fc4dceba1af82d9e73a02ea7f'
  says: The signer it keeps in storage is 0xd9001e9f2a277d1fc4dceba1af82d9e73a02ea7f at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xd9001e9f2a277d1fc4dceba1af82d9e73a02ea7f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-cap
  source: '0xed8744e4d80bf06e29dc52d831a8608b92f92dd6'
  file: Alphazilla.sol
  line: 2924
  has: 'totalSupply() + quantity <= collectionSize'
  says: A positive mint needs room under the collection cap.
  for: [what, evidence-3, notes]
- id: supply
  call: '0xed8744e4d80bf06e29dc52d831a8608b92f92dd6'
  fn: totalSupply()(uint256)
  is: 1000
  says: All 1,000 supply slots are occupied.
  for: [what, evidence-3, notes]
- id: cap
  call: '0xed8744e4d80bf06e29dc52d831a8608b92f92dd6'
  fn: collectionSize()(uint256)
  is: 1000
  says: The collection cap is 1,000.
  for: [what, evidence-3, notes]
- id: circulating-supply
  source: '0xed8744e4d80bf06e29dc52d831a8608b92f92dd6'
  file: Alphazilla.sol
  line: 569
  has: 'return _currentIndex - _burnCounter - _startTokenId();'
  says: The supply used for the cap excludes burns.
  for: [what, evidence-3, action, notes]
- id: holder-burn
  source: '0xed8744e4d80bf06e29dc52d831a8608b92f92dd6'
  file: Alphazilla.sol
  lines: [1734, 1737]
  has: '_burn(tokenId, true);'
  says: A token holder can burn a token and free a slot.
  for: [what, evidence-3, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Supply equals the 1,000 cap and subtracts burns; a holder burn can make room for a signed mint."
  claims: "2786f6a082084e478a5be389a2fc7633604980e7de59b1374a83abad687ac2de"
related: []
---

## What happens

Alphazilla is at its mint cap. A holder can burn a token to make room. If minting reopens, it needs the stored signer's ECDSA signature, which fails if the signer moves to real code. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0xed8744e4d80bf06e29dc52d831a8608b92f92dd6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [sudoUpdateSigner](https://etherscan.io/address/0xed8744e4d80bf06e29dc52d831a8608b92f92dd6#code) changes the signer; only the owner can call it.
- [Mint cap and burn](https://etherscan.io/address/0xed8744e4d80bf06e29dc52d831a8608b92f92dd6#code): all 1,000 slots are filled; burning reduces the supply counted against the cap.

## Reviewer notes

### Mechanism

mint (Alphazilla.sol, line 2916) recovers a signer on line 2935 and tests it on line 2936 against the signer it keeps in storage (signer() returns 0xd9001e9f2a277d1fc4dceba1af82d9e73a02ea7f). Neither isValidSignature selector is in the code, so that account is never asked. sudoUpdateSigner (Alphazilla.sol, line 2893) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed mint requires `totalSupply() + quantity <= collectionSize`, with both reads returning 1,000. Alphazilla inherits holder-accessible `burn`; `totalSupply()` subtracts burned tokens, so a holder burn can reopen minting without a cap setter.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: signer-guard sweep checked the full cap and the holder burn that can reopen minting.

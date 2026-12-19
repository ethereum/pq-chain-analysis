---
id: aa-3ae1bb70-rotate-signer-before-migrating
format: 2
title: 'AA: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed whitelist minting requires the owner to unpause and turn off the main sale. Free minting reached its cap.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b'
  name: AA
  code: verified
  code_url: https://etherscan.io/address/0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf61577e39151dc72ae2c4581bedb0f394c662a7f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 39
impact: liveness
action: Replace the signer with setWalletSignature before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b'
  file: contracts/AA.sol
  line: 194
  has: return (__walletSignature == address(ecrecover(senderHash, v, r, s)));
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b'
  file: contracts/AA.sol
  line: 230
  has: function setWalletSignature
  says: setWalletSignature changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x0ead3362007c495d3841686e8fdd52abdb8144a9'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: paused-condition
  source: '0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b'
  file: 'contracts/AA.sol'
  line: 61
  has: 'require(!paused, "The contract is paused!");'
  says: mintWL, a caller of verify, runs only when the contract is not paused
  for:
  - what
  - justification
  - notes
- id: paused-flag
  call: '0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b'
  fn: 'paused()(bool)'
  is: true
  says: The contract is paused at the block, so signed mints revert
  for:
  - what
  - evidence-2
  - notes
- id: paused-setter
  source: '0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b'
  file: 'contracts/AA.sol'
  lines:
  - 152
  - 153
  has: 'function setPaused(bool _state) public onlyOwner {'
  says: The owner can unpause the contract
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b'
  fn: 'owner()(address)'
  is: '0xf61577e39151dc72ae2c4581bedb0f394c662a7f'
  says: The owner is an account without code that can unpause
  for:
  - what
  - evidence-2
  - notes
- id: main-sale
  call: '0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b'
  fn: mainSale()(bool)
  is: true
  says: the main sale is on, so mintWL skips the signature if unpaused
  for: [what, justification, notes]
- id: main-sale-setter
  source: '0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b'
  file: contracts/AA.sol
  lines: [156, 158]
  has: mainSale = _mainSale;
  says: the owner can turn the main sale off again
  for: [what, justification, notes]
- id: free-cap
  source: '0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b'
  file: contracts/AA.sol
  line: 72
  has: supply.current() + _mintAmount <= 340
  says: freeMint caps the overall supply at 340
  for: [what, justification, notes]
- id: supply
  call: '0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b'
  fn: totalSupply()(uint256)
  is: 777
  says: supply has exceeded the free-mint cap
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify recovers with ECDSA against the stored signer; mintWL and freeMint, its only callers, require !paused (AA.sol:61) and paused() is true; the owner can unpause with setPaused (line 152) and replace the signer. Every claim is backed."
  claims: "70b260e4119e7f6e380890020c51ce800618b3caf242dc2197cd9f77e1dbffec"
- who: "parithosh:01a25a85-8c20, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenAI (GPT): Unpausing and disabling mainSale reopens signed whitelist minting; supply already exceeds the fixed free-mint cap."
  claims: "27811ad92d8d59cdea4c1f30619054e0be622fc05abf0dbd6c5839743ea5f0f5"
related: []
---

## What happens

AA's free mint reached its cap. The whitelist mint is paused and skips signatures while the main sale is on. If the owner unpauses and turns off the main sale, whitelist mints need the stored signer's signature and fail if that signer moves to real code. EIP-7702 delegations still work.

## Evidence

- [verify](https://etherscan.io/address/0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- The [owner-only setters](https://etherscan.io/address/0x3ae1bb7058fe04ff06a9cf5300c76eff193e535b#code) can unpause, turn the main sale off and change the signer.
- The address recovered in its latest signature check on record is [0x0ead…44a9](https://etherscan.io/address/0x0ead3362007c495d3841686e8fdd52abdb8144a9), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/AA.sol, line 186) recovers a signer on line 194 and tests it on line 194 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWalletSignature (contracts/AA.sol, line 230) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- paused() and mainSale() are both true. mintWL calls verify only when mainSale is false (lines 63–64). The owner can unpause and turn off the main sale. freeMint also needs supply at most 340 after minting, which cannot hold because the counter is already 777 and only increases.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.

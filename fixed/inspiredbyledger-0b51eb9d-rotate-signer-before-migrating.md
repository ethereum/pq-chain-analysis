---
id: inspiredbyledger-0b51eb9d-rotate-signer-before-migrating
format: 2
title: 'InspiredByLedger: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale windows read are closed. If the owner opens one, a signer with real code breaks signed mints; replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  name: InspiredByLedger
  code: verified
  code_url: https://etherscan.io/address/0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79#code
  copies: 1
  upgradeable: 'no'
  admin: '0xadf49b9f133fb137e82b24f06d23e49c51f586c7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 61
impact: liveness
action: Replace the signer with transferSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  file: sol/src/Helpers.sol
  line: 35
  has: return signer == ECDSA.recover(hash, signature);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  file: sol/src/generic/Signable.sol
  line: 24
  has: function transferSigner
  says: transferSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: signer()(address)
  is: '0xf678d1fabc225ba47ddc338bcd3cfb0bbae00345'
  says: The signer it keeps in storage is 0xf678d1fabc225ba47ddc338bcd3cfb0bbae00345 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xf678d1fabc225ba47ddc338bcd3cfb0bbae00345'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-before-signature
  source: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  file: sol/src/inspired-by-ledger/InspiredByLedger.sol
  lines:
  - 849
  - 857
  has: checkTokenValidity(tmpArgs.tokenId);
  says: _mintSignLogic, behind mintSign and minterMintSign, checks the token's sale window before the signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-rule
  source: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  file: sol/src/inspired-by-ledger/InspiredByLedger.sol
  lines:
  - 178
  - 187
  has: block.timestamp > tokenDeadlines[tokenId][1]
  says: A token with no window, or past the end of its window, reverts
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-end-1
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 1
  - 1
  is: 1687968000
  says: Token 1's sale window ended before March 2024
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-end-2
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 2
  - 1
  is: 1688562000
  says: Token 2's sale window ended before March 2024
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-end-3
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 3
  - 1
  is: 1689166800
  says: Token 3's sale window ended before March 2024
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-end-4
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 4
  - 1
  is: 1689771600
  says: Token 4's sale window ended before March 2024
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-end-5
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 5
  - 1
  is: 1690376400
  says: Token 5's sale window ended before March 2024
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-end-6
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 6
  - 1
  is: 1693400400
  says: Token 6's sale window ended before March 2024
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-end-7
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 7
  - 1
  is: 1695819600
  says: Token 7's sale window ended before March 2024
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-end-8
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 8
  - 1
  is: 1698238800
  says: Token 8's sale window ended before March 2024
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-end-9
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 9
  - 1
  is: 1701266400
  says: Token 9's sale window ended before March 2024
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-end-10
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 10
  - 1
  is: 1703685600
  says: Token 10's sale window ended before March 2024
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-end-11
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 11
  - 1
  is: 1706104800
  says: Token 11's sale window ended before March 2024
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-end-12
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 12
  - 1
  is: 1709107200
  says: Token 12's sale window ended before March 2024
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-end-13
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 13
  - 1
  is: 1709118000
  says: Token 13's sale window ended before March 2024
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-window-14
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: tokenDeadlines(uint256,uint256)(uint256)
  args:
  - 14
  - 0
  reverts: true
  says: Token 14 has no sale window
  for:
  - what
  - evidence-3
  - notes
- id: window-setter
  source: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  file: sol/src/inspired-by-ledger/InspiredByLedger.sol
  lines:
  - 581
  - 584
  has: external onlyOwner
  says: setTokenDeadlines, which the owner alone can call, sets a token's sale window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  fn: owner()(address)
  is: '0xadf49b9f133fb137e82b24f06d23e49c51f586c7'
  says: The owner can reopen a sale window and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xadf49b9f133fb137e82b24f06d23e49c51f586c7'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-active
  nonce: '0xadf49b9f133fb137e82b24f06d23e49c51f586c7'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
- id: free-ids
  source: '0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79'
  file: sol/src/inspired-by-ledger/InspiredByLedger.sol
  lines:
  - 412
  - 413
  has: uint256 tokenId_,
  says: initializeToken, the owner's function that sets up a token, takes any token id, so the ids cannot be listed from state
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: _mintSignLogic is the only _verify caller and runs checkTokenValidity first; windows 1-13 ended, 0 and 14-40 unset at the block; transferSigner and setTokenDeadlines are onlyOwner"
  claims: "794c84004be99bce79943e999f57298b37310f317752a62958ce2502112f6ca5"
related: []
---

## What happens

InspiredByLedger's signed mints run only inside a token's sale window; the windows of tokens 1 to 13 ended by early 2024 and token 14 has none. The owner can open one; then signed mints need the stored signer's ECDSA signature, refused if it takes real code. EIP-7702 delegations still work.

## Evidence

- [mintSign](https://etherscan.io/address/0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79#code) runs only inside the token's sale window and accepts only the stored signer's ECDSA signature.
- [transferSigner and setTokenDeadlines](https://etherscan.io/address/0x0b51eb9d0e54c562fedc07ceba453f05b70c4b79#code) replace the signer and reopen a sale window; only the owner can call them.
- The sale windows of tokens 1 to 13 ended by early 2024; the owner is [0xadf4…86c7](https://etherscan.io/address/0xadf49b9f133fb137e82b24f06d23e49c51f586c7), an account without code.

## Reviewer notes

### Mechanism

_verify (sol/src/Helpers.sol, line 30) recovers a signer on line 35 and tests it on line 35 against the signer it keeps in storage (signer() returns 0xf678d1fabc225ba47ddc338bcd3cfb0bbae00345). Neither isValidSignature selector is in the code, so that account is never asked. transferSigner (sol/src/generic/Signable.sol, line 24) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant as far as read: _mintSignLogic checks the token's sale window (line 849) before the signature, tokens 1 to 13 all ended by 2024-02-28, and token 14 has no window. Token ids are chosen freely by initializeToken (line 412), so they cannot be listed from state: ids 0 to 1,000 and some round numbers were read, none open. The owner, an account without code that has sent transactions, can set a window with setTokenDeadlines (line 581); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that the sale windows read (tokens 1 to 14) are closed and that the owner can open one; migration notice and rating stand.

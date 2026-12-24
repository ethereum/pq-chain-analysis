---
id: light-c50cb225-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer sign swap orders here
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the taker loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  name: Light
  project: airswap
  code: verified
  code_url: https://etherscan.io/address/0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell makers that, once their account has real code, they cannot sign orders here and orders they signed
  stop settling.
evidence_level: source
checks:
- id: code
  code: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  is: contract
  bytes: 5230
  says: the contract's code is in place at the block
  for:
  - what
- id: recover
  source: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  file: Light.sol
  line: 778
  has: return digest.recover(signature);
  says: the order signature is recovered with OpenZeppelin ECDSA, which calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - what
- id: signer
  source: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  file: Light.sol
  line: 658
  has: address signer = _getSigner(hashed, signature);
  says: the recovered address is taken as the maker, with no other key compared
  for:
  - action
  - evidence-1
  - what
- id: hash-sender
  source: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  file: Light.sol
  lines:
  - 757
  - 766
  has: msg.sender,
  says: the signed order hash includes msg.sender, so only the taker it names can send it
  for:
  - evidence-2
  - justification
  - what
- id: taker-sends
  source: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  file: Light.sol
  line: 666
  has: signerToken.safeTransferFrom(signer, msg.sender, signerAmount);
  says: the caller of swap is the taker that receives the maker's tokens
  for:
  - evidence-2
  - justification
  - what
- id: pull-maker
  source: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  file: Light.sol
  line: 666
  has: safeTransferFrom(signer, msg.sender, signerAmount)
  says: the maker's tokens move from its own account to the taker
  for:
  - evidence-2
  - justification
  - whose
- id: pull-taker
  source: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  file: Light.sol
  line: 664
  has: senderToken.safeTransferFrom(msg.sender, signer, senderAmount);
  says: the taker's tokens move from its own account to the maker
  for:
  - whose
  - justification

- id: no-1271
  selector: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - action
  - evidence-1
  - what
- id: no-1271-magic
  bytecode: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value does not appear in the code
  for:
  - action
  - evidence-1
  - what
- id: no-owner
  selector: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  fn: owner()
  absent: true
  says: the code has no owner getter
  for:
  - what
- id: no-pause
  selector: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: chain
  call: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  fn: DOMAIN_CHAIN_ID()(uint256)
  is: 1
  says: the order domain is mainnet, so swap's chain-id check passes
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: team
  source: '0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3'
  file: Light.sol
  line: 575
  has: Simple atomic swap used on the AirSwap network
  says: the verified source names this contract AirSwap's swap
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c50cb225, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AirSwap Light: the maker of an order is whatever ecrecover returns (lines 658, 778; no ERC-1271),
    and the signed hash includes msg.sender, so only the taker sends the swap; a maker can cancel its own orders
    without migrating. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim rule
    (15:00 UTC on #209): the maker loses and the taker sends the checking call; a maker sending its own order would
    trade with itself. Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. AirSwap Light: the maker of an order is whatever ecrecover returns (lines 658, 778; no ERC-1271), and the signed hash includes msg.sender, so only the taker sends the swap; a maker can cancel its own orders without migrating. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the maker loses and the taker sends the checking call; a maker sending its own order would trade with itself. Refuter agrees; no corrections."
  claims: "73b21df463a509673b0b3c248492ed30a3c5218f05e8afec9a45c44718a61caf"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the taker loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "725d32ce8bb035bf8ce2ca88e56bd371daadcccd70710b58823dfdf2d598b555"

related: []
---

## What happens

This swap settles a trade when a taker sends an order its maker signed with ECDSA; it has no owner or pause. The taker sends the swap and loses it if the maker's signature fails, so it can call the maker's wallet first. An EIP-7702 delegation still works.

## Evidence

- [swap](https://etherscan.io/address/0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3#code) takes the maker to be whatever address ecrecover returns from the order; the code has no ERC-1271 path.
- [swap](https://etherscan.io/address/0xc50cb225e0f45e814fd41bcb3a120463ab1f04c3#code) binds the order to its sender, the taker, and pulls the maker's tokens from its own account to the taker.

## Reviewer notes

### Mechanism

swap (Light.sol, lines 637-677) hashes the order under EIP-712 with msg.sender as senderWallet (lines 747-767), recovers the maker with OpenZeppelin ECDSA.recover (line 778, ecrecover at line 483) and takes the recovered address as the signer (line 658). It checks the signer's nonce (lines 660-662), moves the sender's tokens from msg.sender to the signer (line 664) and the signer's tokens from the signer to msg.sender (line 666), both with safeTransferFrom from the parties' own accounts. No stored key is compared: the recovered address is the maker. No function lets a maker trade by direct call; cancel and cancelUpTo (lines 685-701) only void the caller's own nonces. Under EIP-8151 alone a maker whose account has real code recovers to nothing, so no order it signs settles. The taker sends the call and loses by it (the swap fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code has neither the isValidSignature(bytes32,bytes) selector nor the 0x1626ba7e magic value.
- Ruled out: a fixed gas amount: the recovery is Solidity's built-in ecrecover in OpenZeppelin ECDSA, which forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a signature relied on before the check: each order is checked in the same call that settles it, and the maker can void its own orders with cancel or cancelUpTo, so this is a notice, not a rated finding.
- Ruled out: a direct path for the maker: the only state-changing functions are swap, cancel and cancelUpTo; only swap moves tokens, and only on the maker's signature.
- Ruled out: funds locked: the contract holds 0 ETH at the block and escrows nothing by design; tokens move between the parties' own accounts within swap.
- Ruled out: an owner, pause or upgrade: the code has no owner(), pause() or paused() selector, and the tool found no proxy slot or delegatecall.
- Ruled out: a dead deployment: DOMAIN_CHAIN_ID is 1 at the block, so the chain-id check passes on mainnet; the contract's recent use was not read and the card does not claim it is used.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.

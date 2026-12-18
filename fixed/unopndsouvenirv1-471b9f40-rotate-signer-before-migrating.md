---
id: unopndsouvenirv1-471b9f40-rotate-signer-before-migrating
format: 2
title: 'UnopndSouvenirV1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is shut at the block (its window ended). The owner can open a new one; then a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x471b9f40fd746290e988a28e53a20a3ede69aef1'
  name: UnopndSouvenirV1
  code: verified
  code_url: https://etherscan.io/address/0x471b9f40fd746290e988a28e53a20a3ede69aef1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03844b1bf51729a3e9f56a27883f6abcddba29a6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setRedeemCodeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x471b9f40fd746290e988a28e53a20a3ede69aef1'
  file: contracts/UnopndSouvenirV1.sol
  line: 60
  has: redeemCodeSigner == redeemCode.recover(sig),
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x471b9f40fd746290e988a28e53a20a3ede69aef1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x471b9f40fd746290e988a28e53a20a3ede69aef1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x471b9f40fd746290e988a28e53a20a3ede69aef1'
  file: contracts/UnopndSouvenirV1.sol
  line: 31
  has: function setRedeemCodeSigner
  says: setRedeemCodeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x471b9f40fd746290e988a28e53a20a3ede69aef1'
  fn: redeemCodeSigner()(address)
  is: '0x7323da74928deaba84106f3d1574b526d1c97de1'
  says: The signer it keeps in storage is 0x7323da74928deaba84106f3d1574b526d1c97de1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7323da74928deaba84106f3d1574b526d1c97de1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0x471b9f40fd746290e988a28e53a20a3ede69aef1'
  file: contracts/UnopndSouvenirV1.sol
  line: 23
  has: require(mintableUntil[id] > block.timestamp, "Not mintable");
  says: mint reverts unless the token id's mint window ends after the block's time
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: windows-count
  storage: '0x471b9f40fd746290e988a28e53a20a3ede69aef1'
  slot: '8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the mintableUntil array holds one window at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-0
  call: '0x471b9f40fd746290e988a28e53a20a3ede69aef1'
  fn: mintableUntil(uint256)(uint256)
  args:
  - '0'
  is: '1640962800'
  says: the window of token id 0 ended at 1640962800 (2021-12-31), before the block's time
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-1
  call: '0x471b9f40fd746290e988a28e53a20a3ede69aef1'
  fn: mintableUntil(uint256)(uint256)
  args:
  - '1'
  reverts: true
  says: there is no second window at the block
  for:
  - what
  - evidence-3
  - notes
- id: window-setter
  source: '0x471b9f40fd746290e988a28e53a20a3ede69aef1'
  file: contracts/UnopndSouvenirV1.sol
  lines:
  - 35
  - 41
  has: function registerNew(string memory uri_, uint256 timestamp) public onlyOwner { require(timestamp > block.timestamp, "This is not mintable"); _uri.push(uri_); mintableUntil.push(timestamp);
  says: the owner can register a new token id with a mint window that ends in the future
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x471b9f40fd746290e988a28e53a20a3ede69aef1'
  fn: owner()(address)
  is: '0x03844b1bf51729a3e9f56a27883f6abcddba29a6'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x03844b1bf51729a3e9f56a27883f6abcddba29a6'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x03844b1bf51729a3e9f56a27883f6abcddba29a6'
  min: 1
  says: the owner's account has sent transactions, so it can open a new window
  for:
  - what
  - action
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint checks only redeemCode.recover(sig) against the stored redeemCodeSigner (line 60). The onlyOwner setRedeemCodeSigner (line 31) rotates it, and signer 0x7323\u20267de1 has no code at the block."
  claims: "b7939aa1c767e9adcc861d0b68bfcbfa1f4065bc2dbb95c5616e4baa769340ce"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (line 60) compares redeemCode.recover(sig) with stored redeemCodeSigner, no 1271; onlyOwner setRedeemCodeSigner (31) rotates it; registerNew (35-41) lets the live owner reopen the ended window"
  claims: "fdbd07f60ca6e527f52be4157b78099e87b6b5e946ec44846785c1ab6ebfb4c7"
related: []
---

## What happens

UnopndSouvenirV1 checks the stored signer's ECDSA signature for mints, but mint is shut at the block: its only mint window ended in 2021. The owner can open a new one with registerNew; then a signer that takes real code breaks mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x471b9f40fd746290e988a28e53a20a3ede69aef1#code) requires the token's mint window to be open, then recovers the signature with ECDSA against the stored signer.
- [registerNew and setRedeemCodeSigner](https://etherscan.io/address/0x471b9f40fd746290e988a28e53a20a3ede69aef1#code) open a new mint window and replace the signer; only the owner can call them.
- The one window ended on 2021-12-31; the signer is [0x7323…7de1](https://etherscan.io/address/0x7323da74928deaba84106f3d1574b526d1c97de1) and the owner [0x0384…29a6](https://etherscan.io/address/0x03844b1bf51729a3e9f56a27883f6abcddba29a6), accounts without code.

## Reviewer notes

### Mechanism

mint (contracts/UnopndSouvenirV1.sol, line 53) recovers a signer on line 60 and tests it on line 60 against the signer it keeps in storage (redeemCodeSigner() returns 0x7323da74928deaba84106f3d1574b526d1c97de1). Neither isValidSignature selector is in the code, so that account is never asked. setRedeemCodeSigner (contracts/UnopndSouvenirV1.sol, line 31) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint requires mintableUntil[id] > block.timestamp (line 23); the array holds one entry (slot 8 is 1) and mintableUntil(0) is 1640962800, before the block's time. The owner, an account without code that has sent transactions, can push a new id with a future window through registerNew (lines 35 to 41); the path is not closed for good. No signature recovery by this address is on record.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#518) states the ended mint window and the owner's way to open a new one; migration notice and rating stand.

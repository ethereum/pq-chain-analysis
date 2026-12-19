---
id: nft-garage-minter-fe0291f5-rotate-signer-before-migrating
format: 2
title: 'NFT_Garage_Minter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhiteListMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe0291f573b640284b91f05fdfc3477a86b1613c'
  name: NFT_Garage_Minter
  code: verified
  code_url: https://etherscan.io/address/0xfe0291f573b640284b91f05fdfc3477a86b1613c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x68685230ad0f1491d0e0a680e9818a4c23e5071c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWhitelistSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfe0291f573b640284b91f05fdfc3477a86b1613c'
  file: contracts/common/EIP712Whitelisting.sol
  line: 56
  has: return digest.recover(signature) == whitelistSigningKey;
  says: checkWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfe0291f573b640284b91f05fdfc3477a86b1613c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfe0291f573b640284b91f05fdfc3477a86b1613c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfe0291f573b640284b91f05fdfc3477a86b1613c'
  file: contracts/common/EIP712Whitelisting.sol
  line: 40
  has: function setWhitelistSigningAddress
  says: setWhitelistSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xfe0291f573b640284b91f05fdfc3477a86b1613c'
  file: 'NFT_Garage_Minter.sol'
  line: 107
  has: 'require(isWhitelist, "Is in public mode");'
  says: 'whiteListMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xfe0291f573b640284b91f05fdfc3477a86b1613c'
  fn: 'isWhitelist()(bool)'
  is: false
  says: 'isWhitelist at the block: whiteListMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xfe0291f573b640284b91f05fdfc3477a86b1613c'
  file: 'NFT_Garage_Minter.sol'
  lines: [305, 306]
  has: 'function setIsWhiteList(bool _state) external onlyOwner { isWhitelist = _state;'
  says: 'the owner can turn it on with setIsWhiteList'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xfe0291f573b640284b91f05fdfc3477a86b1613c'
  fn: 'owner()(address)'
  is: '0x68685230ad0f1491d0e0a680e9818a4c23e5071c'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: EIP712Whitelisting.sol:56 compares an ECDSA recovery only with stored whitelistSigningKey; no 1271 selector; owner-only setWhitelistSigningAddress (line 40) can rotate it, owner is a live EOA."
  claims: "55fd95b47fd191313c76620c9f95a5bd7fa9cd2680fcb3f32d6c1244b9cd20c2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whiteListMint is shut at the block (isWhitelist() read; NFT_Garage_Minter.sol:107); the owner can reopen it with setIsWhiteList (line 305); recovery against the signer, no 1271 selector."
  claims: "f449832d5d354a159b2faaf1d1eba065a6d6e9bf531c003b2b88e3361bbcce89"
related: []
---

## What happens

NFT_Garage_Minter's whiteListMint checks the stored signer's ECDSA signature, and at the block whiteListMint is shut: isWhitelist is off. The owner can turn it on; then a signer that takes real code breaks whiteListMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [checkWhitelist](https://etherscan.io/address/0xfe0291f573b640284b91f05fdfc3477a86b1613c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigningAddress](https://etherscan.io/address/0xfe0291f573b640284b91f05fdfc3477a86b1613c#code) changes the signer; only the owner can call it.
- At the block isWhitelist is off; the owner can turn it on with [setIsWhiteList](https://etherscan.io/address/0xfe0291f573b640284b91f05fdfc3477a86b1613c#code).

## Reviewer notes

### Mechanism

checkWhitelist (contracts/common/EIP712Whitelisting.sol, line 44) recovers a signer on line 56 and tests it on line 56 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigningAddress (contracts/common/EIP712Whitelisting.sol, line 40) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isWhitelist() is false at the block, so whiteListMint reverts (line 107). The owner, an account without code that has sent transactions, can turn it on with setIsWhiteList (line 305); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.

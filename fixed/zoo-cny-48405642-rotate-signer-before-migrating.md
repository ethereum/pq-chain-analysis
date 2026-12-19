---
id: zoo-cny-48405642-rotate-signer-before-migrating
format: 2
title: 'Zoo_CNY: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "Supply is used up. If the owner adds supply, a signer with real code breaks whitelist mints; it can be replaced first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x484056420889ccc1d16017ee6567311b6a025665'
  name: Zoo_CNY
  code: verified
  code_url: https://etherscan.io/address/0x484056420889ccc1d16017ee6567311b6a025665#code
  copies: 1
  upgradeable: 'no'
  admin: '0x483190c72d60554a7b677a3736f51e7d4379678c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setWhitelistSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x484056420889ccc1d16017ee6567311b6a025665'
  file: contracts/EIP712Whitelisting.sol
  line: 44
  has: address recoveredAddress = digest.recover(signature);
  says: check recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x484056420889ccc1d16017ee6567311b6a025665'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x484056420889ccc1d16017ee6567311b6a025665'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x484056420889ccc1d16017ee6567311b6a025665'
  file: contracts/EIP712Whitelisting.sol
  line: 45
  has: require(recoveredAddress == whitelistSigningKey, "Invalid Signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x484056420889ccc1d16017ee6567311b6a025665'
  file: contracts/EIP712Whitelisting.sol
  line: 31
  has: function setWhitelistSigningAddress
  says: setWhitelistSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xae7913df09e2979e877bcb2971bc5e96df33e70a'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply-condition
  source: '0x484056420889ccc1d16017ee6567311b6a025665'
  file: contracts/Zoo_CNY.sol
  line: 53
  has: "require(_tokenIdCounter.current() <= maxSupply, \"Out of stock.\");"
  says: whitelistMint needs the next token id within maxSupply, before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: counter
  storage: '0x484056420889ccc1d16017ee6567311b6a025665'
  slot: 10
  is: '0x00000000000000000000000000000000000000000000000000000000000000c9'
  says: The next token id (slot 10) is 201
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: max-supply
  call: '0x484056420889ccc1d16017ee6567311b6a025665'
  fn: maxSupply()(uint256)
  is: '200'
  says: maxSupply is 200, below the next token id
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply-setter
  source: '0x484056420889ccc1d16017ee6567311b6a025665'
  file: contracts/Zoo_CNY.sol
  lines:
  - 37
  - 38
  has: "function addSupply(uint256 amount) external onlyOwner { maxSupply += amount;"
  says: The owner can add supply
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x484056420889ccc1d16017ee6567311b6a025665'
  fn: owner()(address)
  is: '0x483190c72d60554a7b677a3736f51e7d4379678c'
  says: The owner can add supply and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0x483190c72d60554a7b677a3736f51e7d4379678c'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x483190c72d60554a7b677a3736f51e7d4379678c'
  min: 1
  says: The owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: check (EIP712Whitelisting.sol:44-45) compares with whitelistSigningKey; counter 201 > maxSupply 200; owner EOA can addSupply (Zoo_CNY.sol:37) and replace the signer"
  claims: "5a466f282221e98a889c46a17f12a5fb0edb820cf4da5ecc45e7e22cb39abd37"
related: []
---

## What happens

Zoo_CNY's whitelist mint, its only signed function, is closed: all 200 tokens are minted. The owner can add supply; then whitelist mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x484056420889ccc1d16017ee6567311b6a025665#code) needs the next token id within maxSupply, then checks an ECDSA signature against the stored signer.
- [addSupply and setWhitelistSigningAddress](https://etherscan.io/address/0x484056420889ccc1d16017ee6567311b6a025665#code) add supply and replace the signer; only the owner can call them.
- The next token id is 201 and maxSupply 200; the owner is [0x4831…678c](https://etherscan.io/address/0x483190c72d60554a7b677a3736f51e7d4379678c), an account without code.

## Reviewer notes

### Mechanism

check (contracts/EIP712Whitelisting.sol, line 35) recovers a signer on line 44 and tests it on line 45 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigningAddress (contracts/EIP712Whitelisting.sol, line 31) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the next token id (slot 10) is 201 and maxSupply() is 200, and whitelistMint (Zoo_CNY.sol, line 53) needs the id within maxSupply. The unsigned mint() needs publicMint, which is false. The owner, an account without code that has sent transactions, can add supply with addSupply (lines 37-38); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the used-up supply and how it reopens; migration notice and rating stand.

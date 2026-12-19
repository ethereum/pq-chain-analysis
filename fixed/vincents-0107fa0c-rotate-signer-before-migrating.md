---
id: vincents-0107fa0c-rotate-signer-before-migrating
format: 2
title: 'Vincents: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0107fa0cbcf04c87184f5f3076000e5e4d1d7693'
  name: Vincents
  code: verified
  code_url: https://etherscan.io/address/0x0107fa0cbcf04c87184f5f3076000e5e4d1d7693#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc447116ccb47dee68b5fc5738740002be02f9c07'
value:
  usd: 5897
  basis: held
activity:
  txs_90d: 63
impact: liveness
action: Replace the signer with _setSignerWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0107fa0cbcf04c87184f5f3076000e5e4d1d7693'
  file: contracts/vincents.sol
  line: 161
  has: return requestHash == hash && ECDSA.recover(messageDigest, signature) == _signerWallet;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0107fa0cbcf04c87184f5f3076000e5e4d1d7693'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0107fa0cbcf04c87184f5f3076000e5e4d1d7693'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0107fa0cbcf04c87184f5f3076000e5e4d1d7693'
  file: contracts/vincents.sol
  line: 145
  has: function _setSignerWallet
  says: _setSignerWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xc682f7d7563247711c58853b7e0b48fdc4fed24f'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - notes
  - justification
  - what
- id: start-condition
  source: '0x0107fa0cbcf04c87184f5f3076000e5e4d1d7693'
  file: contracts/vincents.sol
  line: 116
  has: require (saleStages[1].startTime > 0 && block.timestamp >= saleStages[1].startTime, "Sale has not started yet");
  says: whitelistMint reverts unless the whitelist start time is set and has passed
  for:
  - what
  - evidence-1
  - notes
- id: verify-call
  source: '0x0107fa0cbcf04c87184f5f3076000e5e4d1d7693'
  file: contracts/vincents.sol
  line: 118
  has: require(verifySignature(hash, signature) == true, "Incorrect Signature");
  says: whitelistMint checks the signature after the start time
  for:
  - what
  - evidence-1
  - notes
- id: start-now
  call: '0x0107fa0cbcf04c87184f5f3076000e5e4d1d7693'
  fn: getSaleStatus(uint8)(uint32,uint64,uint16)
  args:
  - 1
  is:
  - 0
  - 100000000000000000
  - 6000
  says: the whitelist stage has start time 0 at the block, so whitelistMint reverts
  for:
  - what
  - evidence-3
  - notes
- id: start-setter
  source: '0x0107fa0cbcf04c87184f5f3076000e5e4d1d7693'
  file: contracts/vincents.sol
  lines:
  - 74
  - 75
  has: function setSaleTime(uint8 stage, uint32 time) public onlyOwner { saleStages[stage].startTime = time;
  says: the owner can set the start time of any stage
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x0107fa0cbcf04c87184f5f3076000e5e4d1d7693'
  fn: owner()(address)
  is: '0xc447116ccb47dee68b5fc5738740002be02f9c07'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xc447116ccb47dee68b5fc5738740002be02f9c07'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xc447116ccb47dee68b5fc5738740002be02f9c07'
  min: 1
  says: the owner's account has sent transactions, so it can set the start time
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint (vincents.sol:116-118) gates on stage-1 start time (0 at block) then ECDSA-checks _signerWallet (line 161); owner-only setSaleTime/_setSignerWallet (74,145)"
  claims: "56d533fbc6ce724ab97072395356978d2f68736a89f9a8090abdd3b3ced90581"
related: []
---

## What happens

Vincents checks the stored signer's ECDSA signature for whitelist mints, but that sale is shut at the block: its start time is unset. The owner can set it; then a signer that takes real code breaks those mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x0107fa0cbcf04c87184f5f3076000e5e4d1d7693#code) requires a whitelist start time above zero and past, then recovers the signature with ECDSA against the stored signer.
- [setSaleTime and _setSignerWallet](https://etherscan.io/address/0x0107fa0cbcf04c87184f5f3076000e5e4d1d7693#code) set the start time and replace the signer; only the owner can call them.
- The whitelist start time is 0 at the block; the owner is [0xc447…9c07](https://etherscan.io/address/0xc447116ccb47dee68b5fc5738740002be02f9c07), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/vincents.sol, line 157) recovers a signer on line 161 and tests it on line 161 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _setSignerWallet (contracts/vincents.sol, line 145) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistMint, the only function that calls verifySignature for a state change, requires saleStages[1].startTime > 0 (line 116), and getSaleStatus(1) gives startTime 0 at the block. The owner, an account without code that has sent transactions, can set it with setSaleTime (line 74); the path is not closed for good. It last recovered a signature on record on 2022-11-29, recovering 0xc682…d24f.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states the unset whitelist start time and the owner's way to set it; migration notice and rating stand.

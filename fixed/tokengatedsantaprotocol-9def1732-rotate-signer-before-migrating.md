---
id: tokengatedsantaprotocol-9def1732-rotate-signer-before-migrating
format: 2
title: 'TokenGatedSantaProtocol: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Adding gifts is shut at the block (registration ended). The owner can reopen it; then a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  name: TokenGatedSantaProtocol
  code: verified
  code_url: https://etherscan.io/address/0x9def1732bc09f0026b2df31121e79709c3f6dc6d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xecd85f15adbc6967d48419a93b9866f85b0ae58b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  file: src/contracts/santa/SantaProtocol.sol
  line: 366
  has: address signer = ethSignedMessageHash.recover(sig);
  says: validateGiftHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  file: src/contracts/santa/SantaProtocol.sol
  line: 367
  has: return signer == s_signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  file: src/contracts/santa/SantaProtocol.sol
  line: 202
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  fn: getSigner()(address)
  is: '0xbf6b2273bbb4489e2eff99ae43ff148f04849b6e'
  says: The signer it keeps in storage is 0xbf6b2273bbb4489e2eff99ae43ff148f04849b6e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbf6b2273bbb4489e2eff99ae43ff148f04849b6e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  file: src/contracts/santa/SantaProtocol.sol
  line: 382
  has: if (block.timestamp > s_registrationEnd) revert RegistrationEnded();
  says: adding a gift reverts once the registration end time has passed
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-now
  call: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  fn: getRegistrationEnd()(uint256)
  is: 1703145600
  says: registration ends at timestamp 1703145600, before the block's timestamp 1794969479
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: redemption-now
  call: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  fn: getRedemptionStart()(uint256)
  is: 1703178000
  says: redemption starts at timestamp 1703178000, which a new registration end must stay below
  for:
  - notes
- id: gift-reverts
  call: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  data: '0xbf785200000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008d7c0242953446436f34b4c78fe9da38c73668d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2ee88f50'
  says: the token-gated addGift reverts with RegistrationEnded() at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: gate-set
  call: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  fn: getTokenGateContract()(address)
  is: '0x08d7c0242953446436f34b4c78fe9da38c73668d'
  says: the pool is token gated, so only the five-argument addGift is open
  for:
  - notes
- id: gate-revert
  source: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  file: src/contracts/santa/TokenGatedSantaProtocol.sol
  line: 112
  has: if (address(TOKEN_GATE_CONTRACT) != address(0)) revert TokenGated();
  says: the three-argument addGift reverts while a token gate is set
  for:
  - notes
- id: gate-recover
  source: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  file: src/contracts/santa/TokenGatedSantaProtocol.sol
  lines:
  - 210
  - 211
  has: address signer = ethSignedMessageHash.recover(sig); return signer == s_signer;
  says: validateTokenGateSignature recovers with ECDSA and compares with the same stored signer
  for:
  - notes
- id: redemption-setter
  source: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  file: src/contracts/santa/SantaProtocol.sol
  lines:
  - 228
  - 230
  has: function setRedemptionStart(uint256 newRedemptionStart) public onlyOwner { if (newRedemptionStart <= s_registrationEnd) revert RedemptionMustHappenAfterRegistration(); s_redemptionStart = newRedemptionStart.toUint32();
  says: the owner can move the redemption start later
  for:
  - what
  - action
  - evidence-2
  - notes
- id: window-setter
  source: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  file: src/contracts/santa/SantaProtocol.sol
  lines:
  - 217
  - 221
  has: function setRegistrationEnd(uint256 newRegistrationEnd) public onlyOwner { if (s_redemptionStart != 0 && newRegistrationEnd >= s_redemptionStart) { revert RedemptionMustHappenAfterRegistration(); } s_registrationEnd = newRegistrationEnd.toUint32();
  says: the owner can set a later registration end, below the redemption start
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x9def1732bc09f0026b2df31121e79709c3f6dc6d'
  fn: owner()(address)
  is: '0xecd85f15adbc6967d48419a93b9866f85b0ae58b'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xecd85f15adbc6967d48419a93b9866f85b0ae58b'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xecd85f15adbc6967d48419a93b9866f85b0ae58b'
  min: 1
  says: the owner's account has sent transactions, so it can reopen registration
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Source lines 366-367 recover and compare to s_signer; owner-only setSigner (line 202) has a live owner; getSigner is 0xbf6b\u20269b6e with no code; no 1271 selector."
  claims: "06cb8cb195e3ec007b60fb8befa40fbbf817c26d3a4fadc2632b6d48e1133eec"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addGift recovers with ECDSA against s_signer (SantaProtocol.sol:366-367, TokenGated 210-211), REQUIRES_SIGNATURE is true; registration ended but owner-only setters (217, 228) and setSigner (202) can reopen and rotate"
  claims: "0d586cac70748ecd30b5bbd7ebb6aece3191d8666227c2e7fa5c767465b08cff"
related: []
---

## What happens

TokenGatedSantaProtocol checks the stored signer's ECDSA signature when a gift is added, but this is shut at the block: registration has ended. The owner can reopen it by moving the dates; then a signer with real code breaks it. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [addGift](https://etherscan.io/address/0x9def1732bc09f0026b2df31121e79709c3f6dc6d#code) reverts once the registration end time has passed, then recovers the signature with ECDSA against the stored signer.
- [setRedemptionStart, setRegistrationEnd and setSigner](https://etherscan.io/address/0x9def1732bc09f0026b2df31121e79709c3f6dc6d#code) move the dates and replace the signer; only the owner can call them.
- Registration ended before the block; the owner is [0xecd8…e58b](https://etherscan.io/address/0xecd85f15adbc6967d48419a93b9866f85b0ae58b), an account without code.

## Reviewer notes

### Mechanism

validateGiftHashSignature (src/contracts/santa/SantaProtocol.sol, line 358) recovers a signer on line 366 and tests it on line 367 against the signer it keeps in storage (getSigner() returns 0xbf6b2273bbb4489e2eff99ae43ff148f04849b6e). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/contracts/santa/SantaProtocol.sol, line 202) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: addGift requires block.timestamp <= s_registrationEnd (SantaProtocol.sol, line 382); getRegistrationEnd() is 1703145600 and getRedemptionStart() 1703178000 at the block, whose timestamp is 1794969479, and a call to addGift reverts with RegistrationEnded(). With the token gate set, the three-argument addGift reverts (TokenGatedSantaProtocol.sol, line 112) and the five-argument one recovers in validateTokenGateSignature (lines 210-211) against the same stored signer. The owner, an account without code that has sent transactions, can call setRedemptionStart (line 228) and then setRegistrationEnd (line 217) to reopen it; the path is not closed for good.
- Ruled out: No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states the ended registration window and the owner's way to reopen it; migration notice and rating stand.

---
id: pickmint721-659127a5-rotate-signer-before-migrating
format: 2
title: 'PickMint721: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "All ids below maxSupply (22) already exist; no positive mint remains. The owner can burn one to free it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x659127a5e395cc4c62e5e551115d0f79bd7341b6'
  name: PickMint721
  code: verified
  code_url: https://etherscan.io/address/0x6cd200c3147139c7dbc58959e014a96e6d6eab69#code
  proxy_of: '0x6cd200c3147139c7dbc58959e014a96e6d6eab69'
  copies: 3
  family: 1bc55f090f262b7c8ce7d3b6174021a5
  upgradeable: 'no'
  admin: '0x8314842059387b49a26bede4f7d30a1d987eb139'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6cd200c3147139c7dbc58959e014a96e6d6eab69'
  file: contracts/libraries/SignatureProtected.sol
  line: 28
  has: ECDSA.recover(generateHash(packedParams), signature) ==
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6cd200c3147139c7dbc58959e014a96e6d6eab69'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6cd200c3147139c7dbc58959e014a96e6d6eab69'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6cd200c3147139c7dbc58959e014a96e6d6eab69'
  file: contracts/libraries/SignatureProtected.sol
  line: 19
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x659127a5e395cc4c62e5e551115d0f79bd7341b6'
  fn: signerAddress()(address)
  is: '0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2'
  says: The signer it keeps in storage is 0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-gate
  source: '0x6cd200c3147139c7dbc58959e014a96e6d6eab69'
  file: contracts/mint/PickMint721.sol
  lines:
  - 56
  - 61
  has: 'require(_ids[i] < maxSupply, "Invalid ID to be minted"); if (!erc721Contract.exists(_ids[i])) { _amount++;'
  says: mint only counts an id toward _amount when it is below maxSupply and does not already exist
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: max-supply
  call: '0x659127a5e395cc4c62e5e551115d0f79bd7341b6'
  fn: maxSupply()(uint256)
  is: '22'
  says: maxSupply is 22, so valid ids are 0 through 21
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-0
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '0'
  is: 'true'
  says: token id 0 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-1
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '1'
  is: 'true'
  says: token id 1 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-2
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '2'
  is: 'true'
  says: token id 2 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-3
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '3'
  is: 'true'
  says: token id 3 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-4
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '4'
  is: 'true'
  says: token id 4 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-5
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '5'
  is: 'true'
  says: token id 5 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-6
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '6'
  is: 'true'
  says: token id 6 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-7
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '7'
  is: 'true'
  says: token id 7 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-8
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '8'
  is: 'true'
  says: token id 8 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-9
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '9'
  is: 'true'
  says: token id 9 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-10
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '10'
  is: 'true'
  says: token id 10 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-11
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '11'
  is: 'true'
  says: token id 11 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-12
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '12'
  is: 'true'
  says: token id 12 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-13
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '13'
  is: 'true'
  says: token id 13 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-14
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '14'
  is: 'true'
  says: token id 14 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-15
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '15'
  is: 'true'
  says: token id 15 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-16
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '16'
  is: 'true'
  says: token id 16 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-17
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '17'
  is: 'true'
  says: token id 17 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-18
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '18'
  is: 'true'
  says: token id 18 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-19
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '19'
  is: 'true'
  says: token id 19 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-20
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '20'
  is: 'true'
  says: token id 20 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-21
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: exists(uint256)(bool)
  args:
  - '21'
  is: 'true'
  says: token id 21 already exists
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-maxsupply-setter
  source: '0x6cd200c3147139c7dbc58959e014a96e6d6eab69'
  file: contracts/libraries/SupplyControl.sol
  lines:
  - 9
  - 10
  has: 'function initSupplyControl(uint256 _maxSupply) internal { maxSupply = _maxSupply;'
  says: maxSupply is written only once, by the initializer; no external setter exists in SupplyControl
  for:
  - what
  - notes
- id: burn-exists
  source: '0x6cd200c3147139c7dbc58959e014a96e6d6eab69'
  file: contracts/tokens/Base721.sol
  line: 82
  has: function burn(uint256[] memory _ids) external onlyBurner burnIsNotLocked
  says: burn frees an id (exists() becomes false) once a burner calls it
  for:
  - what
  - action
  - evidence-2
  - notes
- id: burn-not-locked
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: isBurnLocked()(bool)
  is: 'false'
  says: burning is not locked at the block
  for:
  - what
  - action
  - notes
- id: add-burner-setter
  source: '0x6cd200c3147139c7dbc58959e014a96e6d6eab69'
  file: contracts/libraries/ProtectedMintBurn.sol
  line: 50
  has: function addBurner(address _burner) external onlyOwner
  says: The owner can grant itself (or any address) the burner role
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x5e6377acf9a25486fdc42108a52db9448a670449'
  fn: owner()(address)
  is: '0x8314842059387B49A26BEde4f7d30A1D987EB139'
  says: The owner of the NFT contract (same as PickMint721's) can grant burner and reopen minting
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x8314842059387b49a26bede4f7d30a1d987eb139'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x8314842059387b49a26bede4f7d30a1d987eb139'
  min: 1
  says: The owner's transaction count at the block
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
  note: "tools/verify_card.py, another model, from --prepare: All ids 0-21 exist (maxSupply 22, no setter), so mint (PickMint721.sol:56-61) mints nothing; owner (EOA) can addBurner+burn (burn not locked) and reopen the signed mint"
  claims: "19b798424e8a1f70b7a9c3098db14ebb394448e0789672b11f89b310eff9666a"
related: []
---

## What happens

mint only counts an id toward the amount when it is below maxSupply (22) and not already minted; every id 0-21 already exists. The owner can free one via addBurner+burn; then mint checks an ECDSA signature, failing if the signer takes real code.

## Evidence

- [mint](https://etherscan.io/address/0x6cd200c3147139c7dbc58959e014a96e6d6eab69#code) only counts an id as mintable when it is below maxSupply (22) and not already existing; all 22 ids already exist.
- [addBurner and burn](https://etherscan.io/address/0x6cd200c3147139c7dbc58959e014a96e6d6eab69#code) let the owner free an id; only the owner can call addBurner, and burning is not locked.
- maxSupply is 22 with no setter; the owner is [0x8314…EB139](https://etherscan.io/address/0x8314842059387b49a26bede4f7d30a1d987eb139), an account without code.

## Reviewer notes

### Mechanism

validateSignature (contracts/libraries/SignatureProtected.sol, line 23) recovers a signer on line 28 and tests it on line 28 against the signer it keeps in storage (signerAddress() returns 0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/libraries/SignatureProtected.sol, line 19) writes it. The signer's account holds an EIP-7702 delegation to 0x8a67b5020ee254ef48e3b6a04927f39baf7e408a. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint (lines 56-61) requires an id below maxSupply (22, no setter) that does not already exist; all 22 ids exist. The owner, an account without code that has sent transactions, can reopen it by granting itself burner (addBurner) and calling burn; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states every id already minted and the owner's addBurner/burn that reopens mint; migration notice and rating stand.

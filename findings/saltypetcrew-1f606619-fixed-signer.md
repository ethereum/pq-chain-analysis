---
id: saltypetcrew-1f606619-fixed-signer
format: 2
title: SaltyPetCrew signed mints stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f606619fdf216faa714bc84d6793d870af00e73'
  name: SaltyPetCrew
  code: verified
  code_url: https://etherscan.io/address/0x1f606619fdf216faa714bc84d6793d870af00e73#code
  copies: 1
  upgradeable: 'no'
  admin: '0x510f48bd365ec58f58d7978a362f0ae2e3b7c953'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code, or deploy a new contract with a new signer before it migrates.
evidence_level: source
checks:
- id: recover
  source: '0x1f606619fdf216faa714bc84d6793d870af00e73'
  file: contracts/Pets.sol
  lines:
  - 64
  - 67
  has: .recover(signature) == _signer;
  says: _verifySignature recovers the signer with ECDSA and compares it with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: unlock
  source: '0x1f606619fdf216faa714bc84d6793d870af00e73'
  file: contracts/Pets.sol
  lines:
  - 78
  - 81
  has: _verifySignature(signature, _tokenId, msg.sender),
  says: unlockPet requires a valid signature before it mints
  for:
  - evidence-1
  - what
- id: signer-set
  source: '0x1f606619fdf216faa714bc84d6793d870af00e73'
  file: contracts/Pets.sol
  line: 36
  has: _signer = __signer;
  says: the signer is written in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x1f606619fdf216faa714bc84d6793d870af00e73'
  slot: '0x9'
  is: '0x000000000000000000000000b1207a870efeb6275401fb34f9e3c4cd6e8516eb'
  says: the stored signer is 0xb1207a870efeb6275401fb34f9e3c4cd6e8516eb
  for:
  - action
  - evidence-2
  - what
- id: signer-code
  code: '0xb1207a870efeb6275401fb34f9e3c4cd6e8516eb'
  is: empty
  says: the signer account has no code
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x1f606619fdf216faa714bc84d6793d870af00e73'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1f606619fdf216faa714bc84d6793d870af00e73'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: state
  call: '0x1f606619fdf216faa714bc84d6793d870af00e73'
  fn: currentState()(uint8)
  is: '0'
  says: minting is paused
  for:
  - justification
  - what
- id: supply
  call: '0x1f606619fdf216faa714bc84d6793d870af00e73'
  fn: totalSupply()(uint256)
  is: '1'
  says: one pet has been minted
  for:
  - what
- id: state-setter
  source: '0x1f606619fdf216faa714bc84d6793d870af00e73'
  file: contracts/Pets.sol
  lines:
  - 45
  - 47
  has: currentState = _newState;
  says: the owner can set the contract state, reopening minting
  for:
  - justification
  - what
- id: owner
  call: '0x1f606619fdf216faa714bc84d6793d870af00e73'
  fn: owner()(address)
  is: '0x510f48bd365ec58f58d7978a362f0ae2e3b7c953'
  says: ownership has not been renounced
  for:
  - what
- id: owner-code
  code: '0x510f48bd365ec58f58d7978a362f0ae2e3b7c953'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: "who-sends"
  source: "0x1f606619fdf216faa714bc84d6793d870af00e73"
  file: "contracts/Pets.sol"
  line: 87
  has: "_safeMint(msg.sender, _tokenId);"
  says: "unlockPet acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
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
- who: r-1f606619, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Salty Pet Crew (Pets): unlockPet mints only with an ECDSA signature of a signer set in the constructor.
    Moved by the author from rotate-signer-before-migrating to fixed-signer. Minting is paused and the live owner
    can reopen it, so the path is dormant. Migration notice, PQ-17, INFORMATIONAL. Refuter agreed. Corrections by
    the reader after two verify_card rejections: dropped every sentence that says what no function can do (replace
    the signer, mint until a new deployment) and the word fixed from the title; the card now states only what the
    constructor sets.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlockPet (Pets.sol:70-89) mints only on recover == _signer set in constructor (line 36); slot 9 signer has no code; currentState 0, owner live can reopen: dormant"
  claims: "673ecf37314f60199ee930d1bd156b812f619b7cc0e13dfbe0d2b669fb68d5e8"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer set in the constructor with no setter; minting is paused with 1 of 1,000 minted and a refused mint holds nothing. The owner's reopen route is checked."
  claims: "dee3a30aeb6e4082767c70df989d5e255cc2b361187181faa5145ecc2fc86873"
related: []
---

## What happens

SaltyPetCrew mints a pet only with a signature from one signer key set at deployment. Minting is paused with 1 of 1,000 pets minted; the owner can reopen it. If the signer's account takes real code, signed mints fail. Minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [unlockPet](https://etherscan.io/address/0x1f606619fdf216faa714bc84d6793d870af00e73#code) mints only when the signature recovers to the signer written in the constructor.
- The signer is [0xb120…16eb](https://etherscan.io/address/0xb1207a870efeb6275401fb34f9e3c4cd6e8516eb), an account without code.

## Reviewer notes

### Mechanism

unlockPet (Pets.sol, lines 70-89) requires a token id below 1,000, then _verifySignature (lines 59-68), which recovers keccak256(tokenId, msg.sender) as an eth-signed message with OpenZeppelin ECDSA and compares it with _signer; then currentState must be UNLOCK and the token must not exist, and it mints to the caller. _signer is private (line 23) and set in the constructor (line 36). The contract's own functions are setBaseURI, setContractState, totalSupply, _baseURI, _verifySignature, unlockPet and withdraw. The contract is no proxy. unlockPet is the only mint path. Storage slot 9 holds the signer 0xb1207a870efeb6275401fb34f9e3c4cd6e8516eb, an account with no code and nonce 0. currentState is PAUSED (0); the owner 0x510f48bd365ec58f58d7978a362f0ae2e3b7c953, an account without code, can set UNLOCK with setContractState (line 45). Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the runtime code, and _verifySignature has no code-size branch (lines 59-68).
- Ruled out: a path closed for good: the sale is paused, but the owner is an account without code and can reopen it with setContractState; 999 token ids remain.
- Ruled out: something failing with nobody migrating: the recovery goes through OpenZeppelin ECDSA (a staticcall forwarding all gas), with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

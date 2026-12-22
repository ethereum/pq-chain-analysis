---
id: dragonmolly-71583d71-rotate-signer-before-migrating
format: 2
title: A reopened presale fails if its signer key moves to real code before rotation
status: confirmed
severity: INFORMATIONAL
justification: The presale is paused and sold out; if the owner reopens it, a signer key with real code blocks it
  until replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  name: DragonMolly
  code: verified
  code_url: https://etherscan.io/address/0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215#code
  copies: 1
  upgradeable: 'no'
  admin: '0x17ed15ea125055e0234a0022f05a1d942d489877'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the presale signer with setPresaleAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  file: contracts/DragonMolly/DragonMolly.sol
  line: 111
  has: address signer = messageHash.toEthSignedMessageHash().recover(_s);
  says: validateSignature recovers the signer of (this contract, caller) with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  file: contracts/DragonMolly/DragonMolly.sol
  lines:
  - 113
  - 117
  has: if( _addr == signer ) { return true; } else { return false; }
  says: the recovered address must equal the key passed in; there is no other way to pass
  for:
  - evidence-1
  - what
- id: zero
  source: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an error, which recover turns into a revert
  for:
  - what
- id: presale-sig
  source: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  file: contracts/DragonMolly/DragonMolly.sol
  lines:
  - 193
  - 199
  has: validateSignature( presaleAddress, signature ), "SIGNATURE_VALIDATION_FAILED"
  says: presaleMint requires a signature of the stored presaleAddress
  for:
  - evidence-1
  - what
- id: presale-phase
  source: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  file: contracts/DragonMolly/DragonMolly.sol
  lines:
  - 188
  - 190
  has: workflow == WorkflowStatus.Presale
  says: presaleMint runs only while workflow is Presale (1)
  for:
  - what
- id: reopen
  source: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  file: contracts/DragonMolly/DragonMolly.sol
  lines:
  - 295
  - 297
  has: function setUpPresale() external onlyOwner { workflow = WorkflowStatus.Presale; }
  says: the owner can set the phase back to Presale
  for:
  - justification
  - what
- id: cap-guard
  source: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  file: contracts/DragonMolly/DragonMolly.sol
  line: 216
  has: presaleCount + amount <= MAX_PRESALE
  says: presaleMint refuses a mint that would take presaleCount above MAX_PRESALE
  for:
  - what
- id: cap-setter
  source: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  file: contracts/DragonMolly/DragonMolly.sol
  lines:
  - 315
  - 317
  has: function setMaxPresale( uint256 _amount ) external onlyOwner { MAX_PRESALE = _amount; }
  says: the owner can raise the presale cap
  for:
  - justification
  - what
- id: setter
  source: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  file: contracts/DragonMolly/DragonMolly.sol
  lines:
  - 341
  - 344
  has: function setPresaleAddress(address _newAddress) public onlyOwner { require(_newAddress != address(0), "CAN'T
    PUT 0 ADDRESS"); presaleAddress = _newAddress; }
  says: the owner can replace the presale key with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  fn: owner()(address)
  is: '0x17ed15ea125055e0234a0022f05a1d942d489877'
  says: the owner at the block, who can replace the presale key and reopen the presale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: presale-key
  storage: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  slot: 16
  is: '0x41451d6448082c4bb1ded8f7991b02f60738017a'
  says: the presale key the contract trusts at the block (presaleAddress, slot 16)
  for:
  - what
- id: free-key
  storage: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  slot: 17
  is: '0xaabc53116f0b995bde9d61556ef3492043edbf99'
  says: slot 17 holds the free-mint key set at deployment, which confirms the storage layout
  for:
  - notes
- id: key-code
  code: '0x41451d6448082c4bb1ded8f7991b02f60738017a'
  is: empty
  says: the presale key's account has no code at the block
  for:
  - what
- id: phase
  call: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  fn: workflow()(uint8)
  is: 3
  says: the sale phase at the block is 3, Paused (0 Before, 1 Presale, 2 Sale, 3 Paused, 4 Reveal)
  for:
  - justification
  - what
- id: sold
  call: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  fn: presaleCount()(uint256)
  is: 1111
  says: 1,111 presale mints are sold at the block
  for:
  - justification
  - what
- id: cap
  call: '0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215'
  fn: MAX_PRESALE()(uint256)
  is: 1111
  says: the presale cap at the block is 1,111, so the cap is reached
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-71583d71, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A presale whose mints need an ECDSA signature from the stored presale key, which the owner replaces
    with setPresaleAddress. At the block the presale is paused and sold out, but the owner can reopen both guards,
    so it is dormant. Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice. The refuter raised a second
    key on the free mint that no function writes; that is a separate issue on this address, kept as a lead for a
    row of its own, and the refuter then agreed with this card. No correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale compares ECDSA with the stored key (recover, compare); paused and sold out, owner can reopen (phase, sold, cap, reopen, cap-setter); setPresaleAddress (setter)"
  claims: "78d5fd10edc819429848ca1a6cdacae21f45940c732152ccc7d848f095693fb5"
related: []
---

## What happens

This NFT's presale mints need an ECDSA signature from one stored key, an account with no code today. If that account takes real code, presale mints fail until the owner sets a new key; an EIP-7702 delegation still works. The presale is paused and its 1,111 places are sold; the owner can reopen it.

## Evidence

- [validateSignature](https://etherscan.io/address/0x71583d71caa09a4f5e73bf1a724e7b1eabd5a215#code) recovers the signer with ECDSA and compares it with the stored presale key.
- The [owner](https://etherscan.io/address/0x17ed15ea125055e0234a0022f05a1d942d489877) can replace the presale key with setPresaleAddress.

## Reviewer notes

### Mechanism

presaleMint (lines 183-225) requires workflow == Presale, then validateSignature(presaleAddress, signature), a per-buyer limit (maxPerWallet), the price and presaleCount + amount <= MAX_PRESALE. validateSignature (lines 106-118) hashes (this contract, msg.sender), applies the eth_sign prefix, recovers with OpenZeppelin ECDSA.recover, which reverts when ecrecover returns zero, and compares the result with presaleAddress. There is no ERC-1271 path. Under EIP-8151 a presale key whose account has real code recovers nothing, so every presaleMint reverts. State at the block: workflow 3 (Paused), presaleCount 1111 = MAX_PRESALE 1111, presaleAddress (slot 16) 0x41451d... with no code, owner 0x17ed15... (non-zero). The path is dormant, not closed: the owner can reopen the phase with setUpPresale (line 295) and raise the cap with setMaxPresale (line 315); both are onlyOwner. setPresaleAddress (lines 341-344, onlyOwner, non-zero) replaces the key. Storage: presaleAddress is slot 16 and freeAddress slot 17 (ERC721 slots 0-5, Ownable _owner slot 6, then the contract's variables in order); slot 17 reads the free-mint constant, which confirms it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validateSignature has none (lines 106-118).
- Ruled out: freeMint (lines 136-180) checks a second key, freeAddress (line 30), the same way; no function in the source writes freeAddress, so that key is fixed at deployment and the contract is not upgradeable. That is a separate fixed-signer notice for the reader to add as its own row; it is not folded into this card.
- Ruled out: the owner can still mint without any signature (forceMint, ownerMint, airdrop: lines 251-289), so minting itself never depends on the presale key alone.
- Ruled out: use: the dossier's leads show 865 recoveries between blocks 14,792,224 and 14,829,283 (May 2022), of 0x41451d... (the presale constant) and 0xaabc53... (the free-mint constant), and none in the three latest traced transactions; not cited on the card because no check here re-reads them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

---
id: aibo-adventures-06d64eb5-rotate-signer-before-migrating
format: 2
title: 'Aibo_Adventures: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Whitelist minting reached its cap. If the owner reopens the raffle, a signer with real code breaks raffle mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06d64eb560f15148ce358239f3bc1c62545b6d70'
  name: Aibo_Adventures
  code: verified
  code_url: https://etherscan.io/address/0x06d64eb560f15148ce358239f3bc1c62545b6d70#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f15a2b84df893309e2aa8bb6f57d92a6e104368'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x06d64eb560f15148ce358239f3bc1c62545b6d70'
  file: contracts/Aibo.sol
  line: 136
  has: if(hash.toEthSignedMessageHash().recover(signature)!=signer) revert NotWhitelisted();
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x06d64eb560f15148ce358239f3bc1c62545b6d70'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x06d64eb560f15148ce358239f3bc1c62545b6d70'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x06d64eb560f15148ce358239f3bc1c62545b6d70'
  file: contracts/Aibo.sol
  line: 325
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x6884efd53b2650679996d3ea206d116356da08a9'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sale-condition
  source: '0x06d64eb560f15148ce358239f3bc1c62545b6d70'
  file: 'contracts/Aibo.sol'
  line: 132
  has: 'if(saleStatus != SaleStatus.WHITELIST) revert SaleNotStarted();'
  says: The whitelist mint, which checks the signature, runs only in the whitelist stage
  for:
  - what
  - justification
  - notes
- id: sale-flag
  call: '0x06d64eb560f15148ce358239f3bc1c62545b6d70'
  fn: 'saleStatus()(uint8)'
  is: 0
  says: The sale stage is INACTIVE at the block, so signed mints revert
  for:
  - what
  - evidence-2
  - notes
- id: sale-setter
  source: '0x06d64eb560f15148ce358239f3bc1c62545b6d70'
  file: 'contracts/Aibo.sol'
  lines:
  - 296
  - 297
  has: 'function setWhitelistOn() external onlyOwner {'
  says: The owner can reopen the whitelist sale
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x06d64eb560f15148ce358239f3bc1c62545b6d70'
  fn: 'owner()(address)'
  is: '0x4f15a2b84df893309e2aa8bb6f57d92a6e104368'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: whitelist-cap
  source: '0x06d64eb560f15148ce358239f3bc1c62545b6d70'
  file: contracts/Aibo.sol
  lines: [132, 136]
  has: nextTokenId + amount > MAX_WHITELIST_SUPPLY + NUM_RESERVED_FOR_TEAM
  says: the whitelist supply cap is checked before the signature
  for: [what, justification, notes]
- id: supply
  call: '0x06d64eb560f15148ce358239f3bc1c62545b6d70'
  fn: totalSupply()(uint256)
  is: 5555
  says: the current supply exceeds the whitelist cap of 4999
  for: [what, justification, notes]
- id: raffle-path
  source: '0x06d64eb560f15148ce358239f3bc1c62545b6d70'
  file: contracts/Aibo.sol
  lines: [173, 180]
  has: if(hash.toEthSignedMessageHash().recover(signature)!=signer) revert NotWhitelisted();
  says: publicRaffle checks the signature after its own stage and supply checks
  for: [what, evidence-1, notes]
- id: raffle-setter
  source: '0x06d64eb560f15148ce358239f3bc1c62545b6d70'
  file: contracts/Aibo.sol
  lines: [299, 301]
  has: saleStatus = SaleStatus.PUBLIC_RAFFLE;
  says: the owner can reopen the raffle stage
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The whitelist and raffle mints recover with ECDSA against the stored signer and require their sale stage (lines 132, 174); saleStatus() is 0, INACTIVE; the owner can reopen with setWhitelistOn (line 296). Every claim is backed."
  claims: "e2bf62a0b2232ff02f597e9583e444526bfc51f262f1d5019b075763aca0ca3d"
- who: "parithosh:01a25a85-8c20, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenAI (GPT): The inactive stage closes both routes; the whitelist is capped out, while the owner can still reopen the signed raffle."
  claims: "3f2540f34f09060b3cf1eb28ea2d54c24657802fff21c489744aa122a48fb8a5"
related: []
---

## What happens

Aibo's whitelist mint reached its supply cap. The signed raffle mint is off, and the owner can reopen it. If the stored signer moves to real code, the raffle can no longer verify its signature. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [publicRaffle](https://etherscan.io/address/0x06d64eb560f15148ce358239f3bc1c62545b6d70#code) recovers the signature with ECDSA and accepts only the stored signer.
- The [owner-only setters](https://etherscan.io/address/0x06d64eb560f15148ce358239f3bc1c62545b6d70#code) can change the signer and reopen the raffle stage.
- The address recovered in its latest signature check on record is [0x6884…08a9](https://etherscan.io/address/0x6884efd53b2650679996d3ea206d116356da08a9), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/Aibo.sol, line 118) recovers a signer on line 136 and tests it on line 136 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Aibo.sol, line 325) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- saleStatus() is 0 (INACTIVE). The whitelist cap is 4,750 plus 249 reserved, below the current supply of 5,555. Changing the stage cannot lower the next token ID. The raffle has a higher cap of 7,500 plus 249 reserved; the owner can reopen it with setPublicRaffleOn.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.

---
id: maskbillionaireclub-516b8001-rotate-signer-before-migrating
format: 2
title: NFT mint signers must be replaced before they move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account moves to real code; the owner, a live key, can replace each signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  name: MaskBillionaireClub
  code: verified
  code_url: https://etherscan.io/address/0x516b8001809e9b13f8fb359d539ef920d2088e04#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c9800b8204109cef92cb7bf4e497282586a7a89'
value:
  usd: 7
  whose: operator
  basis: held
activity:
  txs_90d: 60
impact: liveness
action: Point presale, raffle and gift signers to new keys with their setters before any signer account moves to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  file: contracts/MaskBillionaireClub.sol
  lines:
  - 100
  - 102
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with the reference address
  for:
  - evidence-1
  - justification
  - what
- id: gift
  source: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  file: contracts/MaskBillionaireClub.sol
  lines:
  - 134
  - 143
  has: giftAddress,
  says: freeMint checks the signature against giftAddress
  for:
  - evidence-1
  - what
- id: presale
  source: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  file: contracts/MaskBillionaireClub.sol
  lines:
  - 179
  - 192
  has: presaleAddress,
  says: presaleMint checks the signature against presaleAddress
  for:
  - evidence-1
  - what
- id: raffle
  source: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  file: contracts/MaskBillionaireClub.sol
  lines:
  - 217
  - 230
  has: raffleAddress,
  says: raffleMint checks the signature against raffleAddress
  for:
  - evidence-1
  - what
- id: freemint
  source: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  file: contracts/MaskBillionaireClub.sol
  lines:
  - 134
  - 157
  has: premintClaimed[msg.sender] = true;
  says: freeMint's body checks the gift signature, the claim flag and the supply, and no workflow phase
  for:
  - what
- id: workflow
  call: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  fn: workflow()(uint8)
  is: '4'
  says: the workflow is at index 4 at the block
  for:
  - what
- id: paused
  source: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  file: contracts/MaskBillionaireClub.sol
  lines:
  - 37
  - 44
  has: Paused,
  says: index 4 of WorkflowStatus is Paused
  for:
  - what
- id: setpresale
  source: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  file: contracts/MaskBillionaireClub.sol
  lines:
  - 351
  - 354
  has: presaleAddress = _newAddress;
  says: setPresaleAddress (onlyOwner) replaces the presale signer
  for:
  - action
  - evidence-2
  - justification
- id: setraffle
  source: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  file: contracts/MaskBillionaireClub.sol
  lines:
  - 356
  - 359
  has: raffleAddress = _newAddress;
  says: setRaffleAddress (onlyOwner) replaces the raffle signer
  for:
  - action
  - evidence-2
  - justification
- id: setgift
  source: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  file: contracts/MaskBillionaireClub.sol
  lines:
  - 361
  - 364
  has: giftAddress = _newAddress;
  says: setGiftAddress (onlyOwner) replaces the gift signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  fn: owner()(address)
  is: '0x9c9800B8204109Cef92CB7Bf4E497282586a7a89'
  says: the owner that can call the setters
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x9c9800b8204109cef92cb7bf4e497282586a7a89'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: ownernonce
  nonce: '0x9c9800b8204109cef92cb7bf4e497282586a7a89'
  is: 29
  says: the owner has sent 29 transactions, a live key
  for:
  - justification
- id: slotpresale
  storage: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  slot: 19
  is: '0x000000000000000000000000a1bd8ca52be830988171a808c31846c9dcf5cfd1'
  says: presaleAddress is 0xa1bd…cfd1
  for:
  - notes
- id: slotgift
  storage: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  slot: 20
  is: '0x0000000000000000000000006b989ad91c72479a19c11fa366dfd21f415176a1'
  says: giftAddress is 0x6b98…76a1
  for:
  - notes
- id: slotraffle
  storage: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  slot: 21
  is: '0x000000000000000000000000a1bd8ca52be830988171a808c31846c9dcf5cfd1'
  says: raffleAddress is the presale signer's address
  for:
  - notes
- id: presalecode
  code: '0xa1bd8ca52be830988171a808c31846c9dcf5cfd1'
  is: empty
  says: the presale and raffle signer has no code
  for:
  - notes
- id: giftcode
  code: '0x6b989ad91c72479a19c11fa366dfd21f415176a1'
  is: empty
  says: the gift signer has no code
  for:
  - notes
- id: payees
  source: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  file: contracts/MaskBillionaireClub.sol
  line: 65
  has: PaymentSplitter(team_, teamShares_)
  says: the ETH the contract holds is split among the team's payees
  for:
  - whose
- id: team
  source: '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  file: contracts/MaskBillionaireClub.sol
  lines:
  - 51
  - 61
  has: uint256[] private teamShares_
  says: the payees are a fixed team list with fixed shares
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x516b8001809e9b13f8fb359d539ef920d2088e04'
  is: '4000000000000000'
  says: the contract holds 0.004 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-516b8001, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MaskBillionaireClub: presale, raffle and gift mints accept only ECDSA signatures from stored
    signers; the owner (live EOA) can replace each with its setter. INFORMATIONAL PQ-17 notice, not LOW; paid sales
    paused, gift mints open. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAddressSigner (lines 100-102) compares only an ECDSA recovery with stored signers; onlyOwner setters (351-364) with a live EOA owner (nonce 29) can replace them"
  claims: "d93e05ad149e2e2a88263b47046874870deff6b678bbae6b1f49ca224d790a90"
related: []
---

## What happens

This NFT mints to buyers who show a signature from a stored presale, raffle or gift signer. Paid sales are paused; free gift mints have no phase check. A signer whose account moves to real code is no longer accepted; an EIP-7702 delegation keeps working.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x516b8001809e9b13f8fb359d539ef920d2088e04#code) recovers the signer with ECDSA and compares it with the stored address for each mint.
- The [owner](https://etherscan.io/address/0x9c9800b8204109cef92cb7bf4e497282586a7a89) can replace each signer with setPresaleAddress, setRaffleAddress and setGiftAddress.

## Reviewer notes

### Mechanism

verifyAddressSigner (line 95-103) hashes (max, msg.sender), applies the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA and compares with a reference address. freeMint (134-157) checks giftAddress, presaleMint (179-215) presaleAddress, raffleMint (217-252) raffleAddress. The three addresses are storage slots 19, 20 and 21; setPresaleAddress, setRaffleAddress and setGiftAddress (351-364) are onlyOwner and refuse the zero address. At block 26,438,999 workflow is 4 (Paused), so presaleMint and raffleMint revert on their phase check until the owner calls setUpPresale or setUpRaffle; freeMint has no workflow check and stays open to gift signatures while supply (3,333 of 8,080) allows. Under EIP-8151 a signer with real code makes recover fail, so every mint signed by it reverts with SIGNATURE_VALIDATION_FAILED or the ECDSA error.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifyAddressSigner only compares the ECDSA-recovered address (lines 100-102).
- Ruled out: unset or contract signers: slots 19 and 21 hold 0xa1bd…cfd1 and slot 20 holds 0x6b98…76a1, both accounts without code at the block and with nonce 0 (never sent a transaction, presumed live). The raffle signer is the same key as the presale signer.
- Ruled out: a dead owner: owner() is 0x9c98…7a89, an account without code with nonce 29, so the setters remain callable.
- Ruled out: a path closed for good: sales are paused, but the owner can reopen them (setUpPresale, setUpRaffle, setUpSale) and freeMint has no phase check.
- Ruled out: a direct path: the owner can mint without a signature (forceMint, airdrop, teamReserve), but buyers have no unsigned presale, raffle or gift mint; publicSaleMint needs no signature but needs the Sale phase.
- Ruled out: a break by itself: OpenZeppelin ECDSA calls the ecrecover builtin with all gas, no fixed gas amount; the dossier lists no replays.
- Ruled out: copies and proxies: the dossier's family has one address and no proxy points here.
- Ruled out: who holds the signer keys is not shown on chain; the action is addressed to the owner, who controls the setters.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

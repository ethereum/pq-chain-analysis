---
id: orderofink-7b67e366-fixed-signer
format: 2
title: Order of Ink token combining stops if its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders can no longer combine tokens and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  name: OrderOfInk
  code: verified
  code_url: https://etherscan.io/address/0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5e5a5450548829ad30b10bcb81c4cf5fb609feff'
value:
  usd: 144
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: 'Keep the mint-key signer''s account free of real code: no function here can replace that key, and combining
  has no other path.'
evidence_level: source
checks:
- id: recover
  source: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  file: OrderOfInk.sol
  lines:
  - 270
  - 272
  has: ) == _signer; }
  says: autoclave returns whether the ECDSA-recovered address equals the stored _signer
  for:
  - evidence-1
  - justification
  - what
- id: mintgate
  source: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  file: OrderOfInk.sol
  lines:
  - 177
  - 185
  has: if (!autoclave(signature, key)) revert InvalidMintKey();
  says: in sessions 1 and 2 a mint reverts without a valid mint key
  for:
  - evidence-1
  - justification
  - what
- id: combine
  source: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  file: OrderOfInk.sol
  lines:
  - 282
  - 284
  has: ) == _signer; }
  says: autoclaveCombine, which finalSession requires, also compares the recovered address with _signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  file: OrderOfInk.sol
  line: 123
  has: _signer = signer; _receiver = receiver;
  says: the constructor sets the signer; this is the only assignment to _signer in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signerslot
  storage: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  slot: '0xc'
  is: '0x00000000000000000000000018d453e804e94afa1c01227e90d80a7018d2c341'
  says: the stored signer is 0x18d453...c341
  for:
  - action
- id: signercode
  code: '0x18d453e804e94afa1c01227e90d80a7018d2c341'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: signernonce
  nonce: '0x18d453e804e94afa1c01227e90d80a7018d2c341'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - evidence-2
- id: paused
  call: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - evidence-2
  - what
- id: session
  call: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  fn: session()(uint8)
  is: 1
  says: the sale is in session 1, where mints need a mint key
  for:
  - evidence-2
  - what
- id: owner
  call: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  fn: owner()(address)
  is: '0x5e5a5450548829ad30b10bcb81c4cf5fb609feff'
  says: the owner
  for:
  - what
- id: ownernonce
  nonce: '0x5e5a5450548829ad30b10bcb81c4cf5fb609feff'
  is: 19
  says: the owner key has sent transactions and is live
  for:
  - what
- id: nextsession
  source: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  file: OrderOfInk.sol
  lines:
  - 304
  - 305
  has: function startNextSession() onlyOwner external {
  says: the owner advances the session
  for:
  - what
- id: public
  source: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  file: OrderOfInk.sol
  lines:
  - 198
  - 201
  has: no more than 10 of any tier per mint transaction in public sale
  says: from session 3 a mint needs no signature
  for:
  - what
- id: withdraw
  source: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  file: OrderOfInk.sol
  lines:
  - 307
  - 309
  has: '_receiver).call{value: address(this).balance}("");'
  says: the sale's ETH goes to the receiver
  for:
  - whose
- id: receiver
  storage: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  slot: '0xd'
  is: '0x0000000000000000000000005e5a5450548829ad30b10bcb81c4cf5fb609feff'
  says: the receiver is the owner's address (and paused, packed in the same slot, is false)
  for:
  - whose
- id: advance
  call: '0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee'
  fn: startNextSession()()
  from: '0x5e5a5450548829ad30b10bcb81c4cf5fb609feff'
  is: '0x'
  says: the owner can advance the session by a direct call, up to the public sale
  for: [what]
- id: "who-sends"
  source: "0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee"
  file: "OrderOfInk.sol"
  lines: [235, 248]
  has: "_mint(msg.sender, 1);"
  says: "finalSession does not test its sender against the key: the token holder sends it with the signature"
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
reviews:
- who: r-7b67e366, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Order of Ink (verified): signed mints and finalSession combines check one ECDSA key, _signer, set
    only in the constructor, so the old rotate-signer claim was wrong (the functions it named change only the operator
    filter): moved to fixed-signer. Open (unpaused, session 1); the live owner can reach the unsigned public sale
    with startNextSession. 0.08 ETH goes to the owner''s receiver. PQ-17, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Order of Ink (verified): signed mints and finalSession combines check one ECDSA key, _signer, set only in the constructor, so the old rotate-signer claim was wrong (the functions it named change on..."
  claims: "caa9ae3eb0c07dda1c131638b5fed32b43d17fff6399ed9d96c1056e450caf5e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint or combination; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "9214e04261a3c5a42c26f0b676f58d5273eb837a6a668de76e8f8b33b4de1473"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: finalSession requires autoclaveCombine, which compares the ECDSA recovery with _signer, written only in the constructor; nothing replaces it or lifts the check, and the token holder, not the key, sends the call. So combining stops for good if the key's account takes real code, and the key's holder doesn't send: unfixed third-party, as the card keeps. Mints differ, because startNextSession (owner only) moves the sale to a public session that asks no signature, and the card now says so. All 23 checks re-ran ok at the block."
  claims: "cdb2442e32c2be821aa170727426441a8fc995531a0d1f8db275cd179e119eaf"
related: []
---

## What happens

Combining tokens needs a signature from a key that no function replaces. If its account takes real code, combining stops for good and holders cannot make it vouch; an EIP-7702 delegation keeps working. Mints need the same key today, but the owner can open a public sale that needs no signature.

## Evidence

- [autoclaveCombine](https://etherscan.io/address/0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee#code) compares the ECDSA-recovered signer with a key set once in the constructor; combining always requires it.
- [The contract](https://etherscan.io/address/0x7b67e3661942fda6c1d73bbe99856b6a11cdd2ee#readContract) shows the sale unpaused in session 1; the signer key has sent no transaction.

## Reviewer notes

### Mechanism

getInked (OrderOfInk.sol 151-231) reverts when paused; while session < 3 it requires msg.sender == key.wallet and autoclave(signature, key), which hashes MintKey(msg.sender, free, allowed) with EIP-712 and compares ECDSA.recover with _signer (260-272). finalSession (235-250) burns the caller's tokens and mints one, after autoclaveCombine compares ECDSA.recover of the token list's digest with _signer (274-284); it has no pause check and no unsigned branch. _signer (slot 12) is written only in the constructor (line 123); no function writes it, and the contract is not a proxy. At block 26,438,999: paused is false, session is 1, the signer 0x18d453...c341 has no code and nonce 0, and the owner 0x5e5a...feff is an account with no code and nonce 19. The owner can call startNextSession (304-305) twice to reach session 3, where getInked needs no signature (198-201), and pauseSwitch (326). withdraw (307-309) sends the whole balance to _receiver (slot 13, the owner's address) with a full-gas call. Amended text: holders send the key's signature and lose the combination when it is refused; the key does not lose, they cannot make it vouch, and no direct call replaces it or lifts the check: unfixed third-party (patterns.md PQ-17). Mints are not part of this notice: from session 3 they need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: the row named revokeOperatorFilterRegistry and updateOperatorFilterRegistryAddress, which change the operator filter registry, not _signer; _signer is assigned only at line 123.
- Ruled out: an ERC-1271 path for a signer with code: autoclave and autoclaveCombine compare ECDSA.recover only (lines 270-272, 282-284).
- Ruled out: a closed path: the sale is not paused and is in session 1 at the block, so signed mints are live; finalSession has no pause check.
- Ruled out: a 2,300-gas ETH exit: withdraw uses call with all gas to the receiver.
- Ruled out: a rated issue beside the notice: the dossier lists no replays and no fixed gas amount; ECDSA.recover forwards all gas.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-24: narrowed to combining: the owner can open a public sale that mints without a signature (#5040).

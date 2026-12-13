---
id: thegardens-1dd870fa-rotate-signer-before-migrating
format: 2
title: The Gardens mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Garden Pass mints stop if the signer's account takes real code; the beekeeper can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  name: TheGardens
  code: verified
  code_url: https://etherscan.io/address/0x1dd870fa916d2f187863f3e97da6efd3c29c4173#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbf83db29335d8f983982d2f06a91ecf391c6d686'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Set a new signer with addSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  file: contracts/TheGardens.sol
  line: 296
  has: address signer = ecrecover(prefixedHashMessage, v, r, s);
  says: the pass signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  file: contracts/TheGardens.sol
  lines:
  - 299
  - 301
  has: if (signer != signerAddress) {
  says: the call reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: garden-hash
  source: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  file: contracts/TheGardens.sol
  lines:
  - 891
  - 909
  has: _allocation
  says: gardenMint checks a signature over the holder's address, amount and allocation
  for:
  - what
  - whose
- id: garden-mint
  source: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  file: contracts/TheGardens.sol
  lines:
  - 918
  - 925
  has: _mint(msg.sender, _amount);
  says: gardenMint mints to the holder within its signed allocation, with no payment
  for:
  - what
  - whose
- id: garden-status
  source: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  file: contracts/TheGardens.sol
  lines:
  - 912
  - 915
  has: if (beesParams.status == 4) revert MintingError();
  says: gardenMint refuses only status 0 and 4
  for:
  - what
- id: status
  storage: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  slot: 22
  is: '0x0000000000000000000000000000000000000000000000000000000300052710'
  says: status is 3 (public sale), cap 10,000, 5 per wallet
  for:
  - what
- id: signer
  call: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  fn: signerAddress()(address)
  is: '0x726ab63c8741d1fb840ed61d83699af5fb58bc9a'
  says: the stored signer
  for:
  - what
- id: signer-code
  code: '0x726ab63c8741d1fb840ed61d83699af5fb58bc9a'
  is: empty
  says: the signer's account has no code today
  for:
  - what
- id: setter
  source: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  file: contracts/TheGardens.sol
  lines:
  - 324
  - 326
  has: signerAddress = _signer;
  says: addSigner replaces the signer, under beekeeperAccess
  for:
  - action
  - evidence-2
  - justification
- id: keeper
  source: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  file: contracts/TheGardens.sol
  lines:
  - 246
  - 249
  has: if (beekeeper != msg.sender) {
  says: only the beekeeper passes beekeeperAccess
  for:
  - action
  - evidence-2
  - justification
- id: keeper-slot
  storage: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  slot: 25
  is: '0x000000000000000000000000bf83db29335d8f983982d2f06a91ecf391c6d686'
  says: the beekeeper is 0xbf83db29…, also the owner
  for:
  - action
  - evidence-2
  - justification
- id: keeper-code
  code: '0xbf83db29335d8f983982d2f06a91ecf391c6d686'
  is: empty
  says: the beekeeper is an account with no code
  for:
  - evidence-2
- id: keeper-nonce
  nonce: '0xbf83db29335d8f983982d2f06a91ecf391c6d686'
  is: 45
  says: the beekeeper has sent 45 transactions
  for:
  - notes
- id: owner-comment
  source: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  file: contracts/TheGardens.sol
  line: 280
  has: The signature must be signed by the contract owner.
  says: the code's own comment says the team signs the passes
  for:
  - action
- id: no1271
  bytecode: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: no1271b
  bytecode: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the code
  for:
  - notes
- id: reveal
  call: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  fn: metadataHash()(bytes32)
  is: '0x0979f1b8910a1d5605add82e1b06534390ee19f12cbe0a94aa844f632f13d8f0'
  says: metadata is revealed, which closes the honey mints through checkHive
  for:
  - notes
- id: reveal-gate
  source: '0x1dd870fa916d2f187863f3e97da6efd3c29c4173'
  file: contracts/TheGardens.sol
  lines:
  - 620
  - 623
  has: bool isRevealed = metadataHash != 0;
  says: checkHive reverts once metadata is revealed
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1dd870fa, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TheGardens (verified): the free Garden Pass mint (gardenMint, open at sale status 3, 4,579 of
    10,000 minted) accepts passes signed by the stored signer 0x726a... (no code). The beekeeper, a live account
    with no code, can replace it with addSigner, shown by calls. The honey mints are closed for good because the
    metadata is revealed. Migration notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). No ERC-1271
    selector in either form, no fixed gas. The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gardenMint's hiveBouncer requires ecrecover==signerAddress (TheGardens.sol:296-301); status 3, supply 4,579 of 10,000 keep it live; addSigner (324-326) lets the codeless beekeeper rotate"
  claims: "70971e31d158af9e8303db66b6b60f5f348ec9ad07e4723dfe43d3a8809eb630"
related: []
---

## What happens

The Gardens NFT lets Garden Pass holders mint free bees with a pass signed by one stored signer key. Its sale is in its public phase, which keeps this mint open. If the signer's account takes real code, its passes stop working; an EIP-7702 delegation keeps working.

## Evidence

- [hiveBouncer](https://etherscan.io/address/0x1dd870fa916d2f187863f3e97da6efd3c29c4173#code) recovers the pass signature with ecrecover and reverts unless it equals the stored signer.
- [addSigner](https://etherscan.io/address/0x1dd870fa916d2f187863f3e97da6efd3c29c4173#code) lets the beekeeper, an account with no code, replace the signer.

## Reviewer notes

### Mechanism

gardenMint (lines 891-926) runs the hiveBouncer modifier on keccak256(this, sender, amount, allocation). hiveBouncer (lines 286-304) prefixes it with EIP-191, recovers it with ecrecover (line 296) and reverts with InvalidSignature unless the result equals signerAddress (line 299). gardenMint then requires status other than 0 and 4 and the per-holder allocation, and mints. At the block status is 3 (slot 22), hiveStarted and locked are false (slot 23), supply 4,579 of 10,000. addSigner (lines 324-326) replaces signerAddress under beekeeperAccess (lines 246-249); the beekeeper (slot 25) is the owner, an account with no code and 45 transactions. honeyMint and honeyPollenMint use the same check but call checkHive, which reverts once metadataHash is set (line 621); metadataHash is set and metamorphosis only writes it while it is zero (lines 989-992), so those two paths are closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code holds neither 0x1626ba7e nor its shifted form 0b135d3f, and hiveBouncer compares the recovered address only (lines 296-301).
- Ruled out: a closed path: gardenMint does not call checkHive, and status 3 passes its checks (lines 912, 915); only the honey mints are closed by the revealed metadata.
- Ruled out: a key already with code or unset: the signer 0x726ab63c… has no code and is the stored value at the block.
- Ruled out: a direct path for holders: apiaryMint and pollenMintPublic call checkHive and revert after reveal; queenBeeMint lets the beekeeper mint without a signature (lines 955-961), which is a team path, not a holder's.
- Ruled out: a rated issue: no gas amount is fixed for the recovery and no replay is listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

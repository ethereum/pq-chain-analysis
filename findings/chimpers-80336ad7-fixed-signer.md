---
id: chimpers-80336ad7-fixed-signer
format: 2
title: 'Chimpers: its mint signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim or purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  name: Chimpers
  code: verified
  code_url: https://etherscan.io/address/0x80336ad7a747236ef41f47ed2c7641828a480baa#code
  copies: 2
  family: 'e74235866bd230d71de0420c793084d2'
  upgradeable: 'no'
  admin: '0x6cc435f69fbac8ccddc8757e46a9d4376fdb16b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1162
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code while the owner may reopen claims; the contract cannot
  replace it.
evidence_level: source
checks:
- id: recover-purchase
  source: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  file: contracts/CollectionBase.sol
  lines:
  - 109
  - 110
  has: require(signer == _signingAddress, "Invalid signature");
  says: a purchase recovers the signer with ECDSA and requires the stored signing address
  for:
  - evidence-1
  - what
- id: recover-claim
  source: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  file: contracts/CollectionBase.sol
  lines:
  - 126
  - 127
  has: address signer = message.recover(signature);
  says: a claim (and a presale purchase) recovers the signer with ECDSA and compares it with the stored signing
    address
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  file: contracts/ERC721CollectionBase.sol
  line: 52
  has: _signingAddress = signingAddress;
  says: the only write of the signing address, in _initialize
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-once
  source: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  file: contracts/ERC721CollectionBase.sol
  line: 45
  has: require(_signingAddress == address(0), "Already initialized");
  says: _initialize runs only while the signing address is unset
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  file: contracts/Chimpers.sol
  lines:
  - 62
  - 76
  has: constructor(address signingAddress)
  says: the constructor passes the signing address to _initialize
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  slot: '0x0'
  is: '0x000000000000000000000000720b18fdbc5ed327d67b56f94a2748470b658b96'
  says: the stored signing address is 0x720b18fdbc5ed327d67b56f94a2748470b658b96
  for:
  - action
  - evidence-3
- id: signer-code
  code: '0x720b18fdbc5ed327d67b56f94a2748470b658b96'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
- id: sold-out
  call: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  fn: purchaseRemaining()(uint16)
  is: 0
  says: all 5,555 tokens are minted, so a purchase can mint none
  for:
  - justification
  - what
- id: claim-window
  call: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  fn: claimEndTime()(uint256)
  is: 0
  says: the claim window ends at time 0, so claim reverts at the block
  for:
  - justification
  - what
- id: claim-check
  source: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  file: contracts/CollectionBase.sol
  line: 95
  has: require(block.timestamp >= claimStartTime && block.timestamp <= claimEndTime, "Outside claim period.");
  says: claim needs the current time inside the claim window
  for:
  - what
- id: activate
  source: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  file: contracts/Chimpers.sol
  line: 119
  has: function activate(uint256 startTime_, uint256 duration, uint256 presaleInterval_, uint256 claimStartTime_,
    uint256 claimEndTime_) external override adminRequired
  says: the owner or an admin can activate a sale with a new claim window
  for:
  - action
  - what
- id: deactivate
  source: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  file: contracts/Chimpers.sol
  line: 126
  has: function deactivate() external override adminRequired
  says: the owner or an admin can deactivate the sale, which activate requires first
  for:
  - what
- id: owner
  call: '0x80336ad7a747236ef41f47ed2c7641828a480baa'
  fn: owner()(address)
  is: '0x6cc435f69fbac8ccddc8757e46a9d4376fdb16b5'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-live
  nonce: '0x6cc435f69fbac8ccddc8757e46a9d4376fdb16b5'
  is: 1699
  says: 'the owner has sent 1,699 transactions: a live key'
  for:
  - action
  - what
- id: "who-sends"
  source: "0x80336ad7a747236ef41f47ed2c7641828a480baa"
  file: "contracts/ERC721CollectionBase.sol"
  line: 145
  has: "function claim(uint16 amount, bytes32 message, bytes calldata signature, string calldata nonce) external virtual override {"
  says: "any account can call claim, each with a signature that names it"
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
- who: r-80336ad7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Chimpers: claim and purchase need an ECDSA signature from a mint signer set only in the constructor
    (not the owner, as the old note said); nothing can replace it. Dormant (sold out, claim window shut) but the
    live owner can reopen claims. PQ-17 INFORMATIONAL, filed as fixed-signer. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source: claim and purchase recover with ECDSA against _signingAddress, written only in the constructor, no 1271; sold out and claim window shut, reopenable by the live owner. PQ-17 INFORMATIONAL notice fits."
  claims: "2796401e6ed703b68124f26033f7ec3c4f849a043a61a83833db98b3c8ee0f47"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: sold out and the claim window is shut, so only a possible later claim or purchase is refused; nothing is held; signer fixed in the constructor, so third-party."
  claims: "a02ee9b3f8782a79f008485d15a7d6bda15481dbb86df3798192e0e9595033ff"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: a refused mint, users submit the signature (who-sends reads claim, any sender), no function replaces the stored signer; sold out, claim window shut, live owner could reopen."
  claims: "14586bc1434be7a7c25b9ec2ff54c5dcafdef2cceb668f041943e6256b267cdc"
related: []
---

## What happens

Chimpers' claim and purchase mint only on an ECDSA signature from a signer set at deployment; no function replaces it. If that account takes real code, its signatures fail. Claimants cannot make it vouch. All 5,555 tokens are sold and the claim window is shut; the owner can open a new one.

## Evidence

- [Signed mints](https://etherscan.io/address/0x80336ad7a747236ef41f47ed2c7641828a480baa#code) recover the signature with ECDSA and accept only the stored signer; the code never asks that account.
- The signer is written [once, at deployment](https://etherscan.io/address/0x80336ad7a747236ef41f47ed2c7641828a480baa#code); no function writes it afterwards.
- The signer at the block is [0x720b…8b96](https://etherscan.io/address/0x720b18fdbc5ed327d67b56f94a2748470b658b96), an account without code.

## Reviewer notes

### Mechanism

claim and purchase (ERC721CollectionBase.sol, lines 145-195) call _validatePurchaseRequest or _validatePurchaseRequestWithAmount (CollectionBase.sol, lines 101-130), which recover the signer with OpenZeppelin ECDSA and require it to equal _signingAddress (storage slot 0, 0x720b...8b96 at the block). _signingAddress is written only in _initialize (ERC721CollectionBase.sol, line 52), guarded by require(_signingAddress == address(0)) on line 45, and called only from the constructor (Chimpers.sol, lines 62-78). Neither ERC-1271 selector is in the code. At the block the sale is active but purchaseRemaining() is 0 (5,555 of 5,555 minted), so a purchase can mint nothing; the claim window is 0 to 0, so claim reverts. The owner (an account with nonce 1,699 and no code) can call deactivate and then activate with a new claim window (adminRequired, Chimpers.sol lines 119-128), which reopens claim; claim does not check purchaseRemaining. Amended text: claimants need the key's signature and lose the claim or purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old claim that the signer is the owner: the code compares the recovered address with _signingAddress, a separate stored address (0x720b...8b96), not owner() (0x6cc4...16b5).
- Ruled out: a rotate path: no function writes _signingAddress after the constructor; transferOwnership changes the owner, not the signer.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: path closed for good: the claim window is closed and the supply sold out at the block, but the live owner can reopen claims through deactivate and activate.
- Ruled out: a rated issue: OpenZeppelin ECDSA.recover forwards all gas to the precompile; no replay is listed for this code.
- Ruled out: a direct path: premint lets the owner or an admin mint without a signature while the sale is inactive; users have no unsigned mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: #6034: the check on who sends the signature now says that it names the caller.

---
id: bxhnftcollection-a0440d8f-fixed-signer
format: 2
title: Mints and commands stop if the fixed voucher signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Users submit vouchers of a key fixed at deployment; only that key's account can vouch, and nothing
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde'
  name: BXHNFTCollection
  code: verified
  code_url: https://etherscan.io/address/0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde#code
  copies: 1
  admin: '0xd92d831f176d0da9f8811f1375eb60d0f0c4e950'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Redeploy the collection with a replaceable signer before the voucher signer's account takes real code.
evidence_level: source
checks:
- id: recover-mint
  source: '0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde'
  file: BXHNFTCollection.sol
  line: 2660
  has: 'require(ECDSA.recover(digest, v, r, s) == cSigner, "check miner signer: Invalid signer");'
  says: mintNFT requires the recovered voucher signer to equal cSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover-op
  source: '0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde'
  file: BXHNFTCollection.sol
  line: 2703
  has: 'require(ECDSA.recover(digest, v, r, s) == cSigner, "OperateCommand: Invalid signer");'
  says: operateCommand requires the recovered voucher signer to equal cSigner
  for:
  - evidence-1
  - what
- id: immutable
  source: '0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde'
  file: BXHNFTCollection.sol
  line: 2568
  has: address public immutable cSigner;
  says: the signer is an immutable, fixed in the deployed code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde'
  file: BXHNFTCollection.sol
  line: 2594
  has: cSigner = _signer;
  says: the signer is written only in the constructor
  for:
  - action
  - justification
  - what
- id: sender-mint
  source: '0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde'
  file: BXHNFTCollection.sol
  line: 2657
  has: keccak256(abi.encode(MINT_CALL_HASH_TYPE, msg.sender, _eventID, _mintCount, _saltSeed))
  says: a mint voucher names its user as msg.sender, so the user sends it
  for:
  - what
- id: sender-op
  source: '0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde'
  file: BXHNFTCollection.sol
  line: 2701
  has: keccak256(abi.encode(OPERATE_CALL_HASH_TYPE, msg.sender, _tokenId, _cmdId, _feeToken,_feeTokenAmount,_saltSeed))
  says: a command voucher names its user as msg.sender, so the user sends it
  for:
  - justification
  - what
- id: window
  source: '0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde'
  file: BXHNFTCollection.sol
  line: 2644
  has: require(block.timestamp >= _config.mintTimeStart && block.timestamp <= _config.mintTimeEnd, "event is not
    ready!");
  says: a mint needs the event's time window to be open
  for:
  - what
- id: setcfg
  source: '0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde'
  file: BXHNFTCollection.sol
  lines:
  - 2605
  - 2606
  has: address _mintAddress , uint256 _baseIndex, uint256 _mintedCount ) external onlyOwner {
  says: the owner can set any mint event's window and caps
  for:
  - what
- id: signer
  call: '0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde'
  fn: cSigner()(address)
  is: '0x09e7bb819b2302717026b5223348ab17056f0b62'
  says: the voucher signer at the block
  for:
  - what
- id: signer-code
  code: '0x09e7bb819b2302717026b5223348ab17056f0b62'
  is: empty
  says: the voucher signer's account has no code at the block, so its vouchers pass today
  for:
  - what
- id: owner
  call: '0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde'
  fn: owner()(address)
  is: '0xd92d831f176d0da9f8811f1375eb60d0f0c4e950'
  says: the owner who can open a mint event
  for:
  - what
- id: owner-code
  code: '0xd92d831f176d0da9f8811f1375eb60d0f0c4e950'
  is: empty
  says: the owner is an account without code, presumed live
  for:
  - what
- id: mintcfg
  call: '0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde'
  data: '0xaf4654880000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000062ed36880000000000000000000000000000000000000000000000000000000064ce6a08000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000cd'
  says: 'mintEventConfig(1): free mint, window 1659713160 to 1691249160 (2022-08-05 to 2023-08-05), cap 100, any
    minter, 4 minted'
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa0440d8f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BXHNFTCollection mints and records user commands only on a voucher recovering to the immutable cSigner.
    Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness (the owner can sweep), unfixed third-party: users
    send their vouchers and cannot make the key vouch (PQ-17 rulings of 2026-12-19). Corrected by the reader on
    the author''s note: what-2 said its only mint window closed in August 2023; only event 1 was read, so it now
    says its first mint event closed then. The refuter agreed.'
- who: "reader-197"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintNFT (2660) and operateCommand (2703) require ECDSA.recover == immutable cSigner set only in the constructor (2568, 2594); vouchers bind msg.sender; no other mint or command path"
  claims: "19ec134e94bbff1fd966dca94ea5bfdac72b0a75e33a3ac0a12e95f32acf433f"
related: []
---

## What happens

This NFT collection mints, and records user commands, only on a voucher signed by one key fixed at deployment. Its first mint event closed in August 2023; the owner can open another. Commands need no window. If the key's account takes real code, users' vouchers fail and they cannot make it vouch.

## Evidence

- [mintNFT and operateCommand](https://etherscan.io/address/0xa0440d8f02abd9ee3fedd8e61aa99ff5f3ffdcde#code) recover the voucher with ECDSA and require it to equal the immutable cSigner.

## Reviewer notes

### Mechanism

mintNFT (lines 2640-2690) checks the event's time window, counts and allowed minter, then recovers an ECDSA signature over an EIP-712 hash of (msg.sender, eventID, mintCount, saltSeed) wrapped in the eth_sign prefix, and requires it to equal cSigner, before minting to msg.sender. operateCommand (lines 2693-2714) requires the caller to own or be approved for the token (unless tokenId is 0), recovers a signature over (msg.sender, tokenId, cmdId, feeToken, feeAmount, saltSeed), requires cSigner, takes the fee and emits newCommand. cSigner is immutable, written only in the constructor (line 2594); no function or upgrade path replaces it. The vouchers bind msg.sender, so the user sends each one; a voucher signer whose account has real code can make it pass only by vouching from its own code in that user's transaction, which the user cannot arrange. At the block, cSigner and the owner are accounts without code; mint event 1 ran from 2022-08-05 to 2023-08-05 with 4 of 100 minted, and setMintEventConfig (owner only) can open a new event.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: both functions call ECDSA.recover only (lines 2660, 2703).
- Ruled out: a mint without a voucher: _safeMint is called only in mintNFT (line 2684); the owner and governance role have no mint function.
- Ruled out: a way to replace the signer: cSigner is immutable (line 2568) and the contract is not a proxy.
- Ruled out: other mint events: only event 1 was read; other event ids may be configured (a question for logs, not needed for the notice).
- Ruled out: funds at stake: the owner can sweep tokens and ETH (withdrawEmergency, withdrawEmergencyNative, lines 2739-2745), so nothing locks in the contract on a failed voucher.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.

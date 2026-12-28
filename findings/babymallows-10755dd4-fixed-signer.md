---
id: babymallows-10755dd4-fixed-signer
format: 2
title: Babymallow's signed mint stops if its fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the signed mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba'
  name: Babymallows
  code: verified
  code_url: https://etherscan.io/address/0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba#code
  copies: 2
  family: b064c63880d5911e067e67af240c407a
  upgradeable: 'no'
  admin: '0x3a4d8af8f843f52ec9969f712e6e392752288e12'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the mint signer key''s account free of real code: no function can replace that key, so a new key needs
  a new deployment.'
evidence_level: source
checks:
- id: recover
  source: '0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba'
  file: BabyMallows.sol
  line: 47
  has: require(ECDSA.recover(keccak256(abi.encodePacked(msg.sender, _mintAmount)), _signature) == signer, "Signature
    Invalid");
  says: mint recovers the signature with ECDSA and requires it to be the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: signer-const
  source: '0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba'
  file: BabyMallows.sol
  line: 20
  has: address private signer = 0xeFB45a786C8A9fE6D53DdE0E3A4DB6aF54C73DA7;
  says: the signer is set at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba'
  slot: '0xc'
  is: '0x000000000000000000000000efb45a786c8a9fe6d53dde0e3a4db6af54c73da7'
  says: the signer stored at the block is still the one set at deployment
  for:
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0xefb45a786c8a9fe6d53dde0e3a4db6af54c73da7'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: burn
  source: '0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba'
  file: BabyMallows.sol
  line: 49
  has: loveContract.burn(msg.sender, _mintAmount * mintCost);
  says: a mint burns the caller's LOVE tokens
  for:
  - what
- id: closed
  call: '0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba'
  fn: mint(uint256,bytes)()
  args:
  - 1
  - 0x
  reverts_with: CLOSED
  says: minting is closed at the block
  for:
  - evidence-2
  - what
- id: setsale
  source: '0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba'
  file: BabyMallows.sol
  lines:
  - 79
  - 81
  has: mintState = _saleState;
  says: the owner opens or closes minting with setSale
  for:
  - evidence-2
  - what
- id: owner
  call: '0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba'
  fn: owner()(address)
  is: '0x3a4d8af8f843f52ec9969f712e6e392752288e12'
  says: the owner at the block is a set account
  for:
  - evidence-2
  - what
- id: owner-live
  nonce: '0x3a4d8af8f843f52ec9969f712e6e392752288e12'
  min: 10
  says: the owner's account has sent transactions
  for:
  - notes
- id: "who-sends"
  source: "0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba"
  file: "BabyMallows.sol"
  line: 50
  has: "_safeMint(msg.sender, _mintAmount);"
  says: "mint acts for its sender: holders send it with the signature"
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
- who: r-10755dd4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty; a notice must say what to do first, e.g. ''Keep the signer key free of code;
    its key can only change with a new deployment.'' (the card was edited after this answer)'
- who: reader-125, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Babymallows: mint needs an ECDSA signature from a signer set at deployment that no function replaces
    (no ERC-1271 path), so the root issue is fixed-signer, not rotate-signer-before-migrating; INFORMATIONAL PQ-17.
    Minting is closed at the block and the live owner can reopen it. Correction by the reader: the refuter objected
    that the action was empty; the reader added ''keep the signer key''s account free of real code; a new key needs
    a new deployment'', backed by the fixed-signer checks. Stays a candidate with the author''s open question (who
    holds the signer key).'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (BabyMallows.sol:47) requires ECDSA.recover to equal signer, fixed at line 20 with no setter (slot 12 unchanged); mint reverts CLOSED and owner can reopen via setSale"
  claims: "13784bc9c156db160e4b0481a9bc725e96020f8a091c4e06526624dd6815b024"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (BabyMallows.sol:47) needs an ECDSA signature from the deploy-time signer (slot 12, no setter, not a proxy); sale closed now, owner reopens; owner airdrops are another party's path."
  claims: "1a86fe39f86fbf9fb2e5baacb590d09301dccaefa11e6ab87a01f75f7a597e85"
related: []
---

## What happens

Babymallow mints NFTs to a caller who burns LOVE and shows an ECDSA signature from one signer key set at deployment, which no function can replace. If that key's account takes real code, signed mints stop. Holders cannot make it vouch. Minting is closed at the block; the owner can reopen it.

## Evidence

- [mint](https://etherscan.io/address/0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba#code) requires a signature of the signer written into the contract at deployment.
- [setSale](https://etherscan.io/address/0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba#code) lets the owner open or close minting; it is closed at the block.

## Reviewer notes

### Mechanism

mint (BabyMallows.sol lines 44-51) requires mintState, recovers keccak256(msg.sender, amount) with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 169) and requires the result to equal the private storage variable signer, initialised at line 20 to 0xeFB45a786C8A9fE6D53DdE0E3A4DB6aF54C73DA7 (slot 12 holds it at the block). No function writes signer: the contract has no setter and is not a proxy. The mint then burns mintCost LOVE per token through loveContract and mints. setSale (lines 79-81, onlyOwner) toggles mintState; at the block mint reverts CLOSED. The owner 0x3a4d8af8f843f52ec9969f712e6e392752288e12 is an account without code that has sent 10 transactions, so it can reopen minting. The owner can also mint by airdrop/airdropsBulk without any signature (lines 57-68), which a moved signer does not affect. Amended text: holders need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old row's claim that a function replaces the key: signer appears only at its declaration (line 20) and in mint (line 47); renounceOwnership and transferOwnership change the owner, not the signer. The root issue is a fixed signer, not a rotatable one.
- Ruled out: an ERC-1271 path for a signer with code: mint compares the ecrecover result only (line 47).
- Ruled out: the signer already having code: 0xeFB45a786C8A9fE6D53DdE0E3A4DB6aF54C73DA7 has no code and nonce 0 at the block.
- Ruled out: a direct path for users without a signature: only the owner can mint without one (airdrop, airdropsBulk, lines 57-68).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.

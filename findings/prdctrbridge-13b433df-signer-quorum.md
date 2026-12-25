---
id: prdctrbridge-13b433df-signer-quorum
format: 2
title: "Prediction bridge pays out on three of five authors' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Three forged author keys release the tokens held; the owner's 2-of-4 Safe can upgrade the contract."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  name: "PRDCTRBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x13b433df4627e684acbedbb93175cbfd13c7ee59#code
  proxy_of: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge so that a payout also needs a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 884
  has: "t1AddressToId[ecrecover(msgHash, v, r, s)]"
  says: "each confirmation is recovered with ECDSA and looked up in the stored author list"
  for:
  - evidence-1
  - what
- id: "quorum"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 889
  has: "required = (numActiveAuthors / 2) + 1;"
  says: "half the active authors plus one must confirm"
  for:
  - evidence-1
  - what
- id: "lower-verify"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 863
  has: "_verifyConfirmations(true, proofHash, lowerProof[LOWER_DATA_LENGTH:]);"
  says: "every payout is checked against the author confirmations in its proof"
  for:
  - evidence-1
  - what
- id: "claim"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  lines: [214, 219]
  has: "IERC20(token).safeTransfer(recipient, amount);"
  says: "claimLower takes a payout from a user or relayer and pays after the proof is checked, so a user submits the authors' signatures"
  for:
  - evidence-1
  - what
- id: "add"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 194
  has: "_verifyConfirmations(false, _toAddAuthorProofHash(t1PubKey, t2PubKey, expiry, t2TxId), confirmations);"
  says: "addAuthor needs the author majority"
  for:
  - evidence-2
- id: "remove"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 519
  has: "_verifyConfirmations(false, _toRemoveAuthorProofHash(t2PubKey, t1PubKey, expiry, t2TxId), confirmations);"
  says: "removeAuthor needs the author majority"
  for:
  - evidence-2
- id: "upgrade"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 775
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: "only the owner can upgrade the bridge"
  for:
  - evidence-3
  - justification
  - action
- id: "owner"
  call: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  fn: "owner()(address)"
  is: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
  says: "the owner that can upgrade the bridge"
  for:
  - evidence-3
  - justification
  - action
- id: "authors"
  call: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  fn: "numActiveAuthors()(uint256)"
  is: "5"
  says: "five authors are active, so a payout needs three confirmations"
  for:
  - evidence-3
- id: "paused"
  call: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  fn: "paused()(bool)"
  is: "false"
  says: "the bridge is not paused at the block"
  for:
  - evidence-3
- id: "owner-code"
  code: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
  is: "contract"
  says: "the owner that can pause, unpause and upgrade is a contract, not an empty account"
  for:
  - notes
  - what
- id: "claim-sim"
  call: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  data: "0xa8f37db4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f60000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000170997970c51812dc3a010c7d01b50e0d17dc79c8000f423f0000000000000000000000000000000000000000000000000000000000000000000000000000000058f49f64162fd8763831a976e28802fb296e20a6a630d20a2bf5b1f870200e15582a76a74096598fb6977a9503a35ff6ab37dcc1f569d22c80088b9b5782c5cd1b7cf9eb1ee328cda151c270a0413197cacd302476c6b8f257e1f1fb84a30bd6400b323229bc12a5631436b47570900d81a5c4fefe8cc0e0b0d14555cc0c0b81171c00000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  override:
    "0x13b433df4627e684acbedbb93175cbfd13c7ee59":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x00000000000000000000000000000000000000000000000000000000000001fe"
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x00000000000000000000000000000000000000000000000000000000000001fe"
        "0xbc40fbf4394cd00f78fae9763b0c2c71b21ea442c42fdadc5b720537240ebac1": "0x0000000000000000000000000000000000000000000000000000000000000006"
        "0x6ffab96d4009ce38df68f4dc04583568617773212ffc44bef9feaece2962b766": "0x0000000000000000000000000000000000000000000000000000000000000007"
        "0xbd19ff506d92b45639170e62f1a12073921a4358c3ccd05d4584519f78d65103": "0x0000000000000000000000000000000000000000000000000000000000000008"
        "0xc59312466997bb42aaaf719ece141047820e6b34531e1670dc1852a453648f0f": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
        "0xbeb3bad75134cb432e5707980e3245c52c5998a1125ee30f2f0dbf3925b1e551": "0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"
        "0x2645749a946633740611cfc8178319f0958659d6922e4bf7e3a08b44789f53a4": "0x0000000000000000000000003c44cdddb6a900fa2b585dd299e03d12fa4293bc"
        "0x069400f22b28c6c362558d92f66163cec5671cba50b61abd2eecfcd0eaeac518": "0x6666666666666666666666666666666666666666666666666666666666666666"
        "0xeddb6698d7c569ff62ff64f1f1492bf14a54594835ba0faac91f84b4f5d81460": "0x7777777777777777777777777777777777777777777777777777777777777777"
        "0xfb33122aa9f93cc639ebe80a7bc4784c11e6053dde89c6f4f7e268c6a623da1e": "0x8888888888888888888888888888888888888888888888888888888888888888"
        "0x9ee4629857ffcd75fa0c0f213efd31d688de03522a99adb006d844b8fb52d252": "0x0000000000000000000000000000000000000000000000000000000000000007"
        "0x9b493ec1478727617ae39b00f4524a02b8e4a054e34daa3f9353dc0ada08f663": "0x0000000000000000000000000000000000000000000000000000000000000008"
        "0x000000000000000000000000000000000000000000000000000000000000000a": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x0000000000000000000000000000000000000000000000000000000000000009"
    "0x0000000000000000000000000000000000001234":
      code: "0x600160005260206000f3"
  is: "0x"
  says: "a relayer's payout with a test author's signature passes at the block, with test author state and a stub token"
  for:
  - notes
  - what
- id: "claim-quorum"
  call: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  data: "0xa8f37db4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b90000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000170997970c51812dc3a010c7d01b50e0d17dc79c8000f423f0000000000000000000000000000000000000000000000000000000000000000000000000000000058f49f64162fd8763831a976e28802fb296e20a6a630d20a2bf5b1f870200e15582a76a74096598fb6977a9503a35ff6ab37dcc1f569d22c80088b9b5782c5cd1b7cf9eb1ee328cda151c270a0413197cacd302476c6b8f257e1f1fb84a30bd6400b323229bc12a5631436b47570900d81a5c4fefe8cc0e0b0d14555cc0c0b81171c0b20ef1a847d1afa37b015aa4f5652a78a73395a8e692bdedb31e0b6103a64da65aa5b77b2c12b5d072a39c509ff23bc68381810d092969e4108ab034ba3721b1b0b20ef1a847d1afa37b015aa4f5652a78a73395a8e692bdedb31e0b6103a64da65aa5b77b2c12b5d072a39c509ff23bc68381810d092969e4108ab034ba3721b1b0b20ef1a847d1afa37b015aa4f5652a78a73395a8e692bdedb31e0b6103a64da65aa5b77b2c12b5d072a39c509ff23bc68381810d092969e4108ab034ba3721b1b00000000000000"
  from: "0x000000000000000000000000000000000000beef"
  override:
    "0x13b433df4627e684acbedbb93175cbfd13c7ee59":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x00000000000000000000000000000000000000000000000000000000000001fe"
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x00000000000000000000000000000000000000000000000000000000000001fe"
        "0xbc40fbf4394cd00f78fae9763b0c2c71b21ea442c42fdadc5b720537240ebac1": "0x0000000000000000000000000000000000000000000000000000000000000006"
        "0x6ffab96d4009ce38df68f4dc04583568617773212ffc44bef9feaece2962b766": "0x0000000000000000000000000000000000000000000000000000000000000007"
        "0xbd19ff506d92b45639170e62f1a12073921a4358c3ccd05d4584519f78d65103": "0x0000000000000000000000000000000000000000000000000000000000000008"
        "0xc59312466997bb42aaaf719ece141047820e6b34531e1670dc1852a453648f0f": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
        "0xbeb3bad75134cb432e5707980e3245c52c5998a1125ee30f2f0dbf3925b1e551": "0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"
        "0x2645749a946633740611cfc8178319f0958659d6922e4bf7e3a08b44789f53a4": "0x0000000000000000000000003c44cdddb6a900fa2b585dd299e03d12fa4293bc"
        "0x069400f22b28c6c362558d92f66163cec5671cba50b61abd2eecfcd0eaeac518": "0x6666666666666666666666666666666666666666666666666666666666666666"
        "0xeddb6698d7c569ff62ff64f1f1492bf14a54594835ba0faac91f84b4f5d81460": "0x7777777777777777777777777777777777777777777777777777777777777777"
        "0xfb33122aa9f93cc639ebe80a7bc4784c11e6053dde89c6f4f7e268c6a623da1e": "0x8888888888888888888888888888888888888888888888888888888888888888"
        "0x9ee4629857ffcd75fa0c0f213efd31d688de03522a99adb006d844b8fb52d252": "0x0000000000000000000000000000000000000000000000000000000000000007"
        "0x9b493ec1478727617ae39b00f4524a02b8e4a054e34daa3f9353dc0ada08f663": "0x0000000000000000000000000000000000000000000000000000000000000008"
        "0x000000000000000000000000000000000000000000000000000000000000000a": "0x0000000000000000000000000000000000000000000000000000000000000005"
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x0000000000000000000000000000000000000000000000000000000000000009"
    "0x0000000000000000000000000000000000001234":
      code: "0x600160005260206000f3"
  reverts_with: "0x409c8aac"
  says: "with five active test authors, two valid author signatures and three non-author signatures are refused"
  for:
  - notes
  - what
- id: "add-stranger"
  call: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  data: "0xb685115200000000000000000000000000000000000000000000000000000000000000a022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000040111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  override:
    "0x13b433df4627e684acbedbb93175cbfd13c7ee59":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x00000000000000000000000000000000000000000000000000000000000001fe"
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x00000000000000000000000000000000000000000000000000000000000001fe"
        "0xbc40fbf4394cd00f78fae9763b0c2c71b21ea442c42fdadc5b720537240ebac1": "0x0000000000000000000000000000000000000000000000000000000000000006"
        "0x6ffab96d4009ce38df68f4dc04583568617773212ffc44bef9feaece2962b766": "0x0000000000000000000000000000000000000000000000000000000000000007"
        "0xbd19ff506d92b45639170e62f1a12073921a4358c3ccd05d4584519f78d65103": "0x0000000000000000000000000000000000000000000000000000000000000008"
        "0xc59312466997bb42aaaf719ece141047820e6b34531e1670dc1852a453648f0f": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
        "0xbeb3bad75134cb432e5707980e3245c52c5998a1125ee30f2f0dbf3925b1e551": "0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"
        "0x2645749a946633740611cfc8178319f0958659d6922e4bf7e3a08b44789f53a4": "0x0000000000000000000000003c44cdddb6a900fa2b585dd299e03d12fa4293bc"
        "0x069400f22b28c6c362558d92f66163cec5671cba50b61abd2eecfcd0eaeac518": "0x6666666666666666666666666666666666666666666666666666666666666666"
        "0xeddb6698d7c569ff62ff64f1f1492bf14a54594835ba0faac91f84b4f5d81460": "0x7777777777777777777777777777777777777777777777777777777777777777"
        "0xfb33122aa9f93cc639ebe80a7bc4784c11e6053dde89c6f4f7e268c6a623da1e": "0x8888888888888888888888888888888888888888888888888888888888888888"
        "0x9ee4629857ffcd75fa0c0f213efd31d688de03522a99adb006d844b8fb52d252": "0x0000000000000000000000000000000000000000000000000000000000000007"
        "0x9b493ec1478727617ae39b00f4524a02b8e4a054e34daa3f9353dc0ada08f663": "0x0000000000000000000000000000000000000000000000000000000000000008"
        "0x000000000000000000000000000000000000000000000000000000000000000a": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x0000000000000000000000000000000000000000000000000000000000000009"
  reverts_with: "0x409c8aac"
  says: "a caller that is not an author cannot add a key without author confirmations"
  for:
  - notes
  - what
- id: "authorize-upgrade"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 775
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: "an upgrade is allowed to the owner"
  for:
  - notes
  - justification
- id: "owner-safe"
  call: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
  fn: "getThreshold()(uint256)"
  is: "2"
  says: "the owner is a Safe that needs two signatures"
  for:
  - notes
  - justification
- id: "owner-safe-owners"
  call: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
  fn: "getOwners()(address[])"
  is:
  - "0x15b53fda9f42305df64f9b7c94c2b1036b98a7a7"
  - "0xabffa57dc3b4d6916fde1afc64ec1c8c181a8d5e"
  - "0x1ab9be0ab65afc9584acf1e5dc2b57240c89a83c"
  - "0x363ebc4861e477ecbd98855b842ebe391d287dc8"
  says: "the Safe has four owners"
  for:
  - notes
  - justification
- id: "upgrade-owner"
  call: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  fn: "upgradeToAndCall(address,bytes)()"
  args: ["0xbb4770a8cc859303a02e94149f356f3cfa345094", "0x"]
  from: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
  is: ""
  says: "an upgrade sent by the owner Safe succeeds at the block"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source: 3-of-5 author keys, not paused, test-author payouts pass; upgrade by owner's 2-of-4 Safe succeeds, question answered; MEDIUM per step 3."
  claims: "7fa9ec8e1c60d7f0bbdc8aa32a26548ef4defdb78908038cd4310ee1eb07255e"
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source: 3-of-5 author keys, not paused, test-author payouts pass; upgrade by owner's 2-of-4 Safe succeeds, question answered; MEDIUM per step 3."
  claims: "8c419cb1121e5157e74194af9760ee5fb34b14e14845f211d46236155c8bc4ae"
related:
- prdctrbridge-13b433df-rotate-signer-before-migrating
---

## What happens

This bridge pays tokens sent back from its other network when more than half of its active authors, three of five, sign the payout with ECDSA. A quantum attacker who derives three keys can pay itself what the bridge holds.

## Evidence

- [claimLower](https://etherscan.io/address/0xbb4770a8cc859303a02e94149f356f3cfa345094#code) takes a payout that a user or relayer sends; it pays when ECDSA-recovered authors reach half the active set plus one.
- [addAuthor and removeAuthor](https://etherscan.io/address/0xbb4770a8cc859303a02e94149f356f3cfa345094#code) replace authors only when the current author majority signs.
- [At the block](https://etherscan.io/address/0x13b433df4627e684acbedbb93175cbfd13c7ee59#readProxyContract) five authors are active and the bridge is not paused; its owner can upgrade it.

## Reviewer notes

### Mechanism

claimLower (214-221) takes the lower proof from a user or relayer, and _processLower calls _verifyConfirmations(true, ...) (863), so every confirmation is an explicit author signature. _recoverAuthorId runs ecrecover and looks the result up in t1AddressToId (884); a payout needs numActiveAuthors / 2 + 1 authors (889). addAuthor (194) and removeAuthor (519) change the set only under the same majority, where the sending author counts as one confirmation (960). With five active authors, three migrated authors stop both payouts and replacement. The owner can pause, unpause and upgrade (295, 555, 775), but cannot change authors directly. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the owner. The implementation is upgradeable: _authorizeUpgrade is onlyOwner, and an upgrade sent by the owner, a Safe that needs two of four signatures, succeeds at the block. A payout signed by test authors set by state override passes, and two author signatures out of five do not.

### Checks

- eth_getCode at block 26,700,000: 141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xbb4770a8cc859303a02e94149f356f3cfa345094
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xe7bb721a15a75dbf144445c96651c95fcee3dc2b
- Sourcify for 0x13b433df4627e684acbedbb93175cbfd13c7ee59: verified, name ParkERC1967Proxy
- Sourcify for 0xbb4770a8cc859303a02e94149f356f3cfa345094: verified, name PRDCTRBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the authors, the pause flag, test-author payouts and the owner Safe's upgrade read at the block; the question on the upgrade path answered and the justification now names the owner Safe; MEDIUM kept (exposure rubric, step 3: an upgrade by the owner Safe).
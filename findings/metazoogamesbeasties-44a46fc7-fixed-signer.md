---
id: metazoogamesbeasties-44a46fc7-fixed-signer
format: 2
title: MetaZoo Beasties claim signer cannot be replaced if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44a46fc706798e203c405667e70802e5b18a2867'
  name: MetaZooGamesBeasties
  code: verified
  code_url: https://etherscan.io/address/0x44a46fc706798e203c405667e70802e5b18a2867#code
  copies: 2
  family: '71424aa673f3adccf999559866d780f7'
  upgradeable: 'no'
  admin: '0x77b94a55684c95d59a8f56a234b6e555fc79997c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
unfixed: third-party
action: Keep the claim signing key's account free of real code while claims may reopen; no function can replace
  it.
evidence_level: source
checks:
- id: ecdsa
  source: '0x44a46fc706798e203c405667e70802e5b18a2867'
  file: MetaZoo/CollectionBase.sol
  lines:
  - 114
  - 115
  has: address signer = message.recover(signature);
  says: the claim signature is recovered with ECDSA and must equal the stored signing address
  for:
  - evidence-1
  - justification
  - what
- id: claimpath
  source: '0x44a46fc706798e203c405667e70802e5b18a2867'
  file: MetaZoo/ERC721CollectionBase.sol
  lines:
  - 151
  - 153
  has: _validateClaimRequest(message, signature, nonce, amount);
  says: claim checks the window and then the signature before minting
  for:
  - evidence-1
  - what
- id: claimmint
  source: '0x44a46fc706798e203c405667e70802e5b18a2867'
  file: MetaZoo/ERC721CollectionBase.sol
  lines:
  - 154
  - 156
  has: _mint(msg.sender);
  says: claim mints the tokens to the claiming user
  for:
  - whose
- id: init
  source: '0x44a46fc706798e203c405667e70802e5b18a2867'
  file: MetaZoo/ERC721CollectionBase.sol
  lines:
  - 45
  - 52
  has: _signingAddress = signingAddress;
  says: the signing address is set only in _initialize, which requires it to be unset
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setkey
  source: '0x44a46fc706798e203c405667e70802e5b18a2867'
  file: MetaZoo/MetaZoo.sol
  lines:
  - 50
  - 51
  has: _initialize(
  says: _initialize is called from the constructor
  for:
  - action
  - evidence-1
  - what
- id: signer
  storage: '0x44a46fc706798e203c405667e70802e5b18a2867'
  slot: '0x0'
  is: '0x00000000000000000000000030a44ef764f953ac31323c1125847581e2595be3'
  says: the signing address is 0x30a44ef7...
  for:
  - what
- id: signercode
  code: '0x30a44ef764f953ac31323c1125847581e2595be3'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: remaining
  call: '0x44a46fc706798e203c405667e70802e5b18a2867'
  fn: purchaseRemaining()(uint16)
  is: '0'
  says: the sale is sold out
  for:
  - what
- id: window
  call: '0x44a46fc706798e203c405667e70802e5b18a2867'
  fn: claimEndTime()(uint256)
  is: '0'
  says: the claim window ended long ago
  for:
  - justification
  - what
- id: reopen
  source: '0x44a46fc706798e203c405667e70802e5b18a2867'
  file: MetaZoo/MetaZoo.sol
  lines:
  - 108
  - 116
  has: function deactivate() external override adminRequired {
  says: an admin can deactivate and activate again with a new claim window
  for:
  - action
  - what
- id: owner
  call: '0x44a46fc706798e203c405667e70802e5b18a2867'
  fn: owner()(address)
  is: '0x77b94a55684c95d59a8f56a234b6e555fc79997c'
  says: the owner, who can reopen claims
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x77b94a55684c95d59a8f56a234b6e555fc79997c'
  min: 896
  says: the owner key has sent transactions and is live
  for:
  - what
- id: "claim-open"
  source: "0x44a46fc706798e203c405667e70802e5b18a2867"
  file: "MetaZoo/ERC721CollectionBase.sol"
  line: 151
  has: "function claim(uint16 amount, bytes32 message, bytes calldata signature, bytes32 nonce) external virtual override {"
  says: "any account can call claim, with a signature"
  for:
  - what
  - justification
  - notes
- id: "who-sends"
  source: "0x44a46fc706798e203c405667e70802e5b18a2867"
  file: "MetaZoo/CollectionBase.sol"
  lines: [111, 112]
  has: "keccak256(abi.encodePacked(\"\\x19Ethereum Signed Message:\\n54\", msg.sender, nonce, amount));\n        require(message == expectedMessage, \"Malformed message\");"
  says: "the signed message has to name the caller"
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
- who: r-44a46fc7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MetaZooGamesBeasties (verified): claims need an ECDSA signature from the one signing key 0x30a44ef7…
    (no code, never sent a transaction), set only by the constructor; no function replaces it, no ERC-1271. The
    old note named the owner as signer, which is wrong (owner 0x77b94a55…). Dormant: the claim window is 0 to 0
    but the live owner can deactivate and activate a new window; purchases are sold out at a fixed cap. Moved from
    rotate-signer-before-migrating to fixed-signer (PQ-17), INFORMATIONAL, confirmed. Refuter agrees.'
- who: "reader-68"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers via ECDSA against _signingAddress (CollectionBase.sol 114-115), set only in constructor-run _initialize; node shows window 0, active, owner live (nonce 896)"
  claims: "8f37ac0adb8e2cc2f9cbed004f2b7b3eedaa17059ed0a8a66aafbe8945a91bde"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: claim needs an ECDSA signature equal to the slot-0 signing key, set only in the constructor-run _initialize with no replacement function"
  claims: "8f37ac0adb8e2cc2f9cbed004f2b7b3eedaa17059ed0a8a66aafbe8945a91bde"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signing key set only in the constructor (init, setkey checks); the sold-out claim window is shut and a refused claim mints nothing, so no funds sit behind it."
  claims: "177bee5a5919e1854322bcb14f6e0a350dfe42a2cb5700fcb08aff8396a79c38"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: who-sends now backs it: CollectionBase 111-112 hash msg.sender into the signed message and require a match; claim reaches them (lines 76-77); claimants can't make the key vouch: unfixed holds."
  claims: "cafcb988fc6c514ee0d6930d853ca1801e6870c1e420ca41e79c5bf8552bc256"
related: []
---

## What happens

This NFT contract mints claims only on a signature from one key set at deployment; no function replaces it. The sale is sold out and the claim window is shut, but the owner can open a new one. If the key's account takes real code, claims stop. Claimants cannot make it vouch.

## Evidence

- [claim](https://etherscan.io/address/0x44a46fc706798e203c405667e70802e5b18a2867#code) needs a signature that recovers to the signing key, which only the constructor sets.

## Reviewer notes

### Mechanism

claim (ERC721CollectionBase.sol 151-160) checks _validateClaimRestrictions (CollectionBase.sol 83-86: active and inside claimStartTime..claimEndTime), then _validatePurchaseRequestWithAmount (107-118), which recovers the signature with OpenZeppelin ECDSA (ecrecover, no ERC-1271) and requires it to equal _signingAddress. _signingAddress (slot 0) is written only in _initialize (line 52), guarded by line 45 (must be zero) and called only from the constructor (MetaZoo.sol 51). At the block: slot 0 holds 0x30a44ef764f953ac31323c1125847581e2595be3 (no code, nonce 0); active is true; claimStartTime and claimEndTime are 0, so claims are shut; purchaseRemaining is 0 (5,000 of 5,000 minted, purchaseMax has no setter), so purchase mints nothing. The owner 0x77b94a55684c95d59a8f56a234b6e555fc79997c (nonce 896, no admins) can call deactivate (MetaZoo.sol 115-117) and then activate (108-110) with a new claim window ending before a future start time (CollectionBase.sol 45-58), which reopens claim; claim does not check the supply cap. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a setter for the signing key: _signingAddress is written only at line 52 of ERC721CollectionBase.sol, inside _initialize, which requires it to be zero and is called only by the constructor.
- Ruled out: an ERC-1271 path: the recovery uses OpenZeppelin ECDSA.recover only (CollectionBase.sol 114-115).
- Ruled out: the purchase path as the live risk: purchaseRemaining is 0 and purchaseMax has no setter, so purchase can mint nothing; it still recovers a signature for amount 0.
- Ruled out: a rated signature-rechecked issue: no claim window is open, so no user holds a usable claim signature today; a reopened window would need new signatures from the same key.
- Ruled out: the old claim that the signer is the owner: slot 0 holds 0x30a44ef7..., not the owner 0x77b94a55...; the recoveries in 2022 returned this same address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: #6034: the check on who sends the signature now says that it names the caller.

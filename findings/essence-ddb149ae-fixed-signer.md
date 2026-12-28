---
id: essence-ddb149ae-fixed-signer
format: 2
title: ESSENCE claims stop if its fixed signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  name: ESSENCE
  code: verified
  code_url: https://etherscan.io/address/0xddb149ae8e6635df01a530da1e46921bd78dc385#code
  copies: 1
  upgradeable: 'no'
  admin: '0x63a934da457e9d19cdc4a6016961b6d571944818'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 95
impact: liveness
unfixed: third-party
action: Keep the account that signs claims on a plain EOA or an EIP-7702 delegation; a new contract is the only
  way to replace the key.
evidence_level: source
checks:
- id: recover
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/CollectionBase.sol
  lines:
  - 109
  - 110
  has: address signer = message.recover(signature);
  says: each signature is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/CollectionBase.sol
  line: 110
  has: require(signer == _signingAddress, "Invalid signature");
  says: a purchase signature must recover to the stored signing address
  for:
  - notes
- id: compare-claim
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/CollectionBase.sol
  line: 127
  has: require(signer == _signingAddress, "Invalid signature");
  says: a claim signature must recover to the stored signing address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-fn
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/ERC1155CollectionBase.sol
  lines:
  - 73
  - 77
  has: function claim(uint16 amount, bytes32 message, bytes calldata signature, string calldata nonce)
  says: claim mints to the caller after the window and signature checks
  for:
  - what
- id: claim-window
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/CollectionBase.sol
  lines:
  - 93
  - 96
  has: require(block.timestamp >= claimStartTime && block.timestamp <= claimEndTime, "Outside claim period.");
  says: claims run only inside the claim window
  for:
  - what
- id: premint
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/ESSENCE.sol
  lines:
  - 108
  - 110
  has: function premint(uint16 amount) external override adminRequired
  says: premint is limited to the owner or an admin and mints for the owner
  for:
  - evidence-3
  - what
- id: premint-body
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/ERC1155CollectionBase.sol
  lines:
  - 180
  - 183
  has: _mint(owner, amount);
  says: premint mints with no signature check
  for:
  - evidence-3
  - what
- id: premint-guard
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/ERC1155CollectionBase.sol
  line: 181
  has: require(!active, "Already active");
  says: premint needs the sale deactivated first
  for:
  - evidence-3
  - what
- id: premint-blocked
  call: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  fn: premint(uint16)
  args:
  - 1
  from: '0x63a934da457e9d19cdc4a6016961b6d571944818'
  reverts_with: Already active
  says: at the block premint reverts until the sale is deactivated
  for:
  - evidence-3
  - what
- id: admin-gate
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: '@manifoldxyz/libraries-solidity/contracts/access/AdminControl.sol'
  line: 30
  has: 'require(owner() == msg.sender || _admins.contains(msg.sender), "AdminControl: Must be owner or admin");'
  says: the admin check admits only the owner or a registered admin
  for:
  - evidence-3
  - what
- id: init-fn
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/ERC1155CollectionBase.sol
  lines:
  - 48
  - 49
  has: function _initialize(
  says: the key is written in the contract's internal initializer
  for:
  - evidence-2
  - what
- id: init-guard
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/ERC1155CollectionBase.sol
  line: 49
  has: require(_signingAddress == address(0), "Already initialized");
  says: the initializer refuses to run once a key is set
  for:
  - evidence-2
  - what
- id: init-set
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/ERC1155CollectionBase.sol
  line: 58
  has: _signingAddress = signingAddress_;
  says: the initializer writes the signing address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/ESSENCE.sol
  lines:
  - 55
  - 75
  has: signingAddress_
  says: the constructor passes its signing address argument to the initializer
  for:
  - evidence-2
  - what
- id: no-setter
  selector: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  fn: setSigningAddress(address)
  absent: true
  says: the runtime code has no function that sets a signing address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  slot: '0x0'
  is: '0x000000000000000000000000d46f1966b470f848b20000842f7ee69b4d01203c'
  says: the stored signing address is 0xd46f1966b470f848b20000842f7ee69b4d01203c
  for:
  - what
- id: signer-code
  code: '0xd46f1966b470f848b20000842f7ee69b4d01203c'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: active
  call: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  fn: active()(bool)
  is: true
  says: the sale is still flagged active at the block
  for:
  - what
- id: sold-out
  call: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  fn: purchaseRemaining()(uint16)
  is: 0
  says: no tokens remain to buy
  for:
  - what
- id: sold-out-count
  call: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  fn: purchaseCount()(uint16)
  is: 12969
  says: all 12,969 tokens were minted through the sale
  for:
  - what
- id: purchase-max
  call: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  fn: purchaseMax()(uint16)
  is: 12969
  says: the purchase cap is 12,969
  for:
  - what
- id: purchase-guard
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/ERC1155CollectionBase.sol
  line: 89
  has: require(amount <= purchaseRemaining()
  says: a purchase needs tokens left, so none can mint now
  for:
  - what
- id: claim-end
  call: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  fn: claimEndTime()(uint256)
  is: 1648242000
  says: the claim window ended in March 2022
  for:
  - what
- id: owner
  call: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  fn: owner()(address)
  is: '0x63a934da457e9d19cdc4a6016961b6d571944818'
  says: the owner is 0x63a934da457e9d19cdc4a6016961b6d571944818
  for:
  - what
- id: owner-live
  nonce: '0x63a934da457e9d19cdc4a6016961b6d571944818'
  min: 530
  says: the owner is a live account that has sent transactions
  for:
  - what
- id: deactivate
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/ESSENCE.sol
  lines:
  - 143
  - 145
  has: function deactivate() external override adminRequired
  says: the owner or an admin can deactivate the sale
  for:
  - evidence-3
  - what
- id: activate
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/ESSENCE.sol
  lines:
  - 136
  - 138
  has: function activate(
  says: the owner or an admin can activate a new sale and claim window
  for:
  - what
- id: activate-guard
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/CollectionBase.sol
  line: 48
  has: require(!active, "Already active");
  says: activation needs the sale deactivated first
  for:
  - what
- id: deactivate-clears
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/CollectionBase.sol
  lines:
  - 65
  - 73
  has: claimEndTime = 0;
  says: deactivating clears the old claim window
  for:
  - what
- id: deactivate-off
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/CollectionBase.sol
  line: 68
  has: active = false;
  says: deactivating turns the sale inactive
  for:
  - evidence-3
  - what
- id: activate-sets
  source: '0xddb149ae8e6635df01a530da1e46921bd78dc385'
  file: contracts/CollectionBase.sol
  lines:
  - 47
  - 60
  has: claimStartTime = claimStartTime_;
  says: activation sets new claim times
  for:
  - what
- id: "who-sends"
  source: "0xddb149ae8e6635df01a530da1e46921bd78dc385"
  file: "contracts/ERC1155CollectionBase.sol"
  line: 76
  has: "_mint(msg.sender, amount);"
  says: "claim acts for its sender: claimants send it with the signature"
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
- who: r-ddb149ae-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ESSENCE''s claim path recovers a signature with ECDSA and requires the signing address in slot 0
    (0xd46f1966, no code, nonce 0), written only in the initializer and replaced by no function (no setSignerAddress,
    no proxy), so the root issue is fixed-signer, PQ-17, not rotate-signer. The claim window closed in 2022 and
    the sale is sold out, but the live owner (nonce 530) can deactivate and activate a new window; the owner''s
    unsigned premint is admin-gated and needs the sale inactive. INFORMATIONAL, confirmed from source. The card
    was sent back once: the refuter showed ''mints only against a signature'' missed the owner''s premint; a fresh
    author named it and a fresh refuter agreed. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims recover with ECDSA against the stored signing address, written once in the initializer with no setter or proxy; the claim window is closed and the owner can reopen it; the owner's premint is the only unsigned path, admin-gated and needing the sale inactive"
  claims: "fbb1f13241d8d40e30127df9a5599dc60b652ac7fb958f6f3a92e923e071657a"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; claims are free and purchases pay in the same call, the sale is sold out and the claim window ended; nothing sits behind the signature; third-party holds."
  claims: "7aa17e0d6ed53b2812e465f033c4d52bd16bac175eff48b64d398d45f16d573e"
related: []
---

## What happens

Claims need an ECDSA signature from one key set at deployment, and no function replaces it. If its account takes real code, claims stop and claimants can't make it vouch; an EIP-7702 delegation keeps working. The sale is sold out and claims are closed; the owner can reopen them.

## Evidence

- [The claim check](https://etherscan.io/address/0xddb149ae8e6635df01a530da1e46921bd78dc385#code) recovers the signature with ECDSA and requires the stored signing address.
- [The initializer](https://etherscan.io/address/0xddb149ae8e6635df01a530da1e46921bd78dc385#code) is the only place that sets the signing address, and it runs once from the constructor.
- [Premint](https://etherscan.io/address/0xddb149ae8e6635df01a530da1e46921bd78dc385#code) mints with no signature check once the sale is deactivated; only the owner or an admin can call it.

## Reviewer notes

### Mechanism

claim (ERC1155CollectionBase.sol 73-77) checks the claim window and then calls _validateClaimRequest, which reaches _validatePurchaseRequestWithAmount (CollectionBase.sol 118-130): it rebuilds the message, recovers it with OpenZeppelin ECDSA (ecrecover, all gas forwarded) and requires signer == _signingAddress (lines 126-127). purchase checks the same key (lines 109-110). _signingAddress is written only in _initialize (ERC1155CollectionBase.sol 48-60), guarded by a zero check and called once from the ESSENCE constructor (ESSENCE.sol 55-75). The runtime code has no setSigningAddress function and the contract is not a proxy, so the key cannot be replaced. The claim path is not the only mint path: the owner or an admin can call premint (ESSENCE.sol 108-110, adminRequired, which admits owner() or a registered admin, AdminControl.sol line 30), which needs the sale inactive (_premint, ERC1155CollectionBase.sol 180-183) and mints to the owner with no signature; active is true at the block, so the owner must call deactivate (ESSENCE.sol 143-145) first, which sets active false (CollectionBase.sol 65-73). At the block the stored key is 0xd46f1966b470f848b20000842f7ee69b4d01203c, a code-less account with nonce 0. The sale is sold out (purchaseCount 12,969 of purchaseMax 12,969) and the claim window ended in 2022; the owner, a live EOA with nonce 530, can call deactivate then activate to set a new claim window, which reopens claim. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the check only recovers with ECDSA and compares (CollectionBase.sol 109-110, 126-127).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover in assembly with all gas forwarded, so nothing breaks with nobody migrating.
- Ruled out: the claim path as the only mint path: the owner can deactivate the sale and call premint, which mints with no signature (ESSENCE.sol 108-110, ERC1155CollectionBase.sol 180-183).
- Ruled out: a closed path: purchase cannot mint with no tokens left, but the live owner can deactivate, then premint or activate a new claim window.
- Ruled out: the owner as the key: transferOwnership moves admin rights only; the recovery compares with the separate signing address in slot 0.
- Ruled out: a team name: the source names manifold.xyz as author, not as the team that runs this contract, so no project is given.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

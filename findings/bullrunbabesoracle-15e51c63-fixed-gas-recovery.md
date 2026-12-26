---
id: bullrunbabesoracle-15e51c63-fixed-gas-recovery
format: 2
title: 'BullrunBabesOracle: only Provable''s sender could warm its 3,000-gas check'
status: confirmed
severity: HIGH
justification: "Its callback sender can be registered again, but without that update its own ETH stays locked."
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5'
  project: bullrunbabes
  name: BullrunBabesOracle
  code: verified
  code_url: https://etherscan.io/address/0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 108
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: From 0x8908...6f50, settle open draws through the coordinator's handleRandom; this oracle's own ETH leaves
  only on a successful callback.
evidence_level: source
checks:
- id: gas
  source: '0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5'
  file: contracts/provableAPI_0.6.sol
  line: 1268
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: every recovery calls the precompile with a fixed 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb-sender
  source: '0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5'
  file: contracts/BullrunBabesOracle.sol
  line: 120
  has: require(msg.sender == provable_cbAddress());
  says: only Provable's callback address may deliver the draw
  for:
  - justification
  - what
- id: gasbc
  bytecode: '0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
- id: vsig
  source: '0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5'
  file: contracts/provableAPI_0.6.sol
  line: 1133
  has: safer_ecrecover(_tosignh, 27, sigr, sigs);
  says: the Ledger proof's signatures are recovered through that call
  for:
  - what
- id: cb
  source: '0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5'
  file: contracts/BullrunBabesOracle.sol
  line: 128
  has: revert("Invalid callback");
  says: a proof that fails reverts the callback
  for:
  - evidence-2
  - what
- id: fwd
  source: '0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5'
  file: contracts/BullrunBabesOracle.sol
  line: 135
  has: 'coordinator.handleRandom{value: address(this).balance}('
  says: a passing callback hands the number and the oracle's whole ETH balance to the coordinator
  for:
  - whose
- id: coord
  storage: '0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5'
  slot: '0x6'
  is: '0x000000000000000000000000d0af528110167faee30b996c68153ac77cef0404'
  says: the oracle's coordinator is 0xd0af...0404
  for:
  - what
  - whose
- id: orole
  call: '0xd0af528110167faee30b996c68153ac77cef0404'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x68e79a7bf1e0bc45d0a330c573bc367f9cf464fd326078812f301165fbda4ef1'
  - '0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5'
  is: 'true'
  says: the coordinator accepts results from this oracle
  for:
  - what
- id: ownerrole
  call: '0xd0af528110167faee30b996c68153ac77cef0404'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x68e79a7bf1e0bc45d0a330c573bc367f9cf464fd326078812f301165fbda4ef1'
  - '0x8908bb5ddcfe77b7451e89ec06b4f8b52bb56f50'
  is: 'true'
  says: the coordinator's owner account also holds the oracle role
  for:
  - action
  - justification
- id: coadmin
  call: '0xd0af528110167faee30b996c68153ac77cef0404'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x8908bb5ddcfe77b7451e89ec06b4f8b52bb56f50'
  says: the same account is the coordinator's role admin
  for:
  - action
  - justification
  - whose
- id: direct
  call: '0xd0af528110167faee30b996c68153ac77cef0404'
  fn: handleRandom(uint256,bytes32)()
  args:
  - '1'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8908bb5ddcfe77b7451e89ec06b4f8b52bb56f50'
  reverts_with: invalid queryId
  says: that account passes the oracle-role check of handleRandom (it fails only on the unknown query id)
  for:
  - action
  - justification
- id: directfail
  call: '0xd0af528110167faee30b996c68153ac77cef0404'
  fn: handleRandom(uint256,bytes32)()
  args:
  - '1'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Not Oracle
  says: a plain address cannot
  for:
  - action
  - justification
- id: drawopen
  call: '0xd0af528110167faee30b996c68153ac77cef0404'
  fn: draw()()
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Not enough ether to draw
  says: 'draws are open: the pool is not exhausted, only payment is missing'
  for:
  - what
- id: ownercode
  code: '0x8908bb5ddcfe77b7451e89ec06b4f8b52bb56f50'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x8908bb5ddcfe77b7451e89ec06b4f8b52bb56f50'
  is: 240
  says: the owner has sent transactions
  for:
  - action
- id: oowner
  call: '0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e'
  - 0
  is: '0x8908bb5ddcfe77b7451e89ec06b4f8b52bb56f50'
  says: the same account holds the oracle's OWNER_ROLE
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5'
  is: '59901356799023750'
  says: ETH held by the oracle at the block
  for:
  - notes
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
- id: team
  source: '0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5'
  file: contracts/BullrunBabesToken.sol
  line: 45
  has: '_setBaseURI("https://www.bullrunbabes.com/api/metadata/");'
  says: the project's token, in the same verified source, serves metadata from bullrunbabes.com
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-15e51c63, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: funds-locked, not liveness: the oracle has no withdraw and its 0.0599 ETH leaves only
    through a passing callback (or as Provable fees); the coordinator switch settles draws but leaves that ETH stuck;
    severity stays LOW; action: the coordinator''s queried oracle is fixed at construction, so handing the oracle
    role to a new oracle does not route draws to it; keep the handleRandom option (the card was edited after this
    answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: BullRunBabes oracle: its Ledger proof check gives ecrecover a fixed 3,000 gas, so under EIP-8151
    every callback reverts; Provable dormant. The coordinator''s owner holds the coordinator''s oracle role and
    can settle draws through handleRandom: an update path for the draws, LOW by the PQ-14 rule. The oracle''s own
    0.0599 ETH leaves only on a successful callback: funds-locked. Re-rated MEDIUM to LOW. The refuter''s objections
    (impact funds-locked; handing the role to a new oracle does not redirect queries) were applied by the reader.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "218aff84bbb30cd1661f6f014df21dbd8656705e89cc128783e9e595185c819c"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bullrunbabes: BullrunBabesToken.sol:45 reads \"_setBaseURI(\"https://www.bullrunbabes.com/api/metadata/\");\"; all 28 checks and the header facts hold on the node"
  claims: "c3381d16e5e5e87211e7397929f8aa0a481f67ccd3280d13a19e5f795ddf2924"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cb-sender (BullrunBabesOracle.sol:120) lets only Provable's sender deliver, while the locked 0.0599 ETH is the operator's; all checks pass and failure is stated only for a cold signer"
  claims: "6f2abeda5c6f1313fbe6ee038cb498f1edc54c39076e338e259ce87013cef320"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "ed3f3be7e4bcc5164e61398251c1146dbef392aa988cdcf2afa6a4aee57511bf"
related: []
---

## What happens

BullrunBabesOracle's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and its own callbacks revert. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5#code) calls the precompile with call(3000, 1, ...).
- [__callback](https://etherscan.io/address/0x15e51c63518ab39281e80f9cd6d70930ad7ea8a5#code) reverts with "Invalid callback" when the proof check fails.

## Reviewer notes

### Mechanism

The coordinator 0xd0af...0404 (oracle storage slot 6) calls _init_random on each draw or trade-up; the oracle sends a RandomDS query to Provable. __callback requires the registered Provable sender, then provable_randomDS_proofVerify__returnCode runs the Ledger proof, whose signature checks call safer_ecrecover with call(3000, 1, ...) (provableAPI_0.6.sol line 1268). Under the amended EIP-8151, unless the callback's sender warms the signer, the proof fails and the callback reverts (line 128); nothing reaches the coordinator. No oracle function changes that gas (setGasPriceAndGas sets only the callback gas). The coordinator's handleRandom accepts any holder of its oracle role; account 0x8908...6f50, an account with no code, holds that role and is its role admin, so it can deliver results or grant the role to a replacement. The oracle's 0.0599 ETH leaves only with a passing callback, to the coordinator. The path is dormant, not closed for good: the connector's admin can register a callback sender.

Rated HIGH (R5, the owner, 2026-12-25): with the update path, the oracle's own ETH locks without it.

### Checks

- Team: line 45 of BullrunBabesToken.sol in the verified source reads "_setBaseURI("https://www.bullrunbabes.com/api/metadata/");".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: CRITICAL (no update path): the coordinator's owner holds its oracle role and administers it, so results can reach the coordinator without this oracle's recovery.
- Ruled out: not-affected (closed for good): draws are still open and the Provable connector's admin can register a callback sender again.
- Ruled out: A wrong verdict: a failed proof reverts, so no draw is settled with a bad number.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
- 2026-12-25: re-rated LOW to HIGH (R5, the owner, 2026-12-25): with the update path, the oracle's own ETH stays locked without it.


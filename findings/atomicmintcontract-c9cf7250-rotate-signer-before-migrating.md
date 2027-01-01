---
id: atomicmintcontract-c9cf7250-rotate-signer-before-migrating
format: 2
title: "pumpBTC sent to Ethereum is stuck if two of three executors take real code"
status: confirmed
severity: HIGH
justification: "If two of three executors take real code, what users sent here is never minted, unless the live admin upgrades first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9cf72500da54368bd82eb4d81a2d050792c7ed7'
  name: AtomicMintContract
  project: pumpbtc
  code: verified
  code_url: https://etherscan.io/address/0x90a9c0a1545dcc585c94d602ac64ed378f7d0170#code
  proxy_of: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 488
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Replace an executor with updateExecutors, or upgrade the contract, before a second executor's account takes real code."
evidence_level: source
checks:
- id: recover
  source: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  file: contracts/Permissions.sol
  line: 300
  has: require(signer == ecrecover(digest, v, r, s), "Invalid signature");
  says: each executor signature is recovered with ecrecover and must equal the named executor
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  file: contracts/Permissions.sol
  line: 290
  has: require(isExecutor, "Non-executor");
  says: each named signer must be in the stored executor set
  for:
  - evidence-1
- id: threshold
  source: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  file: contracts/Permissions.sol
  line: 265
  has: require(executors.length >= $._exeThresholdForIndex[exeIndex], "Does not meet threshold");
  says: at least the stored threshold of executors must sign
  for:
  - evidence-1
  - what
- id: mintsig
  source: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  file: contracts/mint/AtomicMintContract.sol
  line: 73
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeMint checks the executors' signatures before minting
  for:
  - what
- id: burnsig
  source: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  file: contracts/mint/AtomicMintContract.sol
  line: 137
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeBurn checks the executors' signatures before burning
  for:
  - what
- id: update
  source: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  file: contracts/Permissions.sol
  lines:
  - 180
  - 196
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: updateExecutors installs a new executor set signed by the current executors
  for:
  - evidence-2
- id: delay
  source: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  file: contracts/Permissions.sol
  lines:
  - 187
  - 188
  has: require(activeSince > block.timestamp + 36 hours
  says: a new set takes effect between 36 hours and 5 days after the update
  for:
  - action
  - evidence-2
- id: upgrade
  source: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  file: contracts/mint/AtomicMintContract.sol
  line: 27
  has: function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}
  says: the admin can upgrade the contract
  for:
  - action
  - what
- id: admin
  call: '0xc9cf72500da54368bd82eb4d81a2d050792c7ed7'
  fn: getAdmin()(address)
  is: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  says: the admin that can upgrade
  for:
  - action
  - what
- id: adminlive
  nonce: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  is: 237
  says: the admin has sent 237 transactions
  for:
  - what
- id: set
  call: '0xc9cf72500da54368bd82eb4d81a2d050792c7ed7'
  fn: executorsForIndex(uint256)(address[])
  args:
  - 0
  is:
  - '0x62fe55a5a59a0382aa16388077105771bd327a68'
  - '0x48c2c935363339dabb53a14f9626a8426e1ac162'
  - '0x9dbc04ade3be3aefdb4aecdb451942e41ae841a2'
  says: the executor set holds three addresses
  for:
  - what
- id: threshold0
  call: '0xc9cf72500da54368bd82eb4d81a2d050792c7ed7'
  fn: exeThresholdForIndex(uint256)(uint256)
  args:
  - 0
  is: 2
  says: two executors must sign
  for:
  - action
  - justification
  - what
- id: nopending
  call: '0xc9cf72500da54368bd82eb4d81a2d050792c7ed7'
  fn: exeActiveSinceForIndex(uint256)(uint256)
  args:
  - 1
  reverts: true
  says: no second executor set exists, so none is pending
  for:
  - what
- id: e1
  code: '0x62fe55a5a59a0382aa16388077105771bd327a68'
  is: empty
  says: executor 1 has no code
  for:
  - justification
  - what
- id: e2
  code: '0x48c2c935363339dabb53a14f9626a8426e1ac162'
  is: empty
  says: executor 2 has no code
  for:
  - justification
  - what
- id: e3
  code: '0x9dbc04ade3be3aefdb4aecdb451942e41ae841a2'
  is: empty
  says: executor 3 has no code
  for:
  - justification
  - what
- id: token
  call: '0xc9cf72500da54368bd82eb4d81a2d050792c7ed7'
  fn: tokenForIndex(uint8)(address)
  args:
  - 193
  is: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  says: the bridge's token at index 193 is pumpBTC
  for:
  - what
- id: tokenname
  call: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  fn: symbol()(string)
  is: pumpBTC
  says: that token's symbol is pumpBTC
  for:
  - what
- id: channel
  source: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  file: contracts/ReqHelpers.sol
  line: 39
  has: string constant BRIDGE_CHANNEL = "pumpBTC Bridge";
  says: the verified source names this deployment the pumpBTC Bridge
  for:
  - project
  - what
- id: update-needs-quorum
  source: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  file: contracts/Permissions.sol
  line: 196
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: updateExecutors needs the same threshold of current executors' signatures
  for:
  - action
  - justification
  - what
- id: admin-eoa
  code: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  is: empty
  says: the admin is an account without code
  for:
  - what
- id: bridge-mints
  call: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc9cf72500da54368bd82eb4d81a2d050792c7ed7'
  is: 0x
  says: pumpBTC accepts a mint called by the bridge
  for:
  - what
- id: other-cannot-mint
  call: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: 'PumpToken: not the minter'
  says: another caller cannot mint pumpBTC
  for:
  - what
- id: setter
  source: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  file: contracts/Permissions.sol
  lines:
  - 180
  - 196
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: updateExecutors installs a new executor set only when the current executors' signatures pass
  for:
  - notes
- id: open-submit
  source: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  file: contracts/mint/AtomicMintContract.sol
  lines:
  - 68
  - 68
  has: function executeMint(bytes32 reqId, bytes32[] memory r, bytes32[] memory yParityAndS, address[] memory executors, uint256 exeIndex) external {
  says: executeMint has no caller check
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: burnheld
  source: '0x90a9c0a1545dcc585c94d602ac64ed378f7d0170'
  file: contracts/mint/AtomicMintContract.sol
  line: 127
  has: MintableERC20(tokenAddr).safeTransferFrom(proposer, address(this), amount);
  says: a user's tokens proposed for burning are held here until the burn runs or is cancelled back to them
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
related: []
reviews:
- who: r-c9cf7250, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: after two executors move to real code, updateExecutors needs 2 signatures and only one
    remains, so the set cannot be replaced; the card should say only an admin upgrade then restores mint and burn
    (the card was edited after this answer)'
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: pumpBTC bridge proxy (AtomicMintContract, implementation 0x90a9c0a1): mint and burn requests
    need ECDSA signatures from 2 of its 3 executors, no ERC-1271. PQ-17, INFORMATIONAL (re-rated from LOW). Refuter''s
    objection resolved: updateExecutors needs two current executors, so the set must be replaced while two can still
    sign; after two migrate only an admin upgrade (the admin is an account without code) restores mint and burn;
    what-3, justification and action now say so, backed by the refuter''s checks.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMint/executeBurn and updateExecutors require 2 of 3 stored executors via ecrecover (Permissions.sol:265,290,300; 196); no ERC-1271 path; admin upgrade via _authorizeUpgrade line 27"
  claims: "9ff0be17ce1cae9582efd557b7b7274caaa66f51377504e04cc35d62d8f6d758"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMint has no caller check (AtomicMintContract.sol:68); 2-of-3 executors, only updateExecutors signed by them (line 196) or the live admin's upgrade (line 27) replaces the set"
  claims: "a91f682e091732a661a0c49f1a3440692305f72bad3e260762e45c59cde1104a"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMint takes any caller (line 68); the set is 2 of 3 codeless executors, replaced only by their signed updateExecutors (line 196) or the live admin's upgrade (line 27)"
  claims: "7788c04dfa117971dea2a4bc517bc27538d13fb35bc7bb42a45056742a9077d5"
- who: "skylenet:T-01a2bcfc-a34a-7287-9ed6-e41bfd97c075, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 executors; updateExecutors signed by current executors (36h-5d delay); admin UUPS upgrade; burn cancellable after 72h; mint pays tokens the user gave up; HIGH."
  claims: "6faf9ef5933d813e6bf594594a087a12420cca4a6154d562128c48bc504ea898"
---

## What happens

This bridge mints pumpBTC for users who sent theirs from another chain, on the signatures of two of its three executors. If two take real code, nothing is minted here and users can't make them vouch. Only the executors' own signatures or the live admin's upgrade can prevent that.

## Evidence

- The [verified source](https://etherscan.io/address/0x90a9c0a1545dcc585c94d602ac64ed378f7d0170#code) recovers each executor signature with ecrecover and requires the stored threshold of executors.
- updateExecutors installs a new set signed by the current executors, effective 1.5 to 5 days later ([code](https://etherscan.io/address/0x90a9c0a1545dcc585c94d602ac64ed378f7d0170#code)).

## Reviewer notes

### Mechanism

executeMint (AtomicMintContract lines 68-90) and executeBurn (lines 132-146) build a digest from the request id and call _checkMultiSignatures (Permissions lines 245-261). It requires at least the stored threshold of distinct executors from the set at exeIndex (lines 263-292) and, for each, require(signer == ecrecover(digest, v, r, s)) (line 300). No ERC-1271 path exists. updateExecutors (lines 180-212) pushes a new set signed by the current set's threshold (line 196), active 36 hours to 5 days later; once two of the three executors have real code, only one can sign and the set can no longer be replaced, so only the admin's upgrade restores mint and burn. The admin can also upgrade the UUPS proxy (_authorizeUpgrade onlyAdmin, line 27). At block 26,438,999 only set 0 exists: three executors, all without code, threshold 2; exeActiveSinceForIndex(1) reverts, so no replacement is pending. The admin is an account without code that has sent 237 transactions. The token at index 193 is pumpBTC (0xf469fbd2...). Amended text: executeMint takes any caller (open-submit); the executor's code never runs there to vouch, and only executor-signed updateExecutors (setter) or an admin upgrade replaces the set.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): a burn that waits here can be cancelled by its sender after 72 hours, but a mint pays for tokens the user already gave up on the other chain, and nothing here gives those back. The admin's upgrade is the update path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for executors with code: _checkMultiSignatures and __checkSignature have none (Permissions lines 245-301).
- Ruled out: executors already with code: all three have empty code at the block.
- Ruled out: a gas amount fixed for the recovery: the source calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: the implementation address alone: this proxy is the address in use; the implementation is a separate row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).

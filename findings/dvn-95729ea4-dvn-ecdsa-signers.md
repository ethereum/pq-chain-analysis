---
id: dvn-95729ea4-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Forged signer quorum verifies fake messages for OApps requiring this DVN; operator must deploy a
  post-quantum DVN.
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  name: DVN
  project: layerzero
  code: verified
  code_url: https://etherscan.io/address/0x95729ea44326f8add8a9b1d987279dbdc1dd3dff#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a DVN that verifies post-quantum signatures or proofs and have OApps point their configs at it.
evidence_level: source
checks:
- id: c1
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifySignatures recovers each signer with ECDSA.tryRecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/MultiSig.sol
  line: 93
  has: if (error != ECDSA.RecoverError.NoError) return (false, Errors.SignatureError);
  says: a failed recovery rejects the signature set
  for:
  - what
- id: c3
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the ecrecover precompile
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: signers are changed only by the contract itself via setSigner
  for:
  - action
  - evidence-3
  - justification
- id: q1
  call: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  fn: quorum()(uint64)
  is: 1
  says: The signature quorum is 1 at the block
  for:
  - notes
- id: q2
  call: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  fn: signerSize()(uint64)
  is: 1
  says: The signer set has 1 signer at the block
  for:
  - notes
- id: p1
  call: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  fn: paused()(bool)
  is: false
  says: The contract is not paused at the block
  for:
  - notes
- id: s1
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/DVN.sol
  line: 132
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: quorumChangeAdmin has no role or pause modifier
  for:
  - notes
- id: s2
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/DVN.sol
  line: 154
  has: _grantRole(ADMIN_ROLE, abi.decode(_param.callData, (address)));
  says: a valid quorum grants ADMIN_ROLE to any address
  for:
  - notes
- id: s3
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute is ADMIN_ROLE only and checks no pause flag
  for:
  - notes
- id: s4
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/Worker.sol
  line: 127
  has: function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: withdrawToken moves native or any token held, ADMIN_ROLE only
  for:
  - notes
- id: s5
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/Worker.sol
  line: 117
  has: function withdrawFee(address _lib, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: withdrawFee pulls fees from a message lib, ADMIN_ROLE only
  for:
  - notes
- id: s6
  source: '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  file: contracts/uln/dvn/DVN.sol
  line: 60
  has: ) Worker(_messageLibs, _priceFeed, 12000, address(0x0), _admins) MultiSig(_signers, _quorum) {
  says: the constructor passes a zero role admin, so no DEFAULT_ADMIN_ROLE holder
  for:
  - notes
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x95729ea44326f8add8a9b1d987279dbdc1dd3dff'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures uses ecrecover (MultiSig.sol:91, ECDSA.sol:139); quorum 1, unpaused, quorumChangeAdmin ungated (DVN.sol:132,154); live state stated"
  claims: "7d1c5990b801e9ccab709dc9fd6459e80dc2da7c69f791141bc138cdd0d933de"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "6b6f59c4d5c3113b918a38e5c93e866de4e908943a691eeaf34799611842334e"
related: []
---

## What happens

This DVN contract accepts a call only when a quorum of signatures recovers, via ECDSA, to addresses in its signer set. A quantum attacker who derives the signer keys from their public keys can forge that quorum and have the DVN verify fabricated cross-chain messages.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x95729ea44326f8add8a9b1d987279dbdc1dd3dff#code) recovers each 65-byte signature with ECDSA.tryRecover.
- [tryRecover](https://etherscan.io/address/0x95729ea44326f8add8a9b1d987279dbdc1dd3dff#code) calls ecrecover on the signed digest.
- [setSigner](https://etherscan.io/address/0x95729ea44326f8add8a9b1d987279dbdc1dd3dff#code) is onlySelf and sets signer addresses, so rotation stays within ECDSA keys.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (lines 81-99) requires signatures.length == quorum*65, hashes with the Ethereum signed-message prefix, then for each slice calls ECDSA.tryRecover (line 91), which uses ecrecover (ECDSA.sol line 139); it rejects errors (line 93), unordered or duplicate signers (line 94) and non-members (line 95). DVN.execute (line 171) needs ADMIN_ROLE and a valid quorum, and quorumChangeAdmin (line 132) has no role or pause guard: it grants ADMIN_ROLE on quorum signatures alone (line 154), so forged signer keys give admin and then arbitrary calls such as ReceiveUln302.verify for OApps requiring this DVN. setSigner (line 99) is onlySelf and only swaps ECDSA signer addresses.

State at the block: the signed path is live. quorum is 1 and signerSize is 1 (calls q1, q2), so one ECDSA key is the whole committee; the contract is not paused (call p1), and neither quorumChangeAdmin nor execute checks the pause flag. The constructor passed a zero role admin (line 60), so the DVN has no DEFAULT_ADMIN_ROLE holder; ADMIN_ROLE holders were not read, but they do not close the path, since quorumChangeAdmin needs none. There were no transactions to it in the 90 days to the block, so the path is unused but open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the contract held no ETH at the block (value.usd); tokens held at the block were not read, the explorer lists none now. Exits of the contract's own balance, all ADMIN_ROLE only and so reachable once a forged quorum grants ADMIN_ROLE: execute (arbitrary target.call, DVN.sol line 205), Worker.withdrawToken (native or any ERC20 to any address, Worker.sol line 127) and Worker.withdrawFee / DVN.withdrawFeeFromUlnV2 (fees held by a message lib, to any address). The risk here is forged verification of cross-chain messages, not funds held at this address. No proxy or upgrade path: the fix is a new DVN that OApps point their configs at.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).

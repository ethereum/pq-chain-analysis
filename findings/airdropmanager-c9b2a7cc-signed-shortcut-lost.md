---
id: airdropmanager-c9b2a7cc-signed-shortcut-lost
format: 2
title: Airdrop claimants whose accounts take real code lose the signed claim
status: confirmed
severity: INFORMATIONAL
justification: Only a claimant that moves its account to real code loses the signed claim; the direct claim still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9b2a7cc412dd28a6171c8a120406b98103a6361'
  name: AirdropManager
  code: verified
  code_url: https://etherscan.io/address/0x820d131e4a9076116be89d45ff824624152fbce6#code
  proxy_of: '0x820d131e4a9076116be89d45ff824624152fbce6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1f47ce61efd084a0d488be6172c63734eaf50dbb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Point claimants whose accounts take real code to claim or claimBatch instead of the signed claim functions.
evidence_level: source
checks:
- id: sig1
  source: '0x820d131e4a9076116be89d45ff824624152fbce6'
  file: src/AirdropManager.sol
  line: 222
  has: if (ECDSA.recover(airdrops[id].eip191MessageHash, v, r, s) != sender) revert SenderMismatch();
  says: claimWithSignature reverts unless the ECDSA signer of the stored message is the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig2
  source: '0x820d131e4a9076116be89d45ff824624152fbce6'
  file: src/AirdropManager.sol
  line: 261
  has: if (ECDSA.recover(airdrops[id].eip191MessageHash, vs[i], rs[i], ss[i]) != sender) revert SenderMismatch();
  says: claimBatchWithSignature applies the same check per airdrop
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x820d131e4a9076116be89d45ff824624152fbce6'
  file: src/AirdropManager.sol
  lines:
  - 203
  - 207
  has: _processClaim(id, msg.sender, amount, proof);
  says: claim pays the caller's claim with no signature, given agreedToTnC
  for:
  - action
  - evidence-1
  - justification
  - what
- id: directbatch
  source: '0x820d131e4a9076116be89d45ff824624152fbce6'
  file: src/AirdropManager.sol
  lines:
  - 133
  - 162
  has: _validateClaim(id, token_, vault_, sender, amount, proofs[i]);
  says: claimBatch runs the same validation as the signed batch, with no signature
  for:
  - action
  - justification
  - what
- id: leaf
  source: '0x820d131e4a9076116be89d45ff824624152fbce6'
  file: src/AirdropManager.sol
  line: 334
  has: return keccak256(abi.encodePacked(msg.sender, amount));
  says: the claim leaf is the caller and amount
  for:
  - what
- id: ended
  source: '0x820d131e4a9076116be89d45ff824624152fbce6'
  file: src/AirdropManager.sol
  line: 291
  has: if (airdrop.endTime <= block.timestamp) revert Ended();
  says: a claim after an airdrop's end time reverts
  for:
  - what
- id: update
  source: '0x820d131e4a9076116be89d45ff824624152fbce6'
  file: src/AirdropManager.sol
  lines:
  - 107
  - 115
  has: ) external onlyOwner {
  says: updateAirdrop lets the owner set a new window for an airdrop
  for:
  - what
- id: ecdsa
  source: '0x820d131e4a9076116be89d45ff824624152fbce6'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x820d131e4a9076116be89d45ff824624152fbce6'
  has: 1626ba7e
  absent: true
  says: the implementation code does not hold the ERC-1271 selector
  for:
  - what
- id: no1271old
  bytecode: '0x820d131e4a9076116be89d45ff824624152fbce6'
  has: 20c13b0b
  absent: true
  says: the implementation code does not hold the legacy ERC-1271 selector
  for:
  - notes
- id: paused
  call: '0xc9b2a7cc412dd28a6171c8a120406b98103a6361'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - evidence-2
- id: owner
  call: '0xc9b2a7cc412dd28a6171c8a120406b98103a6361'
  fn: owner()(address)
  is: '0x4093c9737119c8ac601885c2fbe81db2a5548cf8'
  says: the owner is 0x4093c9737119c8ac601885c2fbe81db2a5548cf8
  for:
  - what
- id: safever
  call: '0x4093c9737119c8ac601885c2fbe81db2a5548cf8'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - what
- id: safethr
  call: '0x4093c9737119c8ac601885c2fbe81db2a5548cf8'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two signatures
  for:
  - what
- id: safenonce
  call: '0x4093c9737119c8ac601885c2fbe81db2a5548cf8'
  fn: nonce()(uint256)
  is: 9
  says: the owner Safe has executed nine transactions
  for:
  - what
- id: total
  call: '0xc9b2a7cc412dd28a6171c8a120406b98103a6361'
  fn: total()(uint256)
  is: 3
  says: three airdrops have been created
  for:
  - evidence-2
  - what
- id: a1
  call: '0xc9b2a7cc412dd28a6171c8a120406b98103a6361'
  fn: airdrops(uint256)(address,address,bytes32,bytes32,uint256,uint256)
  args:
  - 1
  is:
  - '0x4093c9737119c8ac601885c2fbe81db2a5548cf8'
  - '0xec53bf9167f50cdeb3ae105f56099aaab9061f83'
  - '0xa9d8f5ae785cfa7948ae35b635ac94795ae251e49a67e29a2bdbb972cb18d130'
  - '0x4167946cae35475b234e76e6a35dd16452d00eb5b486c973fb1fc6e73cf1f877'
  - 1734663600
  - 1740020400
  says: airdrop 1 ended at 1740020400
  for:
  - evidence-2
  - what
- id: a2
  call: '0xc9b2a7cc412dd28a6171c8a120406b98103a6361'
  fn: airdrops(uint256)(address,address,bytes32,bytes32,uint256,uint256)
  args:
  - 2
  is:
  - '0x4093c9737119c8ac601885c2fbe81db2a5548cf8'
  - '0xc71b5f631354be6853efe9c3ab6b9590f8302e81'
  - '0x7abe32871495c407b6e84a8a70ee0b6ebc6f1eb98dcf66ac9424420606549f6e'
  - '0x2c92eb147a6c37aeb58e756aa72525eb2970fb7a265636fd3d477881859e2b19'
  - 1739347200
  - 1744444800
  says: airdrop 2 ended at 1744444800
  for:
  - evidence-2
  - what
- id: a3
  call: '0xc9b2a7cc412dd28a6171c8a120406b98103a6361'
  fn: airdrops(uint256)(address,address,bytes32,bytes32,uint256,uint256)
  args:
  - 3
  is:
  - '0x4093c9737119c8ac601885c2fbe81db2a5548cf8'
  - '0xec53bf9167f50cdeb3ae105f56099aaab9061f83'
  - '0x61eec019c3d045d62172a5a9fe322fe413edbc9bcf992155121761b5834de1d2'
  - '0x4167946cae35475b234e76e6a35dd16452d00eb5b486c973fb1fc6e73cf1f877'
  - 1764316800
  - 1766908800
  says: airdrop 3 ended at 1766908800 (2025-12-28)
  for:
  - evidence-2
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time is 1794969479, after every airdrop's end
  for:
  - evidence-2
  - what
- id: allow1
  call: '0xec53bf9167f50cdeb3ae105f56099aaab9061f83'
  fn: allowance(address,address)(uint256)
  args:
  - '0x4093c9737119c8ac601885c2fbe81db2a5548cf8'
  - '0xc9b2a7cc412dd28a6171c8a120406b98103a6361'
  is: 0
  says: the vault allows this contract no EIGEN
  for:
  - what
- id: allow2
  call: '0xc71b5f631354be6853efe9c3ab6b9590f8302e81'
  fn: allowance(address,address)(uint256)
  args:
  - '0x4093c9737119c8ac601885c2fbe81db2a5548cf8'
  - '0xc9b2a7cc412dd28a6171c8a120406b98103a6361'
  is: 0
  says: the vault allows this contract no ZK
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9b2a7cc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: AirdropManager proxy. claimWithSignature and claimBatchWithSignature only check that the
    ECDSA signer is the caller (a fixed terms message, no amount or nonce); claim and claimBatch pay the same proven
    claim directly, so PQ-19 INFORMATIONAL. All three airdrops have ended; the owner, a 2-of-3 Safe, can open a
    new window. Refuter agrees; no corrections.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "4643b0c9ea767df4787dda318398060bcf0d14e42cf2559a554ec470b79d1e75"
related: []
---

## What happens

This airdrop manager pays a proven claim when the caller signs a fixed terms message with ECDSA, or calls claim. A caller whose account takes real code loses the signed claim; an EIP-7702 delegation keeps it. All three airdrops have ended and the vault allows it no tokens; the owner can open one.

## Evidence

- [claimWithSignature](https://etherscan.io/address/0x820d131e4a9076116be89d45ff824624152fbce6#code) requires the ECDSA signer to be the caller; claim does the same claim with no signature.
- [Airdrop state](https://etherscan.io/address/0xc9b2a7cc412dd28a6171c8a120406b98103a6361#readProxyContract): three airdrops, the last ended on 2025-12-28; not paused.

## Reviewer notes

### Mechanism

The proxy runs AirdropManager. claimWithSignature (lines 217-225) recovers the signer of airdrops[id].eip191MessageHash with OpenZeppelin ECDSA.recover (plain ecrecover, ECDSA.sol line 142) and reverts SenderMismatch unless it equals msg.sender; claimBatchWithSignature (line 261) does the same per id. Both then run the same checks as the direct functions: whenNotPaused, start and end time, blocklist, the Merkle leaf keccak(msg.sender, amount), claimed flag, then transferFrom the vault. claim (lines 203-207) and claimBatch (lines 133-163) do the same with a bool agreedToTnC instead of a signature. The signature binds no amount or nonce; it is the caller's acceptance of a fixed message. Under EIP-8151 a caller with real code recovers nothing and the signed variants revert; the direct ones still pay it, since the leaf uses msg.sender. At the block: not paused, total is 3, every airdrop's endTime (1740020400, 1744444800, 1766908800) is before the block time 1794969479, so every claim reverts Ended; the vault (the owner Safe) gives this proxy zero allowance of EIGEN and ZK. The owner, a 2-of-3 Safe 1.4.1 that also owns the ProxyAdmin, can call createAirdrop or updateAirdrop (onlyOwner) to open a new window, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for callers with code: the implementation code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: a signature checked later: the signature is checked in the same call that pays, by the caller itself.
- Ruled out: closed for good: the owner Safe 0x4093c9737119c8ac601885c2fbe81db2a5548cf8 (threshold 2) has signers that sent transactions and can set a new airdrop window.
- Ruled out: a direct path missing: claim and claimBatch pay the same leaf for msg.sender with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

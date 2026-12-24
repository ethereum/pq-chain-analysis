---
id: verifytool-d05b5cc7-rotate-signer-before-migrating
format: 2
title: Verify tool rejects headers from a signer whose account has real code
status: confirmed
severity: INFORMATIONAL
justification: "Header signer with real code: users lose proofs; they cannot make it vouch and a new tool is no direct
  replacement."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  name: VerifyTool
  code: verified
  code_url: https://etherscan.io/address/0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Have the light node's admin switch it to a verify tool that handles signers with code before a signer's
  account takes real code.
evidence_level: source
checks:
- id: verify-header
  source: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  file: contracts/VerifyTool.sol
  lines:
  - 160
  - 163
  has: ret = verifySign(_seal, headerHash, _coinbase);
  says: verifyHeader is public and pure, hashes the header and calls verifySign with the coinbase; the submitter sends it
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: header-hash
  source: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  file: contracts/VerifyTool.sol
  line: 161
  has: headerHash = keccak256(abi.encodePacked(keccak256(abi.encodePacked(_headerWithoutSealAndAgg))));
  says: the signed hash is the double keccak of the header without seal and aggregate; it does not name the sender
  for:
  - notes
- id: recover
  source: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  file: contracts/VerifyTool.sol
  line: 209
  has: return coinbase == ECDSA.recover(hash, v, r, s);
  says: the seal's signer is recovered with ECDSA and compared with the coinbase; no direct call replaces the signer key
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: ecdsa-ecrecover
  source: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - what
- id: ecdsa-zero
  source: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: a recovery that returns zero yields InvalidSignature
  for:
  - what
- id: ecdsa-revert
  source: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'an invalid recovery reverts with ECDSA: invalid signature'
  for:
  - justification
  - what
- id: ecdsa-throw
  source: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 151
  - 154
  has: _throwError(error);
  says: ECDSA.recover throws the recovery error, so verifyHeader reverts
  for:
  - what
- id: lightnode-verifytool
  call: '0x0001805c0b57dbd48b5c5c26e237a135ddc678ae'
  fn: verifyTool()(address)
  is: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  says: the light node at this address names this contract as its verify tool at the block
  for:
  - action
  - evidence-3
  - justification
- id: lightnode-call
  source: '0x92649181ccf7775be3b212ff2e02f8f57366bff3'
  file: contracts/LightNode.sol
  line: 334
  has: (success, ) = verifyTool.verifyHeader(_bh.coinbase, ist.seal, deleteSealAndAggHeaderBytes);
  says: the light node passes the header's coinbase and seal to this verify tool
  for:
  - evidence-2
  - what
- id: lightnode-fail
  source: '0x92649181ccf7775be3b212ff2e02f8f57366bff3'
  file: contracts/LightNode.sol
  line: 335
  has: if (!success) return success;
  says: the light node fails the header check when verifyHeader does not succeed
  for:
  - evidence-2
  - what
- id: proof-path
  source: '0x92649181ccf7775be3b212ff2e02f8f57366bff3'
  file: contracts/LightNode.sol
  lines:
  - 309
  - 312
  has: success = _verifyHeaderSig(v, _receiptProof.header, _receiptProof.ist, _receiptProof.aggPk);
  says: receipt proof verification checks the header signature
  for:
  - what
- id: update-path
  source: '0x92649181ccf7775be3b212ff2e02f8f57366bff3'
  file: contracts/LightNode.sol
  lines:
  - 124
  - 125
  has: bool success = _verifyHeaderSig(v, bh, ist, aggPk);
  says: updateBlockHeader checks the header signature
  for:
  - what
- id: lightnode-admin
  storage: '0x0001805c0b57dbd48b5c5c26e237a135ddc678ae'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x117f6135206af7e23e33c1eefad69750c75a6888'
  says: the light node's EIP-1967 admin slot holds 0x117f6135206af7e23e33c1eefad69750c75a6888
  for:
  - action
  - justification
- id: lightnode-impl
  storage: '0x0001805c0b57dbd48b5c5c26e237a135ddc678ae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x92649181ccf7775be3b212ff2e02f8f57366bff3'
  says: the light node proxy's implementation slot holds 0x92649181
  for:
  - notes
- id: admin-nonce
  call: '0x117f6135206af7e23e33c1eefad69750c75a6888'
  fn: nonce()(uint256)
  is: 2
  says: the admin Safe has executed 2 transactions
  for:
  - notes
- id: set-verify-tool
  source: '0x92649181ccf7775be3b212ff2e02f8f57366bff3'
  file: contracts/LightNode.sol
  lines:
  - 96
  - 99
  has: function setVerifyTool(address _verifyTool) external onlyOwner {
  says: the light node's admin can replace the verify tool with a new contract; it does not replace the signer key
  for:
  - action
  - justification
  - notes
  - what
- id: only-owner
  source: '0x92649181ccf7775be3b212ff2e02f8f57366bff3'
  file: contracts/LightNode.sol
  lines:
  - 53
  - 56
  has: require(msg.sender == _getAdmin(), "Lightnode only admin");
  says: only the light node's admin passes the onlyOwner guard
  for:
  - action
  - justification
- id: upgrade
  source: '0x92649181ccf7775be3b212ff2e02f8f57366bff3'
  file: contracts/LightNode.sol
  lines:
  - 402
  - 404
  has: require(msg.sender == _getAdmin(), "LightNode only Admin can upgrade");
  says: only the light node's admin can upgrade it
  for:
  - notes
- id: no-pause
  selector: '0x92649181ccf7775be3b212ff2e02f8f57366bff3'
  fn: pause()
  absent: true
  says: the light node implementation has no pause selector
  for:
  - notes
- id: no-1271
  bytecode: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no-legacy-1271
  bytecode: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: selector-verify
  selector: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  fn: verifyHeader(address,bytes,bytes)
  absent: false
  says: the deployed code carries the verifyHeader selector
  for:
  - notes
- id: no-upgrade-tool
  selector: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  fn: upgradeTo(address)
  absent: true
  says: the verify tool has no upgrade function
  for:
  - justification
  - notes
  - what
- id: no-owner-tool
  selector: '0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a'
  fn: owner()
  absent: true
  says: the verify tool has no owner function
  for:
  - justification
  - notes
  - what
- id: admin-code
  code: '0x117f6135206af7e23e33c1eefad69750c75a6888'
  is: contract
  says: the light node's admin is a contract
  for:
  - notes
- id: admin-threshold
  call: '0x117f6135206af7e23e33c1eefad69750c75a6888'
  fn: getThreshold()(uint256)
  is: 3
  says: the light node's admin is a Safe with threshold 3
  for:
  - notes
- id: bridge-lightnode
  call: '0xfeb2b97e4efce787c08086dc16ab69e063911380'
  fn: lightNode()(address)
  is: '0x0066d7c5e489f351fee88a1c0def2e5fb3a410de'
  says: the bridge reads another light node at the block
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'EIP-8151 as amended: ecrecover returns nothing for real code, keeps a 7702 delegation, and lets the signer''s
    code vouch'
  for:
  - what
- id: bridge-repointed
  logs: '0xfeb2b97e4efce787c08086dc16ab69e063911380'
  topic: '0xdbbd7b2f0d0e7ab85011e3c9115c836f3cc29f189c9c0f77b8f0dc718116c946'
  from: 20523782
  to: 20523782
  count: 1
  has: '0x0000000000000000000000000066d7c5e489f351fee88a1c0def2e5fb3a410de'
  says: in block 20,523,782 the bridge set its light node to 0x0066d7c5
  for:
  - what
- id: lightnode-recent
  logs: '0x0001805c0b57dbd48b5c5c26e237a135ddc678ae'
  topic: '0x34a75be8a536c66a8f450ebf1377a59caebe86a32a1e3c3f6f3ae1eeff21854e'
  from: 26437000
  to: 26438999
  count: 0
  says: no UpdateBlockHeader event on the light node in the 2,000 blocks before the pinned block
  for:
  - what
- id: tx-last-use
  tx: '0x9741b929e9e857064de2757e1d7666880f25c0590a58e23a0b8c5b9f5c2f2339'
  to: '0xfeb2b97e4efce787c08086dc16ab69e063911380'
  ok: true
  says: the last traced bridge swap that used this light node is at block 20,126,637 (2024-06-19)
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d05b5cc7, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card does not state that the light node it serves is dormant — the MAP bridge''s
    lightNode() is 0x0066d7c5 at the block (SetLightClient in block 20,523,782), the census''s last recovery by
    this code is at block 20,126,637 (2024-06-19), and no UpdateBlockHeader event is in the last 2,000 blocks; a
    dormant path a live admin can restart stays a notice that states the dormancy.; pattern (root issue): PQ-17
    fits the effect, but fixed-signer (''a key fixed in the code, with no way to replace  (the card was edited after
    this answer)'
- who: reader-200, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: VerifyTool 0xd05b5cc7: verifyHeader checks a header''s ECDSA seal against the header''s coinbase;
    the light node proxy 0x0001805c names it as verifyTool, and under the amended EIP-8151 a signer with real code
    counts only where its own code vouches. PQ-17 INFORMATIONAL migration notice, covered by the amended vouch (no
    unfixed): verifyHeader is public pure and its hash names no sender, so the signer can send verifyHeader itself
    and vouch; the light node''s admin (Safe, threshold 3) can replace the tool with setVerifyTool or upgrade. Refuter
    objections all accepted: (1) dormancy/use: what-2, mechanism and ruled_out now state the light node is little
    used (the MAP bridge reads another light node 0x0066d7c5 set in block 20,523,782; no UpdateBlockHeader event
    in the last 2,000 blocks; last traced use block 20,126,637) and live by its guards; (2) root issue: the signer
    is the header''s coinbase, not fixed in VerifyTool''s code, and setVerifyTool replaces the tool, so the row
    moves to rotate-signer-before-migrating; (3) amended text: what-1, justification and action now say the recovery
    returns nothing unless the account vouches and the signer can send verifyHeader and vouch.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: verifyHeader compares ecrecover to the header coinbase, is public pure with no sender in the hash so the signer can send it and vouch; little used but live"
  claims: "32e52edc3536f45faa4393dd58cdddc7353a1781395005a768754185b63211c5"
- who: "skylenet:T-01a2a52c-8788-7331-be3f-c8a36973e07e, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: VerifyTool.sol:209 compares the seal's ECDSA recovery with the coinbase, and LightNode.sol:334 passes the header's coinbase; the submitter loses, the signer does not, and no direct call replaces the key."
  claims: "43a31a1afa21c1d39a53f0e1e94f319476335978d28518c38d6e52d6d0f0d315"
related: []
---

## What happens

VerifyTool checks a header's ECDSA seal against the coinbase. If the signer takes real code, a proof or header submitter loses the check; the signer loses nothing, the caller cannot make it vouch, and no direct call replaces its key. A new verify tool is a new contract, not a direct replacement.

## Evidence

- [VerifyTool's source](https://etherscan.io/address/0xd05b5cc792ee33e18e5cd620ae177b233bf4f36a#code) recovers the seal's signer with ECDSA and compares it with the coinbase argument.
- [LightNode's source](https://etherscan.io/address/0x92649181ccf7775be3b212ff2e02f8f57366bff3#code) passes the header's coinbase to verifyHeader (line 334).
- The [light node](https://etherscan.io/address/0x0001805c0b57dbd48b5c5c26e237a135ddc678ae#code) names this contract as its verify tool at the block.

## Reviewer notes

### Mechanism

VerifyTool.verifyHeader (156-163) hashes the header without its seals (161) and calls verifySign(_seal, headerHash, _coinbase) (162). verifySign (204-210) splits the 65-byte seal and returns coinbase == ECDSA.recover(hash, v, r, s) (209). OpenZeppelin ECDSA calls ecrecover (139); a zero result reverts (140-142, 26-27, 151-154). The light node proxy 0x0001805c runs 0x92649181 and names this address as its verifyTool; _verifyHeaderSig (317-338) calls verifyTool.verifyHeader(_bh.coinbase, ist.seal, ...) at 334 and returns false if it fails (335). Proofs reach it via verifyProofData and verifyProofDataWithCache (132-145, 153-159, 309-312); updateBlockHeader via 124. The light node has no pause; its proof functions are public, and updateBlockHeader only requires the next epoch header (106-107). The light node's admin (EIP-1967 slot, a Safe) can call setVerifyTool (96-99, onlyOwner 53-56) or upgrade (402-404). Under the amended EIP-8151 a signer with real code counts only where its own code vouches; verifyHeader is public pure and the header hash names no sender, so the signer could send it and vouch, but the proof or header submitter who loses cannot make it do so. The signer key is the header's coinbase, not a stored key, and no direct call replaces it; the light node's admin can switch to a new verify tool, but that is a new contract, not a direct replacement of the key: unfixed third-party. The light node is little used: the MAP bridge reads another light node 0x0066d7c5, no UpdateBlockHeader event in the last 2,000 blocks, last traced use block 20,126,637.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a stored key in VerifyTool or a direct call replacing the signer key: it stores none and compares with the header's _coinbase argument (LightNode.sol 334); setVerifyTool replaces the tool with a new contract, not the signer key.
- Ruled out: a signature checked again later (PQ-15): the seal is checked in the same call that accepts the header or proof (309, 334).
- Ruled out: a fixed gas amount: ECDSA calls ecrecover with all gas (ECDSA.sol 139); VerifyTool caps none.
- Ruled out: a direct path without the signature: the light node accepts a header only after verifyHeader succeeds (334-335).
- Ruled out: a closed path: verifyHeader is public pure, the light node has no pause and its proof functions are public; little used (last traced use block 20,126,637).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4942: unfixed third-party: the proof or header submitter loses and cannot make the signer vouch; no direct call replaces the key and a new verify tool is not a direct replacement.

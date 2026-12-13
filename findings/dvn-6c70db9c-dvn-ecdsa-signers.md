---
id: dvn-6c70db9c-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: DVN signers are ECDSA keys; forged quorums verify fake messages. The operator must deploy a post-quantum
  DVN.
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  name: DVN
  project: layerzero
  code: verified
  code_url: https://etherscan.io/address/0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a DVN that verifies post-quantum signatures or proofs, and have OApps point their configs at it.
evidence_level: source
checks:
- id: c1
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature is recovered with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c3
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses the secp256k1 ecrecover precompile.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: Signer changes are onlySelf, gated by the multisig.
  for:
  - action
  - evidence-3
  - justification
- id: v-len
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Exactly quorum 65-byte signatures are required.
  for:
  - what
- id: v-member
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Each recovered signer must be in the committee.
  for:
  - evidence-1
  - what
- id: x-exec
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: contracts/uln/dvn/DVN.sol
  line: 210
  has: param.target.call(param.callData)
  says: An ADMIN_ROLE caller can make the DVN call any target with any data.
  for:
  - justification
  - notes
- id: x-fee
  source: '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
  file: contracts/uln/dvn/DVN.sol
  line: 227
  has: function withdrawFeeFromUlnV2(address _lib, address payable _to, uint256 _amount) external onlyRole(ADMIN_ROLE)
  says: Only collected fees leave through withdrawFeeFromUlnV2, admin-gated.
  for:
  - justification
  - notes
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a'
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
  note: "tools/verify_card.py, another model, from --prepare: DVN.execute (DVN.sol:176-215) requires MultiSig.verifySignatures (MultiSig.sol:93-112), which ecrecovers each of quorum signatures and requires committee membership; setSigner is onlySelf (line 104)."
  claims: "c8ac1802158fa51d692dcd8b609ab917b21c8e86e297c3b9305b242f172da3bf"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "cec9edf414eb6e5dc30195a36c2e8c5a4120285996cbaafea0c1fac5acb20104"
related: []
---

## What happens

This DVN accepts a call only with a quorum of ECDSA signatures from its signer set. A quantum attacker who recovers enough signer keys can forge that quorum and have the DVN verify fabricated cross-chain messages for OApps that require it.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a#code) recovers each 65-byte signature with ECDSA and requires the signer to be in the committee.
- [tryRecover](https://etherscan.io/address/0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a#code) relies on the ecrecover precompile (secp256k1).
- [setSigner](https://etherscan.io/address/0x6c70db9ce65fa37499c1f1a150a6440fc9c7273a#code) rotates signers through the same multisig, so replacements are again ECDSA addresses.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (lines 93-112) requires _signatures.length == quorum*65 (line 94). It takes the EIP-191 digest (line 98) and, for each slice, calls ECDSA.tryRecover (line 104), which uses ecrecover (ECDSA.sol line 139). It requires ascending signer order (line 107) and committee membership (line 108). Per kev's finding, DVN.execute checks this before calling ReceiveUln302.verify. Once all required DVNs have verified, the payload commits to EndpointV2 and the OApp's lzReceive releases funds. setSigner is onlySelf (DVN.sol line 104), so signer rotation goes through the same ECDSA quorum.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not upgradeable per registry record
- Holdings: no ETH at the block (eth_getBalance 0); the explorer lists no tokens now; no token balance was read. The DVN is not a pool of user deposits: it verifies messages, and OApp funds sit in OApps.
- Exits: execute (line 176, ADMIN_ROLE) can call any target with any data (line 210), so an admin could move anything the DVN held; withdrawFeeFromUlnV2 (line 227, ADMIN_ROLE) moves only collected fees. Neither releases OApp funds. The fix is a new DVN the OApps point their configs at.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).

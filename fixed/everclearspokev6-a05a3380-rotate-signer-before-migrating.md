---
id: everclearspokev6-a05a3380-rotate-signer-before-migrating
format: 2
title: Everclear spoke stops fills if its fill signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fill signer's account takes real code, and the owner Safe can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  name: EverclearSpokeV6
  project: everclear
  code: verified
  code_url: https://etherscan.io/address/0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae#code
  proxy_of: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the fill signer with updateFillSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: fill
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  line: 222
  has: _verifySignature(fillSigner, _data, _signature);
  says: fillIntent checks the solver's fill data against the stored fill signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  lines:
  - 610
  - 612
  has: revert EverclearSpoke_InvalidFillSignature();
  says: the fill signature is recovered with ECDSA and the call reverts unless it equals the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa2
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  line: 610
  has: address _recoveredSigner = ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(_hash), _signature);
  says: the recovery is ECDSA.recover over the eth-signed message hash
  for:
  - notes
- id: signer
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: fillSigner()(address)
  is: '0xd148c7f37b346a4bd8e14f8c1f181f5f640481c8'
  says: the fill signer is set at the block
  for:
  - what
- id: signercode
  code: '0xd148c7f37b346a4bd8e14f8c1f181f5f640481c8'
  is: empty
  says: the fill signer's account has no code at the block, so it signs today
  for:
  - notes
- id: setter
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  lines:
  - 360
  - 365
  has: fillSigner = _feeSigner;
  says: updateFillSigner writes a new fill signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  line: 362
  has: ) external onlyOwner {
  says: updateFillSigner is owner-only
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: owner()(address)
  is: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe with threshold 2
  for:
  - evidence-2
  - justification
  - what
- id: owners
  call: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  fn: getOwners()(address[])
  is:
  - '0xd976faaa19135db4b846e43ddaaa9c66db842b7b'
  - '0x2eed1440842990fa61f0c396f981375fa6004131'
  - '0x9b903ae440cb1f01c342466d6db6b57a5bf98c3f'
  - '0x7fb1b8d2c4a8186426fb12a4ae483f0093ed2315'
  - '0x5d334979c6f565b9646975aedd2358d01f3db4c1'
  - '0xbc8988c7a4b77c1d6df7546bd876ea4d42df0837'
  says: the Safe has six owners
  for:
  - notes
- id: safenonce
  call: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  fn: nonce()(uint256)
  is: 77
  says: the Safe has executed 77 transactions, so it is live
  for:
  - notes
- id: team
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  line: 6
  has: Coded for Everclear
  says: the verified source names Everclear
  for:
  - project
  - what
- id: deposit
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  line: 315
  has: balances[_asset.toBytes32()][msg.sender.toBytes32()] += _amount;
  says: tokens deposited here are credited to the depositing user
  for:
  - whose
- id: lhpath
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  line: 297
  has: _verifySignature(lighthouse, _data, _nonce, _signature);
  says: the relayer queue paths check a signature of the lighthouse
  for:
  - evidence-3
- id: lhecdsa
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  lines:
  - 590
  - 593
  has: revert EverclearSpoke_InvalidSignature();
  says: the lighthouse signature is recovered with ECDSA and must equal the lighthouse
  for:
  - evidence-3
- id: lighthouse
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: lighthouse()(address)
  is: '0x38f188953f1e3afe83327c78aaef72e0498da2c6'
  says: the lighthouse is set at the block
  for:
  - notes
- id: lhcode
  code: '0x38f188953f1e3afe83327c78aaef72e0498da2c6'
  is: empty
  says: the lighthouse account has no code at the block
  for:
  - notes
- id: lhnonce
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: nonces(address)(uint256)
  args:
  - '0x38f188953f1e3afe83327c78aaef72e0498da2c6'
  is: 15890
  says: 15,890 lighthouse-signed calls have used a nonce here
  for:
  - notes
- id: direct
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  lines:
  - 242
  - 245
  has: ) external payable whenNotPaused {
  says: processFillQueue has no signature or caller check beyond the pause
  for:
  - evidence-3
- id: direct2
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  lines:
  - 228
  - 231
  has: ) external payable whenNotPaused {
  says: processIntentQueue has no signature or caller check beyond the pause
  for:
  - notes
- id: receiver
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: messageReceiver()(address)
  is: '0xf45d744e76be85c8e22228d2be0e045f4e656f2e'
  says: the message receiver the spoke delegates to
  for:
  - notes
- id: lhevent
  bytecode: '0xf45d744e76be85c8e22228d2be0e045f4e656f2e'
  has: 0be32d823eb66f9bc102ffe567930c4a8f19e2d4d5aedb1cb8b97c2c640aa315
  says: the message receiver's code holds the LighthouseUpdated event topic
  for:
  - notes
- id: no1271
  selector: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - notes
- id: paused
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: paused()(bool)
  is: false
  says: the spoke is not paused at the block
  for:
  - notes
- id: fillq
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: fillQueue()(uint256,uint256)
  is:
  - 95
  - 94
  says: the fill queue's last index is 94
  for:
  - notes
- id: upgrade
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  lines:
  - 746
  - 748
  has: ) internal override onlyOwner {}
  says: the owner can upgrade the proxy
  for:
  - notes
- id: builtin
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: ../../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses Solidity's ecrecover, which forwards all gas to the precompile
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-a05a3380, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Everclear''s spoke (EverclearSpokeV6): both fill functions check one stored fillSigner with plain
    ECDSA. Moved from signer-upgrade-only (was HIGH) to rotate-signer-before-migrating, INFORMATIONAL PQ-17: if
    the fill signer''s account takes real code fills stop until the owner, a live 2-of-6 Safe, replaces it with
    updateFillSigner. The lighthouse key, the row''s old lead, has an unsigned direct path (processIntentQueue and
    processFillQueue); whether a hub message can replace it is left open. The refuter agreed with every part.'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fillIntent/batchFillIntent (EverclearSpokeV6.sol:201,222) ECDSA-check the stored fillSigner with no 1271 branch; owner-only updateFillSigner (360-365) by a live 2-of-6 Safe; node checks all ok"
  claims: "f9d053f0699101e2830b16a6e09870073ab9efbf47cb12697fb96a9b283c5727"
related: []
---

## What happens

Everclear's spoke on Ethereum lets solvers fill intents with an ECDSA signature from a stored fill signer key. If that key's account moves to real code, fills stop until the owner, a 2-of-6 Safe, sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [fillIntent](https://etherscan.io/address/0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae#code) recovers the signature with ECDSA and reverts unless it matches the stored fill signer.
- [updateFillSigner](https://etherscan.io/address/0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae#code) lets the owner, a [2-of-6 Safe](https://etherscan.io/address/0xa02a88f0bbd47045001bd460ad186c30f9a974d6), replace the fill signer.
- Relayer calls signed by the [lighthouse key](https://etherscan.io/address/0xa05a3380889115bf313f1db9d5f335157be4d816#readProxyContract) stop the same way; anyone can still process the queues directly by paying the fee.

## Reviewer notes

### Mechanism

fillIntent (lines 211-225) and batchFillIntent (lines 177-208) of the implementation EverclearSpokeV6 build the fill data with the caller as solver and call the three-argument _verifySignature with fillSigner (lines 604-615). It recovers the address with ECDSA.recover over the eth-signed hash and reverts with InvalidFillSignature unless it equals fillSigner; there is no ERC-1271 branch. fillSigner is a storage variable (0xd148...81c8 at the block, an account with no code) that updateFillSigner (lines 360-366, onlyOwner) replaces. The owner is the Safe 0xa02a...74d6 (version 1.3.0, threshold 2, 6 owners, nonce 77), which can also upgrade the proxy (_authorizeUpgrade, onlyOwner, lines 746-748). processIntentQueueViaRelayer and processFillQueueViaRelayer check a nonce-bound ECDSA signature of the lighthouse (lines 583-596); the lighthouse's nonce here is 15,890. processIntentQueue and processFillQueue (lines 228-253) do the same queue work for any caller that pays the message fee, without a signature. The spoke is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature has none, and the implementation's code holds no isValidSignature(bytes32,bytes) selector.
- Ruled out: the row's claim that the trusted key is replaceable only by an upgrade: the fill signer has the owner-only setter updateFillSigner; the lighthouse has no setter in the spoke's own code, but the delegated message receiver 0xf45d...6f2e holds the LighthouseUpdated event, and the lighthouse's relayer path has a direct, unsigned alternative.
- Ruled out: a key already unset or with code: fillSigner and lighthouse are set and both accounts have no code at the block.
- Ruled out: a dormant path: paused() is false; the fill queue's last index is 94 and the lighthouse's nonce is 15,890, so both signed paths have been used.
- Ruled out: something that breaks with nobody migrating: ECDSA.recover calls Solidity's ecrecover (ECDSA.sol line 142), which forwards all gas to the precompile; no replay of this address is in the dossier (no scan leads for this added row).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

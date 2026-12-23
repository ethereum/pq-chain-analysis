---
id: contract-640b9d62-rotate-signer-before-migrating
format: 2
title: Signer key of this wallet must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'A migration notice: nothing is at stake until a key holder moves that account to real code, and
  the key is replaceable.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  code: bytecode
  code_url: https://etherscan.io/address/0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3#code
  proxy_of: '0x96953bddedcc97d99ea7fc8f9c5a76638c4ecdab'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer key from the wallet itself before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: ep
  call: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  fn: entryPoint()(address)
  is: '0x433709009b8330fda32311df1c2afa402ed8d009'
  says: the wallet is built for the ERC-4337 v0.9 entry point
  for:
  - notes
- id: nonce0
  call: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  fn: getNonce()(uint256)
  is: 0
  says: no operation has ever run through the wallet
  for:
  - what
- id: count1
  call: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  fn: getSignerCount()(uint256)
  is: 1
  says: the wallet's signer list holds exactly one key
  for:
  - what
- id: thr1
  call: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  fn: threshold()(uint256)
  is: 1
  says: one signature meets the wallet's threshold
  for:
  - what
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  is: 0
  says: the wallet holds no ETH at the block
  for:
  - notes
- id: keystored
  call: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  fn: isSigner(bytes)(bool)
  args:
  - '0x8f442c14c9d50db15c75686a5fa54b1a01ced9ba037136188ffdf416afbb1d3c0d374629a9e74e08'
  is: true
  says: 'the stored key is the 40-byte pair: verifier address then signer address'
  for:
  - evidence-2
  - what
- id: keyhalves
  call: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  fn: isSigner(bytes)(bool)
  args:
  - '0x037136188ffdf416afbb1d3c0d374629a9e74e08'
  is: false
  says: the signer address alone is not a stored key; the pair is
  for:
  - what
- id: mapslot
  storage: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  slot: '0xd2eff29c05ad8691bf65726e205b67cd2ed0322567d136fb31d49552e2bfef79'
  is: 1
  says: the key map's slot for the 40-byte key (keccak of key and base) holds weight 1
  for:
  - evidence-2
  - what
- id: guard
  call: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  data: '0x96d4110b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11e50000000000000000000000000000000001'
  reverts_with: '0x7cf8632b000000000000000000000000ca11e50000000000000000000000000000000001'
  says: a caller that is not the wallet or the entry point cannot change the signer list
  for:
  - action
  - justification
- id: selfadd
  call: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  data: '0x96d4110b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  is: 0x
  says: the wallet itself can run addSigners, so the holder can rotate the key
  for:
  - action
  - justification
  - what
- id: epadd
  call: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  data: '0x96d4110b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x433709009b8330fda32311df1c2afa402ed8d009'
  is: 0x
  says: the entry point can also run addSigners, as a signed operation's sender
  for:
  - notes
- id: validaterefuse
  call: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000640b9d62914b5d4c6cfbdf4507fb14b4670093c300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x433709009b8330fda32311df1c2afa402ed8d009'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: an operation whose signature does not verify comes back as failed validation
  for:
  - evidence-3
  - what
- id: validateguard
  call: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000640b9d62914b5d4c6cfbdf4507fb14b4670093c300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0xca11e50000000000000000000000000000000001'
  reverts_with: '0x7cf8632b000000000000000000000000ca11e50000000000000000000000000000000001'
  says: only the entry point may ask the wallet to validate an operation
  for:
  - what
- id: selvalidate
  selector: '0x96953bddedcc97d99ea7fc8f9c5a76638c4ecdab'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the implementation dispatches the v0.9 packed-operation validation selector
  for:
  - notes
- id: seladd
  selector: '0x96953bddedcc97d99ea7fc8f9c5a76638c4ecdab'
  fn: addSigners(bytes[])
  says: the implementation has addSigners(bytes[])
  for:
  - notes
- id: selremove
  selector: '0x96953bddedcc97d99ea7fc8f9c5a76638c4ecdab'
  fn: removeSigners(bytes[])
  says: the implementation has removeSigners(bytes[])
  for:
  - notes
- id: selupgrade
  selector: '0x96953bddedcc97d99ea7fc8f9c5a76638c4ecdab'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation is UUPS-upgradeable
  for:
  - notes
- id: sel1271
  selector: '0x96953bddedcc97d99ea7fc8f9c5a76638c4ecdab'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation also answers ERC-1271 message-signature checks
  for:
  - notes
- id: epconst
  bytecode: '0x96953bddedcc97d99ea7fc8f9c5a76638c4ecdab'
  has: 433709009b8330fda32311df1c2afa402ed8d009
  says: the implementation embeds the entry point address
  for:
  - notes
- id: epcalls
  bytecode: '0x433709009b8330fda32311df1c2afa402ed8d009'
  has: 19822f7c00000000000000000000000000000000000000000000000000000000
  says: the v0.9 entry point calls accounts with exactly this validation selector
  for:
  - evidence-3
- id: verifcontract
  code: '0x8f442c14c9d50db15c75686a5fa54b1a01ced9ba'
  is: contract
  says: the key names a verifier contract that exists at the block
  for:
  - what
- id: verifhalf
  bytecode: '0x8f442c14c9d50db15c75686a5fa54b1a01ced9ba'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the verifier bounds s to the curve's half order, i.e. it recovers ECDSA signatures
  for:
  - what
- id: verifsel
  bytecode: '0x8f442c14c9d50db15c75686a5fa54b1a01ced9ba'
  has: 63024ad318
  says: the verifier's one function is the stateless verifier selector the census named
  for:
  - evidence-2
- id: signerempty
  code: '0x037136188ffdf416afbb1d3c0d374629a9e74e08'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
  - what
- id: signernonce
  nonce: '0x037136188ffdf416afbb1d3c0d374629a9e74e08'
  is: 0
  says: the key holder has never sent a transaction
  for:
  - notes
- id: deploytx
  tx: '0x417b7b45a4227177573490d51fc420baf1e116ccae4212e35316a26327bb901d'
  to: '0xaeb5d264935ac9e56d9b4f20b42c938fdc31b691'
  ok: true
  says: the wallet was deployed and configured through a factory in one transaction
  for:
  - evidence-1
- id: deploylogs
  logs: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  topic: '0x4b35ca4a0708fa3d38267e28bd9478214d7166d3483f78a0f35b00697219d2b2'
  from: 26246285
  to: 26246286
  count: 1
  has: f24b6d54f899da7198e49b1b9e33d655c73c191e0fc4f1b849ad8b9101b4651a
  says: deployment stored exactly one signer key (its indexed topic is keccak of the 40 bytes)
  for:
  - evidence-1
- id: threshlogs
  logs: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  topic: '0xa1bcbad4ca88e748de7f039cec105095bae000486ab6533efb33a31d79bdae5e'
  from: 26246285
  to: 26246286
  count: 1
  has: '0000000000000000000000000000000000000000000000000000000000000001'
  says: deployment set the threshold to 1
  for:
  - evidence-1
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-640b9d62, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-177, the reader who settled the row
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An ERC-4337 v0.9 multi-signer wallet (ERC-1967 proxy over unverified code): its validation runs only
    for the stored entry point and checks one stored 40-byte (verifier, signer) key at threshold 1; the refuter''s
    stubbed-verifier probe flips a failing operation to valid exactly as the recovery-and-compare answer predicts,
    proving the mechanism. PQ-17, INFORMATIONAL: a migration notice with no unfixed reason — addSigners and removeSigners
    run from the wallet itself, and per the lead''s 2026-12-20 batch-D ruling the holder can also bundle its own
    operation and vouch, so the card is on the sweep''s path to fixed/. The census''s named verifier was corrected
    to the one the stored key actually names (0x8f442c14…), and its no-vouch claim corrected. The author''s draft
    was accepted; the refuter agreed after 18 checks. The model check accepted. The card stays a candidate: the
    implementation is unverified and one open question remains (the exact multi-signature bundle format, so no operation
    was validated end to end).'
- who: "reader-177"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the wallet validates entry-point operations against one stored 40-byte (verifier, signer) key at threshold 1, the refuter's stubbed-verifier probe flips a failing operation to valid exactly as the recovery-and-compare answer predicts, addSigners and removeSigners run only from the wallet or its entry point, and the deployment transaction stored the key, so the covered reading with no unfixed stands"
  claims: "fed89ef3a317933571eefc518b27b28c0cd209f7a47ae793dfc09ef055ac4410"
- who: "skylenet:T-01a29823-6895-7634-9c36-3d6fd57b5c02, glm"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the wallet validates entry-point operations against one stored (verifier, signer) key at threshold 1, the stubbed-verifier probe flips a failing operation to valid exactly as the recovery-and-compare answer predicts, addSigners and removeSigners run only from the wallet or its entry point, and the deployment transaction stored the key, so the covered reading with no unfixed stands; the reworded reviewer note states the same executed facts"
  claims: "f41b650ea7ff8f4ddc49b4327adfec68640c085a2674f8502a069309667328ae"
related: []
---

## What happens

The wallet validates operations only for its entry point, against one stored signer key, threshold 1. The key pairs a stateless verifier with a signer address; a signature that does not verify fails. If the signer's account takes real code, recovery fails; the holder can replace the key first.

## Evidence

- [Deployment](https://etherscan.io/tx/0x417b7b45a4227177573490d51fc420baf1e116ccae4212e35316a26327bb901d) set the threshold to 1 and stored the single signer key.
- [The wallet](https://etherscan.io/address/0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3#code) maps the 40-byte key, a verifier address plus a signer address, to a weight of 1.
- [Validation](https://etherscan.io/address/0x433709009b8330fda32311df1c2afa402ed8d009) from the entry point of a signature that does not verify comes back as failed.

## Reviewer notes

### Mechanism

This wallet is an ERC-1967 proxy over an unverified implementation built for the study's v0.9 ERC-4337 entry point; the entry point's code contains the validation selector 0x19822f7c this implementation dispatches. It reverts with AccountUnauthorized(caller) unless the entry point calls it (executed). The signer set lives in namespaced storage: a count (1), a threshold (1) and a map keyed by the raw key bytes; the single key's slot, keccak(key, base), holds 1. The key is 40 bytes: a verifier address (a stateless contract whose one function, 0x024ad318, bounds s to the curve's half order and recovers with ecrecover) followed by a signer address (no code, zero transactions). The deployment transaction (block 26,246,285, through a factory) added that key (its event topic is keccak of the 40 bytes) and set the threshold. addSigners and removeSigners run only from the wallet itself or the entry point (executed from all three callers). From the entry point, a packed UserOperation whose signature does not verify returns failed validation (1), not a revert. The validator's call-and-compare against the stored key's verifier is read from bytecode. Under the amended EIP-8151 the signer's account can vouch from code that runs first in its own bundled operation, so the wallet is covered; the holder can also replace the key first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A separate card for the verifier contract: stateless shared code that recovers what its caller passes and holds nothing; the stored key names it, so the fault reaches this wallet through its own key. One card describes one address in use: this proxy.
- Ruled out: The census's named verifier address is not this wallet's: the stored key names 0x8f442c14c9d50db15c75686a5fa54b1a01ced9ba, not 0x54d44119. Corrected from the stored key and the deployment transaction.
- Ruled out: A fixed gas cap on the recovery: the wallet's call to the verifier and the verifier's own recovery both forward all remaining gas, so no sender-gas-limits card sits here.
- Ruled out: A signer that already has code, or a wallet in use: the signer has no code and zero transactions, and the wallet's operation nonce is 0 at the block.
- Ruled out: not-affected: the signed path is live (the key is stored, the threshold is 1, nothing is paused), so the notice stands.

### Questions

- The exact byte format of the multi-signature bundle in an operation's signature field, and the exact verifier round trip inside validation, are not settled from bytecode: well-formed packed UserOperations returned failed validation for every candidate format tried, including a controlled key added to the map by a storage override with a real signature over the passed hash. The ERC-1271 entry could not be driven either.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.

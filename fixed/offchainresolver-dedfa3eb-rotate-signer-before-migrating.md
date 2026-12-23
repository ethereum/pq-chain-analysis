---
id: offchainresolver-dedfa3eb-rotate-signer-before-migrating
format: 2
title: 'curvy.name resolver: replace the gateway signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a gateway signer moves its account to real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0xdedfa3eb7e41596f929dc6106de3b62151a5a664#code
  copies: 1
  admin: '0xab9e87c7e2ea8528956406b9a68d81f090990e8b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new gateway signer with setSigners and remove the old one with removeSigner before that signer's account
  moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  file: contracts/SignatureVerifier.sol
  line: 29
  has: address signer = ECDSA.recover(makeSignatureHash(sender, expires, extraData, result), sig);
  says: the gateway's answer is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  file: contracts/OffchainResolver.sol
  lines:
  - 65
  - 67
  has: signers[signer],
  says: resolveWithProof reverts unless the recovered address is marked in the signers mapping
  for:
  - evidence-1
  - what
- id: lookup-src
  source: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  file: contracts/OffchainResolver.sol
  lines:
  - 47
  - 57
  has: revert OffchainLookup(
  says: resolve always reverts with OffchainLookup, sending the client to the stored gateway URL
  for:
  - what
- id: zero-lib
  source: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 151
  has: if (signer == address(0)) {
  says: a zero recovery is turned into the InvalidSignature error
  for:
  - justification
  - what
- id: zero-throw
  source: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover raises that error as ECDSAInvalidSignature
  for:
  - what
- id: sim-zero
  call: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  data: '0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000ffffffffffffffff00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000212340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000040000000000000000000000000dedfa3eb7e41596f929dc6106de3b62151a5a66400000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: an answer whose signature recovers zero reverts with ECDSAInvalidSignature
  for:
  - justification
  - what
- id: sim-lookup
  call: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  data: '0x9061b92300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000c056375727679046e616d6500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57de324932522ffbc837613ba81f93e7ff4f7ce83ad022644ce9a3504f4ee47c4d7b00000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x556f1830000000000000000000000000dedfa3eb7e41596f929dc6106de3b62151a5a664'
  says: resolve for curvy.name reverts with OffchainLookup, sending the client to the gateway
  for:
  - what
- id: url
  call: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  fn: url()(string)
  is: https://api.curvy.box/gateway/mainnet/{sender}/{data}.json
  says: the gateway URL is https://api.curvy.box/gateway/mainnet/{sender}/{data}.json
  for:
  - what
- id: ens-curvy
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x324932522ffbc837613ba81f93e7ff4f7ce83ad022644ce9a3504f4ee47c4d7b'
  is: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  says: the ENS registry names this address as curvy.name's resolver
  for:
  - what
- id: expiry
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: nameExpires(uint256)(uint256)
  args:
  - '0x089335840dce5ffa687387e20a12fb544ee3ed0855d35cd128f346ed40603316'
  is: '1853672152'
  says: curvy.name is registered until 1853672152
  for:
  - notes
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's time is 1794969479, before the name expires
  for:
  - notes
- id: no-1271
  bytecode: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: add
  source: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  file: contracts/OffchainResolver.sol
  lines:
  - 89
  - 94
  has: function setSigners(address[] calldata _signers) external onlyOwner {
  says: setSigners marks each address it is given as a signer; only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  file: contracts/OffchainResolver.sol
  lines:
  - 101
  - 104
  has: function removeSigner(address _signer) external onlyOwner {
  says: removeSigner unmarks a signer; only the owner can call it
  for:
  - action
  - evidence-2
- id: owner
  call: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  fn: owner()(address)
  is: '0xab9e87c7e2ea8528956406b9a68d81f090990e8b'
  says: the owner is 0xab9e…0e8b
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xab9e87c7e2ea8528956406b9a68d81f090990e8b'
  is: empty
  says: 'the owner has no code: a key-held account'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xab9e87c7e2ea8528956406b9a68d81f090990e8b'
  is: 13
  says: the owner has sent 13 transactions
  for:
  - evidence-2
- id: set-by-owner
  call: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  data: '0xa3772662000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xab9e87c7e2ea8528956406b9a68d81f090990e8b'
  is: 0x
  says: setSigners goes through when the owner sends it
  for:
  - action
  - evidence-2
  - justification
- id: set-by-other
  call: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  data: '0xa3772662000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7bdb0e98f7a9a51665cd6e180a33ed797aa1b9ce'
  reverts_with: '0x118cdaa7'
  says: the same setSigners reverts with OwnableUnauthorizedAccount from another account
  for:
  - evidence-2
- id: signer-set
  logs: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 22466191
  to: 22466191
  has: 6e8a8fea74fdcdd83b9d0dbf46a64948e20fd012
  says: NewSigners at deployment, block 22,466,191, names 0x6e8a…d012
  for:
  - evidence-3
- id: signer
  call: '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  fn: signers(address)(bool)
  args:
  - '0x6e8a8fea74fdcdd83b9d0dbf46a64948e20fd012'
  is: true
  says: 0x6e8a…d012 is a signer at the block
  for:
  - evidence-3
- id: signer-eoa
  code: '0x6e8a8fea74fdcdd83b9d0dbf46a64948e20fd012'
  is: empty
  says: that signer's account has no code
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x6e8a8fea74fdcdd83b9d0dbf46a64948e20fd012'
  is: 0
  says: 'the signer key has sent no transaction: it signs answers off chain'
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdedfa3eb7e41596f929dc6106de3b62151a5a664'
  is: 0
  says: this resolver holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-dedfa3eb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OffchainResolver 0xdedfa3eb is the CCIP-Read resolver that the ENS registry names for curvy.name
    at block 26,438,999. The name is registered until 1853672152. resolveWithProof recovers the gateway''s answer
    with OpenZeppelin 5.1 ECDSA.recover and reverts unless the signers mapping marks the recovered address. It has
    no ERC-1271 path. A zero recovery reverts with ECDSAInvalidSignature, which a simulation at the block shows.
    The owner 0xab9e…0e8b is a key-held account with nonce 13. It can add signers with setSigners and remove them
    with removeSigner; a simulated setSigners call from the owner succeeds. The signer 0x6e8a…d012, added at block
    22,466,191, has no code and nonce 0. The resolver holds no ETH. The contract is live. Rating: INFORMATIONAL
    migration notice, PQ-17 rotate-signer-before-migrating. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm live ECDSA-only gateway resolution, rejection of zero recovery, and owner-controlled signer rotation; PQ-17 fits and no duplicate is filed."
  claims: "6f41ea395c37cbf150bf432a617d05b79d9f83cc684155bb28cf45353f0860af"
related: []
---

## What happens

This resolver serves curvy.name through CCIP-Read and accepts the gateway's answer only if a stored signer signed it with ECDSA. If that signer's account takes real code, answers are refused until the owner adds a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xdedfa3eb7e41596f929dc6106de3b62151a5a664#code) recovers the gateway's signature with ECDSA and reverts unless it is a stored signer.
- setSigners and removeSigner let the [owner](https://etherscan.io/address/0xab9e87c7e2ea8528956406b9a68d81f090990e8b), a key-held account, change the signers.
- The signer added at deployment, [0x6e8a…d012](https://etherscan.io/address/0x6e8a8fea74fdcdd83b9d0dbf46a64948e20fd012), is still a signer and has no code.

## Reviewer notes

### Mechanism

resolve (OffchainResolver.sol, lines 47-58) always reverts with OffchainLookup, sending the client to the stored gateway URL (https://api.curvy.box/gateway/mainnet/{sender}/{data}.json). The client then calls resolveWithProof (lines 63-69): SignatureVerifier.verify (lines 26-34) decodes the answer, hashes 0x1900, the target, expires and the request and result, recovers the signer with OpenZeppelin 5.1 ECDSA.recover, which calls ecrecover with all remaining gas, and requires expires not to have passed. resolveWithProof then reverts unless the signers mapping marks the recovered address. Under EIP-8151 ecrecover returns zero for a signer whose account has real code; ECDSA.recover then reverts with ECDSAInvalidSignature (0xf645eedf), as a signature that recovers zero does at the block. An EIP-7702 delegation still recovers. The owner, a key-held account, can mark new signers with setSigners and unmark old ones with removeSigner; a call of setSigners from the owner goes through at the block and one from another account reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a second way to accept an answer: neither isValidSignature selector is in the code; resolveWithProof only checks the ECDSA recovery against the signer mapping (lines 65-67).
- Ruled out: a failure with nobody migrating: ecrecover gets no fixed gas amount; resolveWithProof is a view call with no transaction to replay.
- Ruled out: unused code: not a proxy; the ENS registry names this address as curvy.name's resolver at the block, and curvy.name is registered past the block's time. The copy 0x1de855c5…6b30, deployed one block earlier by the same owner with the same signer, is not named by curvy.name and has its own row.
- Ruled out: a dead owner: the owner is a key-held account with no code that has sent 13 transactions, and its setSigners call goes through at the block.
- Ruled out: funds at stake: this resolver holds no ETH.
- Ruled out: the full signer set: the deployment added 0x6e8a…d012; signers added later would need logs past the deployment block, and do not change the verdict.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

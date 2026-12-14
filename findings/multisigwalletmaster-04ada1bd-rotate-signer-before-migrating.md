---
id: multisigwalletmaster-04ada1bd-rotate-signer-before-migrating
format: 2
title: 'MultiSigWalletMaster: replace signers before their accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting; a signer with power 1 can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04ada1bd2162d61c57b9165b6b1d241baf2a942c'
  name: MultiSigWalletMaster
  code: verified
  code_url: https://etherscan.io/address/0xba4c0cd19e7a63fafc02151a93a61b744ba6353b#code
  proxy_of: '0xba4c0cd19e7a63fafc02151a93a61b744ba6353b'
  copies: 8
  family: eb1e02535859031f34b7d45561aa9ac1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace each signer with setSigner before that signer's account takes real code, or its signatures stop
  counting.
evidence_level: source
checks:
- id: code-here
  code: '0x04ada1bd2162d61c57b9165b6b1d241baf2a942c'
  is: contract
  bytes: 45
  says: the address is a 45-byte EIP-1167 clone
  for:
  - notes
- id: target-in-code
  bytecode: '0x04ada1bd2162d61c57b9165b6b1d241baf2a942c'
  has: ba4c0cd19e7a63fafc02151a93a61b744ba6353b
  says: the clone delegates to the wallet implementation read here
  for:
  - notes
- id: verify-body
  source: '0xba4c0cd19e7a63fafc02151a93a61b744ba6353b'
  file: project/contracts/multisig/MultiSigWallet.sol
  lines:
  - 152
  - 154
  has: function verifySignatures(bytes32 transactionHash, uint8[] calldata v, bytes32[] calldata r, bytes32[] calldata
    s)
  says: verifySignatures is defined here
  for:
  - what
- id: recover
  source: '0xba4c0cd19e7a63fafc02151a93a61b744ba6353b'
  file: project/contracts/multisig/MultiSigWallet.sol
  line: 159
  has: address signer = ecrecover(transactionHash, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: lookup
  source: '0xba4c0cd19e7a63fafc02151a93a61b744ba6353b'
  file: project/contracts/multisig/MultiSigWallet.sol
  line: 160
  has: uint8 signaturesNeeded = signers(signer);
  says: the recovered address is looked up in the wallet's signer table
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xba4c0cd19e7a63fafc02151a93a61b744ba6353b'
  file: project/contracts/multisig/MultiSigWallet.sol
  line: 197
  has: function setSigner(address signer, uint8 signaturesNeeded) external authorized {
  says: a signer can be replaced
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authorized
  source: '0xba4c0cd19e7a63fafc02151a93a61b744ba6353b'
  file: project/contracts/multisig/MultiSigWallet.sol
  lines:
  - 218
  - 220
  has: if (signers(msg.sender) != 1) revert Multisig_UnauthorizedSender(msg.sender);
  says: setSigner needs a caller with power 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signers
  call: '0x04ada1bd2162d61c57b9165b6b1d241baf2a942c'
  fn: signerCount()(uint256)
  is: '4'
  says: four signers are set at this block
  for:
  - what
- id: no-1271
  bytecode: '0xba4c0cd19e7a63fafc02151a93a61b744ba6353b'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xba4c0cd19e7a63fafc02151a93a61b744ba6353b'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-04ada1bd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: it names a contract that does not exist — the verified source has MultiSigWalletMaster
    (MultiSigWalletMaster.sol line 10) and a separate MultichainWallet (MultichainWallet.sol line 9), and the card''s
    own Contract line says MultiSigWalletMaster; the title should say MultiSigWalletMaster.; justification (and
    what-2): ''A signer with code stops counting'' is false here — the power-1 signer 0x4651e7d5... holds an EIP-7702
    delegation at the block and still counts; it should say ''real code'' and s (the card was edited after this
    answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MultiSigWalletMaster (clone 0x04ada1bd to 0xba4c0cd1): verifySignatures (MultiSigWallet.sol line
    152) recovers each signature with ecrecover (line 159) and reads the signer''s power (line 160); setSigner (line
    197) writes it and is gated by authorized (lines 218-220: the caller must have power 1). PQ-17, INFORMATIONAL:
    a signer whose account takes real code stops counting, and a power-1 signer can replace it. The refuter objected
    that the title named a contract that does not exist (now MultiSigWalletMaster), that ''code'' should say ''real
    code'' (a delegated signer still counts), and that impact is liveness with $0 held; all three are fixed.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "a7394b6084d11cc82133bb2c6d8896cf7427aa15371c3c5cd4a6098b61f3461a"
related: []
---

## What happens

The wallet verifies a transaction's signatures with ecrecover against its stored signers. A signer whose account takes real code stops counting; a signer with power 1 can replace it with setSigner. Four signers are set at this block.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xba4c0cd19e7a63fafc02151a93a61b744ba6353b#code) recovers each signer with ecrecover and looks it up in the wallet's signer table.
- [setSigner](https://etherscan.io/address/0xba4c0cd19e7a63fafc02151a93a61b744ba6353b#code) replaces a signer and needs only a caller with power 1.

## Reviewer notes

### Mechanism

verifySignatures (MultiSigWallet.sol line 152) recovers each signature with ecrecover (line 159) and reads the signer's stored power (line 160), reverting when it is zero or exceeds the number of signatures. setSigner (line 197) writes power[signer] and is gated by authorized (lines 218-220: the caller must have power 1). The wallet has four signers at this block.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas; the scan records no constant gas.
- Ruled out: A stored signer compared with the recovered address: yes, and that is the signed path this card is about.
- Ruled out: A signature another party holds and the contract checks later: execute verifies the signatures in the same call.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: A dead setter: setSigner is callable by any signer with power 1, and four signers are set at this block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

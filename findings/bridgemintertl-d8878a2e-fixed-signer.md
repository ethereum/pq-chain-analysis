---
id: bridgemintertl-d8878a2e-fixed-signer
format: 2
title: GREEN bridge mints stop if a signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Both signer keys are set at deployment; if one moves to real code the mints stop until a new minter
  replaces this one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  name: BridgeMinterTL
  code: verified
  code_url: https://etherscan.io/address/0xd8878a2ec434d1661940d4b2591b03cbef486ca8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x90cf5721a285e71425752b86df434aafe7b259a5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Keep both signer accounts free of real code, or deploy a new minter with new keys and move GREEN ownership
  to it first.
evidence_level: source
checks:
- id: recover
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  line: 134
  has: return signer == recoverSigner(messageHash, signedMessage);
  says: the stored signer is compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  line: 175
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is ecrecover
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  lines:
  - 38
  - 39
  has: approver = _approver;
  says: the constructor assigns the approver, and the notary on the next line
  for:
  - evidence-2
  - justification
  - what
- id: approver-slot
  storage: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  slot: '0x2'
  is: '0x00000000000000000000000004c55def257624e45ace4520b00cc543ba655dbe'
  says: slot of approver holds an address
  for:
  - what
- id: notary-slot
  storage: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  slot: '0x1'
  is: '0x00000000000000000000000038e21a32ee83e0d56895a08b12e597e3c656eb10'
  says: slot of notary holds an address
  for:
  - what
- id: signer-code-a
  code: '0x04c55def257624e45ace4520b00cc543ba655dbe'
  is: empty
  says: the approver has no code today
  for:
  - what
- id: signer-code-n
  code: '0x38e21a32ee83e0d56895a08b12e597e3c656eb10'
  is: empty
  says: the notary has no code today
  for:
  - what
- id: no-1271
  bytecode: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-2
- id: handoff
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  lines:
  - 76
  - 79
  has: function initiateTransferTokenOwnership(address _newOwner) public onlyOwner
  says: the owner can start moving token ownership
  for:
  - action
  - justification
  - what
- id: complete
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  lines:
  - 82
  - 85
  has: tokenAddress.transferOwnership(erc20PendingOwner);
  says: the owner completes it after 48 hours
  for:
  - action
- id: token-owner
  call: '0xb2089a7069861c8d90c8da3aacab8e9188c0c531'
  fn: owner()(address)
  is: '0xd8878a2eC434D1661940d4B2591b03cbEF486ca8'
  says: this bridge owns the GREEN token
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8878a2e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge() (BridgeMinterTL.sol:96-125) needs approver and notary ecrecover signatures (134,175); keys set only in ctor (38-39), no ERC-1271, no pause or owner mint."
  claims: "83157d98670e659d3d91f111758230a57e625511bb6a7e61b8a91f7564c568ae"
related: []
---

## What happens

This bridge mints GREEN only when two stored keys sign the mint with ECDSA. The constructor sets both keys. A key whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can move GREEN to a new minter.

## Evidence

- [checkEncoding](https://etherscan.io/address/0xd8878a2ec434d1661940d4b2591b03cbef486ca8#code) compares the recovered address with the stored signer.
- [The constructor](https://etherscan.io/address/0xd8878a2ec434d1661940d4b2591b03cbef486ca8#code) stores both signers; the bytecode holds no ERC-1271 selector.

## Reviewer notes

### Mechanism

bridge (lines 96-125) calls checkEncoding for the approver and the notary; checkEncoding (128-135) returns signer == recoverSigner(...), which ends in ecrecover (line 175). Both keys are assigned only in the constructor (lines 38-39); the whole verified source has no other write. No ERC-1271 call exists, so a signer with real code is refused. The owner (a Safe) can call initiateTransferTokenOwnership and, after 48 hours, completeTransferTokenOwnership; the token's owner is this contract, so a new minter with new keys is the way to replace a key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the keys: none in the verified source (182 lines, read whole).
- Ruled out: an ERC-1271 path: no call and no selector 1626ba7e in the bytecode.
- Ruled out: idle contract: 36 calls in the 90 days to the block per the study's table; not cited as a check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

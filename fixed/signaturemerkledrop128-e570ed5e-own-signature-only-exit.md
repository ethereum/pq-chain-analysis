---
id: signaturemerkledrop128-e570ed5e-own-signature-only-exit
format: 2
title: 1inch airdrop accounts must claim before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an account in the drop moves to real code; the owner can still send that allocation out
  by hand.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe570ed5e3efff7bd706a8057b4dc37a3f0db6798'
  name: SignatureMerkleDrop128
  code: verified
  code_url: https://etherscan.io/address/0xe570ed5e3efff7bd706a8057b4dc37a3f0db6798#code
  copies: 7
  family: c4830906b572de8b3f8722e3201f4d6e
  upgradeable: 'no'
  admin: '0x0bd61d605c64a857c3d94779aef7ca295702b3a2'
value:
  usd: 242
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Claim any open allocation before moving the listed account to real code; the owner can send a stranded allocation
  with rescueFunds.
evidence_level: source
checks:
- id: recover
  source: '0xe570ed5e3efff7bd706a8057b4dc37a3f0db6798'
  file: contracts/SignatureMerkleDrop128.sol
  lines:
  - 37
  - 38
  has: address account = ECDSA.recover(signedHash, signature);
  says: claim recovers the account from an ECDSA signature over the receiver
  for:
  - action
  - evidence-1
  - justification
  - what
- id: leaf
  source: '0xe570ed5e3efff7bd706a8057b4dc37a3f0db6798'
  file: contracts/SignatureMerkleDrop128.sol
  lines:
  - 40
  - 42
  has: bytes16 node = bytes16(keccak256(abi.encodePacked(account, amount)));
  says: the recovered account and amount must be a leaf of the Merkle tree
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: transfer
  source: '0xe570ed5e3efff7bd706a8057b4dc37a3f0db6798'
  file: contracts/SignatureMerkleDrop128.sol
  line: 44
  has: IERC20(token).safeTransfer(receiver, amount);
  says: the allocation goes to the receiver the account signed for
  for:
  - what
  - whose
- id: token
  call: '0xe570ed5e3efff7bd706a8057b4dc37a3f0db6798'
  fn: token()(address)
  is: '0x111111111117dc0aa78b770fa6a738034120c302'
  says: the dropped token is 1INCH
  for:
  - what
- id: bal
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe570ed5e3efff7bd706a8057b4dc37a3f0db6798'
  is: 3533000000000000000000
  says: 3,533 1INCH held at the block
  for:
  - whose
- id: rescue-owner
  call: '0xe570ed5e3efff7bd706a8057b4dc37a3f0db6798'
  fn: rescueFunds(address,uint256)()
  args:
  - '0x111111111117dc0aa78b770fa6a738034120c302'
  - '3533000000000000000000'
  from: '0x0bd61d605c64a857c3d94779aef7ca295702b3a2'
  is: ''
  says: the owner can withdraw all the tokens
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rescue-other
  call: '0xe570ed5e3efff7bd706a8057b4dc37a3f0db6798'
  fn: rescueFunds(address,uint256)()
  args:
  - '0x111111111117dc0aa78b770fa6a738034120c302'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-e570ed5e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SignatureMerkleDrop128: claim recovers the claimant''s ECDSA signature (no ERC-1271, no direct
    path), but the live owner''s rescueFunds can move the 1INCH and deliver a stranded allocation by hand: liveness.
    Re-rated MEDIUM to INFORMATIONAL, PQ-16. Refuter agreed.'
related: []
---

## What happens

This 1inch airdrop pays a 1INCH allocation to whichever receiver the listed account signs for with ECDSA. An account that moves to real code can no longer claim; an EIP-7702 delegation keeps working. The owner can still withdraw the tokens.

## Evidence

- [claim](https://etherscan.io/address/0xe570ed5e3efff7bd706a8057b4dc37a3f0db6798#code) recovers the account from the signature and checks it in the Merkle tree; rescueFunds is owner-only.

## Reviewer notes

### Mechanism

claim (lines 36-46) recovers account from an ECDSA signature over the receiver, hashes (account, amount) into a leaf, verifies the proof against the immutable root, marks the index claimed and transfers amount of the immutable token to the receiver. The account itself has no direct claim: anyone may call claim, but only a signature that recovers the listed account passes. rescueFunds (lines 112-118) lets the owner (an EOA at the block) withdraw any amount of any token, so the operator can deliver a stranded allocation. The contract holds 3,533 1INCH and no ETH at the block; nothing called it in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path: claim calls ECDSA.recover directly, not recoverOrIsValidSignature (line 38).
- Ruled out: a direct claim by the account: claim takes only the recovered address (lines 36-41).
- Ruled out: a fixed gas amount: the recovery forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

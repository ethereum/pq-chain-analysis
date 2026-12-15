---
id: signaturemerkledrop128-e4500717-own-signature-only-exit
format: 2
title: 1INCH airdrop accounts must claim before taking real code
status: confirmed
severity: INFORMATIONAL
justification: A listed account that moves to real code before claiming loses its claim; the contract is empty now.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe45007175249c645f28a8fff3eaeeceaada550cf'
  name: SignatureMerkleDrop128
  code: verified
  code_url: https://etherscan.io/address/0xe45007175249c645f28a8fff3eaeeceaada550cf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9f8102b1bb05785bad2874f2c7b1aaea4c6d976a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Claim any open allocation before moving the listed account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe45007175249c645f28a8fff3eaeeceaada550cf'
  file: contracts/SignatureMerkleDrop128.sol
  lines:
  - 36
  - 37
  has: address account = ECDSA.recover(signedHash, signature);
  says: claim recovers the account from an ECDSA signature over the receiver
  for:
  - action
  - evidence-1
  - justification
  - what
- id: leaf
  source: '0xe45007175249c645f28a8fff3eaeeceaada550cf'
  file: contracts/SignatureMerkleDrop128.sol
  lines:
  - 39
  - 41
  has: bytes16 node = bytes16(keccak256(abi.encodePacked(account, amount)));
  says: the recovered account and amount must be a leaf of the Merkle tree
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xe45007175249c645f28a8fff3eaeeceaada550cf'
  file: contracts/SignatureMerkleDrop128.sol
  line: 43
  has: IERC20(token).safeTransfer(receiver, amount);
  says: the allocation is paid from the contract's own balance to the receiver the account signed for
  for:
  - what
- id: token
  call: '0xe45007175249c645f28a8fff3eaeeceaada550cf'
  fn: token()(address)
  is: '0x111111111117dc0aa78b770fa6a738034120c302'
  says: the dropped token is 1INCH
  for:
  - what
- id: bal
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe45007175249c645f28a8fff3eaeeceaada550cf'
  is: 0
  says: the contract holds no 1INCH at the block
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe45007175249c645f28a8fff3eaeeceaada550cf'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - justification
  - what
- id: rescue-src
  source: '0xe45007175249c645f28a8fff3eaeeceaada550cf'
  file: contracts/SignatureMerkleDrop128.sol
  lines:
  - 107
  - 112
  has: function rescueFunds(address token_, uint256 amount) external onlyOwner {
  says: the owner can send out any amount of ETH or any token
  for:
  - evidence-1
- id: rescue-owner
  call: '0xe45007175249c645f28a8fff3eaeeceaada550cf'
  fn: rescueFunds(address,uint256)()
  args:
  - '0x111111111117dc0aa78b770fa6a738034120c302'
  - '0'
  from: '0x9f8102b1bb05785bad2874f2c7b1aaea4c6d976a'
  is: ''
  says: the owner at the block can call rescueFunds
  for:
  - notes
- id: rescue-other
  call: '0xe45007175249c645f28a8fff3eaeeceaada550cf'
  fn: rescueFunds(address,uint256)()
  args:
  - '0x111111111117dc0aa78b770fa6a738034120c302'
  - '0'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e4500717, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: rescueFunds sends only to the owner (msg.sender), and neither the contract nor the owner
    Safe holds any 1INCH, so the owner cannot ''send a stranded allocation with rescueFunds''; the action should
    only say to claim before moving the listed account to real code; justification: ''the owner can still send that
    allocation by hand'' is not backed by this contract (rescueFunds pays only the owner, and nothing is held);
    it should say the account loses its claim, and the contract is empty now (the card was edited after this answer)'
- who: reader-115, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SignatureMerkleDrop128 (1INCH airdrop): a listed account claims its allocation only with its own
    ECDSA signature for the receiver; the contract stores no signer. Moved to own-signature-only-exit (PQ-16), INFORMATIONAL:
    a listed account that moves to real code before claiming loses its claim. Dormant at the block: it holds no
    1INCH and no ETH. Correction from the refuter: rescueFunds pays only the owner and nothing is held, so the action
    and justification no longer say the owner can send a stranded allocation.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (lines 35-45) pays only to a signature recovering the listed account, no ERC-1271 or direct path; rescueFunds owner-only; 0 1INCH/0 ETH and the Safe 4/3/nonce 36 read on node"
  claims: "a3b6be65b9e5adb97f4680d00ef9b381012150b1973f150ce35aa4661935879f"
related: []
---

## What happens

This airdrop pays a 1INCH allocation to the receiver a listed account signs for with ECDSA. An account that moves to real code can no longer claim; an EIP-7702 delegation keeps working. It holds no 1INCH and no ETH, so claims fail until someone refills it.

## Evidence

- [claim](https://etherscan.io/address/0xe45007175249c645f28a8fff3eaeeceaada550cf#code) recovers the account from the signature and checks it in the Merkle tree; rescueFunds is owner-only.

## Reviewer notes

### Mechanism

claim (lines 35-45) recovers account from an ECDSA signature over the receiver (line 37), hashes (account, amount) into a leaf (line 39), verifies the proof against the immutable root and requires it valid (lines 40-41), marks the index claimed and transfers amount of the immutable token, 1INCH, to the receiver (line 43). Anyone may call claim, but only a signature that recovers the listed account passes; the account has no direct claim. rescueFunds (lines 107-113) lets the owner withdraw any amount of ETH or any token. The owner at the block is a Safe with 4 owners, threshold 3 and nonce 36. The contract holds 0 1INCH and 0 ETH at the block, so any claim of a non-zero amount fails on the transfer until tokens are sent back to it; anyone can send them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an account with code: claim calls ECDSA.recover directly (line 37), with no isValidSignature call.
- Ruled out: a direct claim by the account: the leaf is built only from the recovered address (lines 37-39).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, which forwards all gas to the precompile.
- Ruled out: a stored, replaceable signer (the row's old root issue): no signer is stored; the recovered address is the claimant named in the Merkle tree, so this is the claimant's own-signature exit.
- Ruled out: another copy of this code: the dossier lists none; a filed card on 0xe570ed5e3efff7bd706a8057b4dc37a3f0db6798 runs a different build of the same contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

---
id: votingescrow-88885ea4-signed-shortcut-lost
format: 2
title: veNFT owners lose signed vote delegation if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed route is lost if an owner's account takes real code; delegate still works by direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  name: VotingEscrow
  code: verified
  code_url: https://etherscan.io/address/0x88885ea48b68caeebfff4ee6c01b38af8fa62f71#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving the veNFT owner's account to real code, delegate its votes by calling delegate, not delegateBySig.
evidence_level: source
checks:
- id: ecdsa
  source: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  file: contracts/VotingEscrow.sol
  line: 1232
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  file: contracts/VotingEscrow.sol
  line: 1233
  has: if (!_isApprovedOrOwner(signatory, delegator)) revert NotApprovedOrOwner();
  says: the recovered signer must own or be approved for the veNFT
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  file: contracts/VotingEscrow.sol
  line: 1234
  has: if (signatory == address(0)) revert InvalidSignature();
  says: a signature that recovers nothing is refused
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 call for a signer with code
  for:
  - what
- id: direct
  source: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  file: contracts/VotingEscrow.sol
  lines:
  - 1202
  - 1204
  has: if (!_isApprovedOrOwner(_msgSender(), delegator)) revert NotApprovedOrOwner(); return _delegate(delegator,
    delegatee);
  says: delegate does the same delegation for the owner or an approved caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: directcall
  call: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  data: '0xd9a3495200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x888888b9160dc86bb7e40460f7c5dbacece50210'
  is: 0x
  says: the owner's direct delegate(1, 0) call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notowner
  call: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  data: '0xd9a3495200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xe433766c'
  says: the same call from another address reverts NotApprovedOrOwner
  for:
  - notes
- id: badsig
  call: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  fn: delegateBySig(uint256,uint256,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - 1
  - 0
  - 0
  - 9999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0x8baa579f'
  says: delegateBySig with a signature that recovers nothing reverts InvalidSignature
  for:
  - what
- id: tokenid
  call: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  fn: tokenId()(uint256)
  is: '1'
  says: only one veNFT id has been minted
  for:
  - what
- id: owner1
  call: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x888888b9160dc86bb7e40460f7c5dbacece50210'
  says: the owner of veNFT 1 at the block
  for:
  - action
  - what
- id: team
  call: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  fn: team()(address)
  is: '0x888888b9160dc86bb7e40460f7c5dbacece50210'
  says: the contract's team account is that owner
  for:
  - action
  - what
- id: ownercode
  code: '0x888888b9160dc86bb7e40460f7c5dbacece50210'
  is: empty
  says: the owner's account has no code
  for:
  - what
- id: locked
  call: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  fn: locked(uint256)(int128,uint256,bool)
  args:
  - 1
  is:
  - '100000000000000000000000000'
  - '0'
  - true
  says: veNFT 1 is a permanent lock
  for:
  - what
- id: permguard
  source: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  file: contracts/VotingEscrow.sol
  line: 1187
  has: if (!delegateLocked.isPermanent) revert NotPermanentLock();
  says: only a permanent lock can delegate
  for:
  - what
- id: manager
  source: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  file: contracts/VotingEscrow.sol
  lines:
  - 232
  - 236
  has: allowedManager = _allowedManager;
  says: setAllowedManager stores a caller role, not a signing key
  for:
  - notes
- id: mgrcaller
  source: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  file: contracts/VotingEscrow.sol
  line: 129
  has: if (sender != allowedManager && sender != IVoter(voter).governor()) revert NotGovernorOrManager();
  says: allowedManager is checked as the caller of createManagedLockFor
  for:
  - notes
- id: wind
  call: '0x888809bfef45df38007b3dffd24e1f5343ecdc7b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  is: '100000000000000000000000000'
  says: the escrow holds the WIND of the one lock
  for:
  - notes
- id: windsym
  call: '0x888809bfef45df38007b3dffd24e1f5343ecdc7b'
  fn: symbol()(string)
  is: WIND
  says: the locked token's symbol is WIND
  for:
  - notes
- id: tok
  call: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  fn: token()(address)
  is: '0x888809bfef45df38007b3dffd24e1f5343ecdc7b'
  says: the token this escrow locks
  for:
  - notes
- id: selfnft
  call: '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  is: '0'
  says: the escrow holds none of its own veNFTs
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x88885ea48b68caeebfff4ee6c01b38af8fa62f71'
  is: '0'
  says: the escrow holds no ETH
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
- who: r-88885ea4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost, PQ-19 INFORMATIONAL: delegateBySig is ECDSA-only against the veNFT
    owner and delegate remains as a direct call; no path recovers against a stored signer. Refuter agrees.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover (VotingEscrow.sol:1232) beside delegate (1202-1204); the owner's delegate(1,0) call succeeds and veNFT 1 is permanent, so the path is live"
  claims: "fb0412d6dd5848ae438970ddec4f38417f3c0b0f94867f49a427b9ec8428f189"
related: []
---

## What happens

A veNFT owner delegates its votes by calling delegate, or by a signature only ECDSA can pass. Live: one veNFT, permanently locked, owned by the team account, which has no code. If the owner's account takes real code, its signatures fail; delegate still works. An EIP-7702 delegation keeps signing.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x88885ea48b68caeebfff4ee6c01b38af8fa62f71#code) recovers the signer with ecrecover and requires it to own or be approved for the veNFT.
- [delegate](https://etherscan.io/address/0x88885ea48b68caeebfff4ee6c01b38af8fa62f71#code) makes the same delegation when the owner or an approved account calls it directly.

## Reviewer notes

### Mechanism

delegateBySig (VotingEscrow.sol 1208-1238) builds the EIP-712 Delegation digest, recovers it with ecrecover (1232), requires the recovered address to own or be approved for the veNFT (1233), rejects the zero address (1234), then checks the nonce and expiry and calls _delegate. delegate (1202-1205) calls the same _delegate when the caller owns or is approved for the veNFT. _delegate requires a permanent lock (1187). At the block tokenId() is 1, ownerOf(1) is the address team() returns, an account without code, and locked(1) is permanent; a call of delegate(1, 0) from that owner succeeds, one from another address reverts NotApprovedOrOwner, and a delegateBySig whose signature recovers nothing reverts InvalidSignature. No pause guards either path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored signer key to rotate: setAllowedManager (232-238) sets the account allowed to create managed locks as the caller; no signature is compared with it, so the old key-rotation reading does not apply.
- Ruled out: an ERC-1271 path for an owner with real code: isValidSignature(bytes32,bytes) is absent from the runtime code.
- Ruled out: a failure with nobody migrating: ecrecover is called by Solidity with all remaining gas (1232).
- Ruled out: holdings: the address holds 100,000,000 WIND, the amount of the one permanent lock, none of its own veNFTs and no ETH; its value is not priced, so whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

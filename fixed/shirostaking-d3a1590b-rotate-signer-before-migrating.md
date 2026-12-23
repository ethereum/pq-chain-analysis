---
id: shirostaking-d3a1590b-rotate-signer-before-migrating
format: 2
title: 'ShiroStaking: replace an owner before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner's account takes real code; any one owner can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  name: ShiroStaking
  code: verified
  code_url: https://etherscan.io/address/0xd3a1590befd435d41ae471ce03b0860a522f1fee#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new owner with addOwner and remove the old one before an owner's account moves to real code.
evidence_level: source
checks:
- id: claim-sig
  source: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  file: contracts/DApp.sol
  line: 261
  has: require(verifySignature(hash, signature), "Invalid signature");
  says: claimRewards requires the signature to pass verifySignature
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  file: contracts/DApp.sol
  line: 288
  has: address signer = ethSignedHash.recover(signature);
  says: verifySignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  file: contracts/DApp.sol
  line: 289
  has: return isOwner[signer];
  says: the recovered address must be an owner
  for:
  - evidence-1
  - justification
  - what
- id: oz-zero
  source: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature, on which recover reverts
  for:
  - what
- id: pay-shiro
  source: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  file: contracts/DApp.sol
  line: 270
  has: shiroToken.safeTransfer(msg.sender, claimableShiro);
  says: a claim pays SHIRO from the contract's balance
  for:
  - what
- id: pay-shib
  source: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  file: contracts/DApp.sol
  line: 272
  has: shibToken.safeTransfer(msg.sender, shibRewards);
  says: a claim pays SHIB from the contract's balance
  for:
  - what
- id: no-1271
  bytecode: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: addowner
  source: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  file: contracts/DApp.sol
  lines:
  - 156
  - 163
  has: isOwner[newOwner] = true;
  says: addOwner adds an owner
  for:
  - action
  - evidence-2
  - justification
- id: removeowner
  source: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  file: contracts/DApp.sol
  lines:
  - 165
  - 183
  has: isOwner[ownerToRemove] = false;
  says: removeOwner removes an owner
  for:
  - action
  - evidence-2
  - justification
- id: onlyself
  source: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  file: contracts/DApp.sol
  line: 69
  has: require(msg.sender == address(this), "Only multisig execution");
  says: addOwner and removeOwner run only as the contract's call to itself
  for:
  - action
  - evidence-2
  - justification
- id: approve
  source: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  file: contracts/DApp.sol
  lines:
  - 125
  - 127
  has: executeTransaction(_txId);
  says: approveTransaction executes a proposal once it has the required approvals
  for:
  - action
  - evidence-2
  - justification
- id: exec
  source: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  file: contracts/DApp.sol
  line: 150
  has: (bool success, ) = address(this).call(data);
  says: execution is a call from the contract to itself
  for:
  - action
  - evidence-2
  - justification
- id: required
  call: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  fn: requiredApprovals()(uint256)
  is: '1'
  says: one approval is required
  for:
  - action
  - evidence-2
  - justification
- id: owners
  call: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  fn: getOwners()(address[])
  is:
  - '0x7095e1BD28d61Cc7995f9552532203095611f3bf'
  - '0xb63Aa8A9e80558eEdd48AF8CeB1aa5443500e888'
  - '0xa0e65C033F20124aE0734180F03Fa8FF7Db59e80'
  says: the owners are 0x7095e1bd, 0xb63aa8a9 and 0xa0e65c03
  for:
  - action
  - justification
  - what
- id: owners-end
  call: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  fn: owners(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth owner
  for:
  - what
- id: zero-owner
  call: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  fn: isOwner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 'false'
  says: the zero address is not an owner
  for:
  - notes
- id: o1-code
  code: '0x7095e1bd28d61cc7995f9552532203095611f3bf'
  is: empty
  says: owner 0x7095e1bd has no code
  for:
  - action
  - justification
- id: o2-code
  code: '0xb63aa8a9e80558eedd48af8ceb1aa5443500e888'
  is: empty
  says: owner 0xb63aa8a9 has no code
  for:
  - action
- id: o3-code
  code: '0xa0e65c033f20124ae0734180f03fa8ff7db59e80'
  is: empty
  says: owner 0xa0e65c03 has no code
  for:
  - action
- id: o1-nonce
  nonce: '0x7095e1bd28d61cc7995f9552532203095611f3bf'
  is: 31
  says: owner 0x7095e1bd has sent 31 transactions
  for:
  - action
  - justification
- id: o2-nonce
  nonce: '0xb63aa8a9e80558eedd48af8ceb1aa5443500e888'
  is: 2
  says: owner 0xb63aa8a9 has sent 2 transactions
  for:
  - action
- id: o3-nonce
  nonce: '0xa0e65c033f20124ae0734180f03fa8ff7db59e80'
  is: 86
  says: owner 0xa0e65c03 has sent 86 transactions
  for:
  - action
- id: shiro
  call: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  fn: shiroToken()(address)
  is: '0xb0AC2b5a73da0e67A8e5489Ba922B3f8d582e058'
  says: the reward token is 0xb0ac2b5a
  for:
  - what
- id: shib
  call: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  fn: shibToken()(address)
  is: '0x95aD61b0a150d79219dCF64E1E6Cc01f0B64C4cE'
  says: the second reward token is SHIB 0x95ad61b0
  for:
  - what
- id: shiro-bal
  call: '0xb0ac2b5a73da0e67a8e5489ba922b3f8d582e058'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  is: '0'
  says: the contract holds no SHIRO
  for:
  - what
- id: shib-bal
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  is: '0'
  says: the contract holds no SHIB
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: stakers
  call: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  fn: activeStakers()(uint256)
  is: '0'
  says: nobody has a stake
  for:
  - notes
- id: dep-before
  code: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  is: empty
  at: 22098295
  says: no code at block 22,098,295
  for:
  - notes
- id: dep-at
  code: '0xd3a1590befd435d41ae471ce03b0860a522f1fee'
  is: contract
  at: 22098296
  says: the contract exists from block 22,098,296
  for:
  - notes
- id: later-before
  code: '0x07d37c81a968a3c66935d34159672a969475c5f6'
  is: empty
  at: 22191146
  says: the other ShiroStaking has no code at block 22,191,146
  for:
  - notes
- id: later-at
  code: '0x07d37c81a968a3c66935d34159672a969475c5f6'
  is: contract
  at: 22191147
  says: the other ShiroStaking exists from block 22,191,147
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
- who: r-d3a1590b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ShiroStaking 0xd3a1590b (verified, not upgradeable, deployed at block 22,098,296). claimRewards
    uses OZ ECDSA.recover to get the signer of keccak(msg.sender, shiroRewards, shibRewards) and pays only when
    isOwner[signer] is true. It has no ERC-1271 path (neither selector is in the code), and a zero recovery reverts.
    Owners change through addOwner/removeOwner, which run only as the contract calling itself through its own multisig.
    requiredApprovals is 1, and the three owners (0x7095e1bd, 0xb63aa8a9, 0xa0e65c03) are accounts without code
    that have sent transactions. Dormant at block 26,438,999: it holds 0 SHIRO, 0 SHIB and 0 ETH and has 0 active
    stakers. A stake or a SHIRO transfer makes claims pay again. A later ShiroStaking, 0x07d37c81 (block 22,191,147),
    has its own card. Rated INFORMATIONAL as a migration notice (PQ-17, rotate-signer-before-migrating). The refuter
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: DApp.sol and pinned checks confirm owner-only ECDSA rewards, one-approval signer rotation, and an unfunded but restartable claim path; no duplicate is listed."
  claims: "f22193960a41eb7e8fba4c748f77224758222060954a696657c50bf70fe6fb44"
related: []
---

## What happens

ShiroStaking pays SHIRO and SHIB rewards on a claim that one of its three owners signed with ECDSA. An owner whose account takes real code can no longer sign claims; an EIP-7702 delegation keeps working. It holds no SHIRO, SHIB or ETH, so no claim pays today.

## Evidence

- [claimRewards](https://etherscan.io/address/0xd3a1590befd435d41ae471ce03b0860a522f1fee#code) recovers the signature with ECDSA and pays only if the address is an owner; it never asks that account.
- [addOwner and removeOwner](https://etherscan.io/address/0xd3a1590befd435d41ae471ce03b0860a522f1fee#code) run when owners approve a proposal; one approval is required today.

## Reviewer notes

### Mechanism

claimRewards (lines 250-281) requires the hash to be keccak256(abi.encode(msg.sender, shiroRewards, shibRewards)) and verifySignature (lines 283-290) to pass, then pays the SHIRO above what the caller already claimed and the full SHIB amount. verifySignature recovers the eth-signed hash with OpenZeppelin ECDSA.recover (line 288), which reverts on a zero recovery, and returns isOwner[signer] (line 289). Under EIP-8151 an owner whose account has real code recovers nothing, so its signatures revert; an EIP-7702 delegated account still recovers. Owners change through the contract's own multisig: proposeTransaction stores calldata, approveTransaction counts approvals and at requiredApprovals executes the calldata as a call to itself (lines 113-154); addOwner and removeOwner accept only that self-call (lines 68-71, 156-183). requiredApprovals is 1 and the three owners are accounts without code (o1-code, o2-code, o3-code) that have sent 31, 2 and 86 transactions (o1-nonce, o2-nonce, o3-nonce), so any one of them can add a new owner. At block 26,438,999 the contract holds 0 SHIRO, 0 SHIB and 0 ETH and has 0 active stakers, so a valid claim fails at the token transfer; a transfer of SHIRO to the contract, or a stake, makes the path pay again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy), and verifySignature has no such branch (lines 283-290).
- Ruled out: a direct path for the same act: the owners' multisig can call only this contract's own functions (line 150), and none of them pays rewards; stake and unstake need no signature and pay no rewards (lines 209-248).
- Ruled out: a path closed for good: the claim stops only for lack of tokens, and staking or any SHIRO transfer refills it (stake, lines 209-212).
- Ruled out: a later copy: another ShiroStaking runs at 0x07d37c81, deployed in block 22,191,147, after this one in block 22,098,296; it has its own card (dep-before, dep-at, later-before, later-at).
- Ruled out: a zero recovery counting as an owner: ECDSA.recover reverts on it, and isOwner(0) is false (oz-zero, zero-owner).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

---
id: v4utilsrouter-cb3d2a42-signed-shortcut-lost
format: 2
title: Uniswap v4 automation orders stop for owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a position owner moves its account to real code; nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb3d2a42022741b06f9b38459e3dd1ee9a64d129'
  name: V4UtilsRouter
  code: verified
  code_url: https://etherscan.io/address/0xcb3d2a42022741b06f9b38459e3dd1ee9a64d129#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2990
impact: liveness
action: Tell automation users that their signed orders stop if their account takes real code; they keep managing
  positions directly.
evidence_level: executed
checks:
- id: auto
  source: '0xcb3d2a42022741b06f9b38459e3dd1ee9a64d129'
  file: src/V4UtilsRouter.sol
  lines:
  - 119
  - 122
  has: _validateOrder(abiEncodedUserOrder, orderSignature, positionOwner);
  says: executeAutomation, operator-only, validates the order against the position NFT's owner before pulling the
    NFT
  for:
  - evidence-1
  - what
- id: validate
  source: '0xcb3d2a42022741b06f9b38459e3dd1ee9a64d129'
  file: src/V4UtilsRouter.sol
  lines:
  - 172
  - 173
  has: require(userAddress == actor);
  says: the recovered signer must equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xcb3d2a42022741b06f9b38459e3dd1ee9a64d129'
  file: src/base/EIP712.sol
  line: 21
  has: return ECDSA.recover(digest, signature);
  says: the order is recovered with ECDSA only
  for:
  - justification
  - what
- id: execute
  source: '0xcb3d2a42022741b06f9b38459e3dd1ee9a64d129'
  file: src/V4UtilsRouter.sol
  lines:
  - 90
  - 102
  has: _delegateCall(implementation, data, posm, selector);
  says: execute() takes no signature and no role and delegates to the same V4Utils implementation
  for:
  - action
  - justification
  - what
- id: receive
  source: '0xcb3d2a42022741b06f9b38459e3dd1ee9a64d129'
  file: src/V4UtilsRouter.sol
  lines:
  - 138
  - 145
  has: implementation.delegatecall(callData);
  says: any NFT transfer to the router, including one the owner sends itself, reaches the same implementation
  for:
  - action
  - what
- id: tx
  tx: '0x6d61b67d43057281e1dbeb8d5f32663a1a553a57e3c0177443ff8f2af6b93941'
  to: '0xcb3d2a42022741b06f9b38459e3dd1ee9a64d129'
  ok: true
  says: a real executeAutomation transaction to this router succeeded
  for:
  - evidence-2
- id: replay-code
  replay: '0x6d61b67d43057281e1dbeb8d5f32663a1a553a57e3c0177443ff8f2af6b93941'
  run: eip8151_signer_code
  ok: false
  says: with real code at the owner the order reverts under EIP-8151
  for:
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0x6d61b67d43057281e1dbeb8d5f32663a1a553a57e3c0177443ff8f2af6b93941'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the owner the order still succeeds
  for:
  - evidence-2
  - justification
  - what
- id: owner-before
  call: '0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e'
  fn: ownerOf(uint256)(address)
  args:
  - '487600'
  is: '0x9c718bdd8ad54ed7301491e729f75c404342b336'
  at: 26399586
  says: the position the order acted on belongs to the user who signed it
  for:
  - whose
- id: signer-eoa
  code: '0x9c718bdd8ad54ed7301491e729f75c404342b336'
  is: empty
  says: the signing owner is a plain account at the block
  for:
  - whose
- id: paused
  call: '0xcb3d2a42022741b06f9b38459e3dd1ee9a64d129'
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block
  for:
  - notes
- id: operator
  call: '0xcb3d2a42022741b06f9b38459e3dd1ee9a64d129'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97f3b70d16a4958ceb12eca234140cb4138d248ff7c06f9865d3f3fd2892dbe0'
  - '0x4b82847c82087ea19418bed079966810f64f39f4'
  is: true
  says: the operator of the replayed transaction still holds the automation role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb3d2a42, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xcb3d2a42 is a V4UtilsRouter (verified): executeAutomation acts on a Uniswap v4 position only
    on its owner''s ECDSA-signed order, with no ERC-1271 path in the router or its V4Utils implementation, so an
    owner whose account takes real code loses automation; execute() and the position manager stay open without a
    signature. Replays pass under EIP-8151 alone and with a delegation. PQ-19, INFORMATIONAL (re-rated from LOW).
    Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checks confirm ECDSA-only recovery with no ERC-1271 branch (EIP712.sol:21) and direct paths via execute()/owner self-transfer to the same implementation; replay checks stand as stated"
  claims: "105b4f4f8f76345dd44eed3e17aee7bedcc36de5ca692c14370da9584aa16a58"
related: []
---

## What happens

This router lets an automation operator act on a Uniswap v4 position only with an order the position's owner signed with ECDSA. An owner whose account takes real code can no longer sign orders; an EIP-7702 delegation keeps working, and the owner can still act on its position without a signature.

## Evidence

- [executeAutomation](https://etherscan.io/address/0xcb3d2a42022741b06f9b38459e3dd1ee9a64d129#code) requires the recovered signer to equal the position NFT's owner.
- A [real automation order](https://etherscan.io/tx/0x6d61b67d43057281e1dbeb8d5f32663a1a553a57e3c0177443ff8f2af6b93941) reverts when replayed with real code at the owner, and succeeds with a delegation.

## Reviewer notes

### Mechanism

executeAutomation (V4UtilsRouter.sol lines 113-123) is open to AUTOMATION_OPERATOR_ROLE only. It reads ownerOf(tokenId) on the position manager and calls _validateOrder (lines 171-175), which recovers the EIP-712 order digest with OpenZeppelin ECDSA.recover (EIP712.sol line 21) and requires it to equal the owner, then pulls the NFT with safeTransferFrom; onERC721Received (lines 133-151) delegates to the V4Utils implementation set for that position manager. There is no ERC-1271 path. Under EIP-8151 the recovery fails for an owner with real code, ECDSA.recover reverts, and the operator can no longer act for that owner. The owner keeps direct paths without a signature: execute() (lines 90-103), open to anyone while unpaused, delegates to the same implementation, and the owner can send its NFT to the router itself, which reaches the same onERC721Received. At block 26,438,999 the router is not paused, the implementation for the Uniswap v4 position manager is set, and the operator of the replayed transaction still holds its role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for owners with code: _validateOrder and EIP712._recover have none (lines 171-175; EIP712.sol lines 19-22).
- Ruled out: a failure under EIP-8151 alone: the replayed transaction succeeds under EIP-8151 with nobody migrating (run eip8151 ok), so nothing breaks by itself; the transaction recovers one signature, the owner's, so the revert with code at the signer comes from this router's check.
- Ruled out: a dormant path: paused() is false and the operator 0x4b82…39f4 holds AUTOMATION_OPERATOR_ROLE at the block.
- Ruled out: a proxy: the router has no upgrade path of its own; only the V4Utils implementation per position manager can be changed by ADMIN_ROLE while implementationLocked is false, which does not touch _validateOrder.
- Ruled out: cancelOrder also needs the owner's ECDSA signature, but an order an owner with real code cannot cancel can no longer be executed either, since the same recovery fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

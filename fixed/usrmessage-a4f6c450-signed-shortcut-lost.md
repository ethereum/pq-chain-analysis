---
id: usrmessage-a4f6c450-signed-shortcut-lost
format: 2
title: Usr Message holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed shortcut stops, and only if the holder's account takes real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  name: UsrMessage
  code: verified
  code_url: https://etherscan.io/address/0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3#code
  copies: 1
  admin: '0xe94027e8db471bb90619669ad49f8328b09b6d02'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; direct calls keep working.
evidence_level: source
checks:
- id: name
  call: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  fn: name()(string)
  is: Usr Message
  says: the token name is Usr Message
  for:
  - evidence-3
  - what
- id: erc721-iface
  call: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0x80ac58cd'
  is: true
  says: the contract reports the ERC-721 interface
  for:
  - what
- id: supply
  call: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  fn: totalSupply()(uint256)
  is: 252
  says: 252 tokens exist at the block
  for:
  - evidence-3
  - what
- id: held
  call: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  is: 0
  says: the contract holds none of its own tokens
  for:
  - what
- id: owner2
  call: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0x241C7cdc3E2C21466E8A6F1a47ffd538Efc3270B'
  says: token 2 is owned by another account
  for:
  - what
- id: exec-fn
  selector: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the runtime code has the meta-transaction entry point
  for:
  - evidence-1
  - what
- id: verify-call
  source: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  file: NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires verify to accept the user's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  file: NativeMetaTransaction.sol
  lines:
  - 95
  - 105
  has: signer == ecrecover(
  says: verify compares the recovered ECDSA signer with the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  file: NativeMetaTransaction.sol
  lines:
  - 60
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: after verifying it calls itself with the function signature and the user address appended
  for:
  - what
- id: relay-live
  call: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x24a59aF25428f777E065C0206a763e10A1F9dE21'
  - '0x18160ddd'
  - '0x886c551ab3c5c26c1293049bcc8edf65e5e8999acb902bd409c3b0e76cd30bb3'
  - '0x07311be5b4b6a6a716267de9201b05383b6e7c79542e003688af4661e61c9709'
  - 28
  from: '0x1111111111111111111111111111111111111111'
  is: '0x00000000000000000000000000000000000000000000000000000000000000fc'
  says: a code-less account's EIP-712 signature is accepted and its relayed totalSupply call returns 252
  for:
  - action
  - evidence-3
  - justification
  - what
- id: msgsender-self
  source: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  file: ContentMixin.sol
  lines:
  - 11
  - 20
  has: mload(add(array, index))
  says: on a self-call msgSender reads the last 20 bytes of calldata as the sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgsender-direct
  source: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  file: ContentMixin.sol
  lines:
  - 21
  - 23
  has: sender = payable(msg.sender);
  says: otherwise msgSender returns the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tradable-msgsender
  source: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  file: UsrMessage.sol
  lines:
  - 100
  - 107
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender resolves the caller through ContextMixin
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  file: ERC721.sol
  lines:
  - 111
  - 120
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: ERC721 approve authorises the caller from _msgSender
  for:
  - evidence-2
  - what
- id: transfer-body
  source: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  file: ERC721.sol
  lines:
  - 151
  - 156
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: ERC721 transferFrom authorises the caller from _msgSender
  for:
  - evidence-2
  - what
- id: checkowner
  source: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  file: UsrMessage.sol
  lines:
  - 272
  - 275
  has: allMessage[tokenId].owner == _msgSender()
  says: the owner message functions compare the token owner with _msgSender
  for:
  - evidence-2
  - what
- id: direct-approve
  call: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  data: '0x095ea7b300000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000002'
  from: '0x241C7cdc3E2C21466E8A6F1a47ffd538Efc3270B'
  is: 0x
  says: the token 2 owner's direct approve call succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  call: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  data: '0x23b872dd000000000000000000000000241c7cdc3e2c21466e8a6f1a47ffd538efc3270b00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000002'
  from: '0x241C7cdc3E2C21466E8A6F1a47ffd538Efc3270B'
  is: 0x
  says: the token 2 owner's direct transferFrom call succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-owner-write
  call: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  data: '0xc992808a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000568656c6c6f000000000000000000000000000000000000000000000000000000'
  from: '0x241C7cdc3E2C21466E8A6F1a47ffd538Efc3270B'
  is: 0x
  says: the token 2 owner's direct owner message write succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: holder-delegation
  code: '0xb876e9e9d89998a483dc9fbf83a12ecab172ac9f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: a holder of token 1 has an EIP-7702 delegation at the block
  for:
  - what
- id: impl-slot
  storage: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: admin-slot
  storage: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: relay-signer-code
  code: '0x24a59af25428f777e065c0206a763e10a1f9de21'
  is: empty
  says: the test signer's account holds no code at the block
  for:
  - evidence-3
  - what
- id: relay-signer-nonce
  call: '0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3'
  fn: getNonce(address)(uint256)
  args:
  - '0x24a59aF25428f777E065C0206a763e10A1F9dE21'
  is: 0
  says: the test signer's relay nonce is zero at the block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a4f6c450, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address runs the Usr Message ERC-721 collection (252 tokens minted, none held by it). Its
    meta-transaction relay runs a call after ecrecover recovers the signer from the EIP-712 message, with no ERC-1271
    selector in the runtime code, while holders can call the contract directly (owner calls to approve, transferFrom
    and owner-write succeed at the block). A holder whose account takes real code loses the relayed call; an EIP-7702
    delegation still works. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The address is
    in use and not a proxy (EIP-1967 slots zero). The fix is a notice: call the contract directly once the account
    takes real code. The refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: executeMetaTransaction recovers with ecrecover and matches the named user with no ERC-1271 path, direct calls act for msg.sender, and a signed relay succeeds."
  claims: "a4648dfef8695b1098a64562e6e956d212ec4db3d7c45c5dd45b8f73edb42157"
related: []
---

## What happens

Usr Message is an ERC-721 collection with 252 tokens minted, none held by it. A relayer runs a call after ecrecover recovers the signer, and a holder can call the contract directly. A holder whose account takes real code loses the relayed call; an EIP-7702 delegation still works.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3#code) recovers the signer with ecrecover and matches it to the named user; it never asks the account.
- [approve](https://etherscan.io/address/0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3#code) and owner message writes act for the direct caller; the appended user address is read only on a self-call.
- [At the contract](https://etherscan.io/address/0xa4f6c450e515adfa8e4efa558d0d58087e7d59e3#code), a code-less account's signed relayed call to totalSupply succeeds at the block.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from nonces[userAddress], userAddress and functionSignature and requires verify(userAddress, metaTx, sigR, sigS, sigV) (lines 46-49). verify (lines 89-105) compares the signer with ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS). On a match it increments the nonce and calls address(this) with functionSignature followed by userAddress (lines 60-64). ContextMixin.msgSender (ContentMixin.sol, lines 11-23), reached through ERC721Tradable._msgSender (UsrMessage.sol, lines 100-107), returns msg.sender for any caller other than the contract itself and reads the appended address only on that self-call, so direct calls to approve, transferFrom and the owner message functions act for the caller. ERC721 approve (ERC721.sol, lines 111-120) and transferFrom (lines 151-156) authorise _msgSender(); the owner message functions check allMessage[tokenId].owner == _msgSender() (UsrMessage.sol, lines 272-275). The contract has no ERC-1271 path; under EIP-8151 ecrecover returns no address for an account with real code, so verify fails and executeMetaTransaction reverts, while an EIP-7702 delegation still recovers. At the block totalSupply() is 252 and balanceOf(this) is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for users with code: verify only compares ecrecover with the signer (lines 89-105), and neither isValidSignature selector is in the runtime code.
- Ruled out: a fixed-gas failure: ecrecover is called directly (line 99) and forwards the remaining gas.
- Ruled out: a later re-check of a signature another party acted on: the signature is verified in the same call that runs the action (lines 46-64).
- Ruled out: an unused implementation or retired copy: not a proxy (impl-slot, admin-slot), totalSupply() is 252, balanceOf(this) is 0, and token 2 has another owner.
- Ruled out: a closed signed path: executeMetaTransaction is public with no pause; a code-less account's valid signature runs a relayed totalSupply call at the block (relay-live).
- Ruled out: no direct path: direct approve, transferFrom and owner message write from the token 2 owner succeed at the block.
- Ruled out: a different code than the verified source: every public selector is in the runtime bytecode and the relay-live call accepts the source's EIP-712 digest.
- Ruled out: other copies: none listed in the dossier.
- Ruled out: a replay or transaction: none in the dossier; evidence is the verified source and calls at the block.
- Ruled out: one holder's account is an EIP-7702 delegation at the block (holder-delegation).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

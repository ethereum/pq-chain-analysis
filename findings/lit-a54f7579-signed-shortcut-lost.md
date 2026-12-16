---
id: lit-a54f7579-signed-shortcut-lost
format: 2
title: LIT users with real code lose the signed relay path, not direct calls
status: confirmed
severity: INFORMATIONAL
justification: Moving an account to real code loses only the relayed call; direct calls still do the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  name: LIT
  code: verified
  code_url: https://etherscan.io/address/0xa54f7579ffb3f98bd8649ff02813f575f9b3d353#code
  copies: 1
  upgradeable: 'no'
  admin: '0x50e2dac5e78b5905cb09495547452cee64426db2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LIT users whose accounts will take real code to set approvals and transfer tokens by direct calls;
  the relayed call stops working.
evidence_level: source
checks:
- id: erc1155
  source: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  file: LIT.sol
  line: 1558
  has: contract LIT is ERC1155, ContextMixin, NativeMetaTransaction
  says: the contract is an ERC1155 token that mixes in the meta-transaction helper
  for:
  - what
- id: meta
  source: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  file: LIT.sol
  lines:
  - 1477
  - 1493
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires a signature matching the named user and reverts otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  file: LIT.sol
  lines:
  - 1541
  - 1548
  has: signer == ecrecover(
  says: verify compares the named user with the address ecrecover returns from the EIP-712 meta-transaction hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  file: LIT.sol
  lines:
  - 1504
  - 1508
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call invokes the contract itself with the user address appended
  for:
  - evidence-2
  - what
- id: ctx-self
  source: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  file: LIT.sol
  lines:
  - 1346
  - 1356
  has: if (msg.sender == address(this))
  says: on the contract's own call, msgSender reads the appended address from the end of calldata
  for:
  - evidence-2
  - what
- id: ctx-direct
  source: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  file: LIT.sol
  lines:
  - 1357
  - 1360
  has: sender = msg.sender;
  says: on a direct call, msgSender returns the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wire
  source: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  file: LIT.sol
  line: 1620
  has: return ContextMixin.msgSender();
  says: LIT's _msgSender uses the msgSender helper
  for:
  - evidence-2
  - what
- id: approve
  source: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  file: LIT.sol
  line: 961
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll writes the approval of the _msgSender address
  for:
  - action
- id: transfer
  source: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  file: LIT.sol
  lines:
  - 988
  - 992
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: transfers authorise the _msgSender address as the owner
  for:
  - action
- id: mint-src
  source: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  file: LIT.sol
  lines:
  - 1580
  - 1584
  has: _mint(msg.sender, tokenIds, quantity, "")
  says: mint increments tokenIds and mints to the caller
  for:
  - evidence-3
- id: meta-ok
  call: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  data: '0x0c53c51c0000000000000000000000008b1afa19bf595e3cfac88db1fd8828d1a561c99500000000000000000000000000000000000000000000000000000000000000a05b0fbba108cf87e0fb2e265cd7f457da495514f41c128067a842e574f872ac0939a763120f60255f13d80488ab945c4d53faff30b1ccf60d6f37172834b00379000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb465000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a meta-transaction signed by an EOA for this contract succeeds today and runs setApprovalForAll as the named
    user
  for:
  - notes
- id: meta-reject
  call: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  data: '0x0c53c51c0000000000000000000000008b1afa19bf595e3cfac88db1fd8828d1a561c99500000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a22cb465000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Signer and signature do not match
  says: a signature that does not recover to the named user is rejected
  for:
  - notes
- id: direct-ok
  call: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  data: '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8B1AFa19bf595E3CfaC88dB1FD8828d1a561c995'
  is: 0x
  says: the same approval succeeds by a direct call from the user's own address, with no signature
  for:
  - justification
  - what
- id: token-ids
  call: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  fn: tokenIds()(uint256)
  is: 29
  says: 29 token ids have been minted at the block
  for:
  - evidence-3
- id: mint-open
  call: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  fn: mint(uint256)(uint256)
  args:
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: 30
  says: mint is open to anyone and returns the next token id
  for:
  - evidence-3
- id: admin
  call: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  fn: getAdmin()(address)
  is: '0x50e2dac5e78b5905cb09495547452cee64426db2'
  says: the admin address at the block
  for:
  - admin
- id: admin-nonce
  nonce: '0x50e2dac5e78b5905cb09495547452cee64426db2'
  is: 329
  says: the admin is an EOA that has sent 329 transactions, so it is live
  for:
  - notes
- id: no-1271
  selector: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - notes
- id: impl-slot
  storage: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this is not a proxy
  for:
  - notes
- id: domain
  call: '0xa54f7579ffb3f98bd8649ff02813f575f9b3d353'
  fn: getDomainSeperator()(bytes32)
  is: '0x226afbf499064a687b6831d81aafee4d8e203ed8e71bef9dc3e6ee37dbe34a85'
  says: the EIP-712 domain separator matches the LIT domain used to sign the meta-transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a54f7579, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address runs LIT, an ERC-1155 token (29 token ids minted, mint open to anyone) with a meta-transaction
    relay: the relayed call recovers the named user with ecrecover and reverts unless it matches, with no ERC-1271
    selector in the runtime code, while msgSender returns the caller itself on a direct call and reads the appended
    user address only on a self-call. A signed relayed call succeeds at the block and direct calls (setApprovalForAll,
    transfers) act for the caller. A user whose account takes real code loses the relayed path; an EIP-7702 delegation
    still recovers. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The fix is a notice:
    call the contract directly once the account takes real code. The refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: the relayed call recovers the named user with ecrecover and reverts on mismatch with no ERC-1271 path, direct calls act for the caller, and a signed relay succeeds."
  claims: "38175f16807a1b28d9f450059d5116dd8464761910a03ab75ed77919997b1788"
related: []
---

## What happens

LIT is an ERC1155 token. Users act by a direct call or by a relayed call signed with ECDSA. The relayed call recovers the named user with ecrecover and reverts unless it matches; it fails once the account takes real code. Direct calls still work, and an EIP-7702 delegation still recovers.

## Evidence

- The [verified source](https://etherscan.io/address/0xa54f7579ffb3f98bd8649ff02813f575f9b3d353#code) recovers the named user with ecrecover in verify and reverts if it does not match.
- [Source](https://etherscan.io/address/0xa54f7579ffb3f98bd8649ff02813f575f9b3d353#code): msgSender returns the caller on a direct call and the appended user address only on the contract's own call.
- At block 26,438,999 the [contract](https://etherscan.io/address/0xa54f7579ffb3f98bd8649ff02813f575f9b3d353) has 29 minted token ids, and mint is open to anyone.

## Reviewer notes

### Mechanism

executeMetaTransaction (LIT.sol 1477-1511) builds a MetaTransaction from nonces[userAddress] and functionSignature, requires verify(userAddress, metaTx, sigR, sigS, sigV), then calls address(this) with functionSignature followed by the 20-byte userAddress. verify (1533-1549) hashes the EIP-712 typed data and returns signer == ecrecover(...), so a mismatch reverts with 'Signer and signature do not match'. In that self-call, LIT._msgSender() (1614-1621) delegates to ContextMixin.msgSender (1346-1361), which reads the last 20 bytes of msg.data when msg.sender == address(this) and otherwise returns msg.sender; setApprovalForAll (951-963) and safeTransferFrom (981-994) use _msgSender. Under EIP-8151 ecrecover returns no address once the recovered account has real code, so verify returns false and the relayed call reverts; a direct call still returns msg.sender and works. The runtime selectors match the verified source's public functions, the precompile call forwards all remaining gas, and the EIP-712 domain separator matches the LIT domain on chain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: isValidSignature is absent from the runtime selectors and verify only compares with ecrecover (LIT.sol 1533-1549).
- Ruled out: Not a fixed-gas fault: the runtime bytecode forwards all remaining gas to the 0x01 staticcall (GAS before STATICCALL at 0x23f0-0x23f1), and the source ecrecover call sets no gas limit.
- Ruled out: Not a proxy or upgradeable: the EIP-1967 implementation slot is zero and the runtime code has no upgrade selector.
- Ruled out: Admin 0x50e2... is a live EOA (nonce 329, no code); its functions change the admin, the URI and the OpenSea whitelist flag (LIT.sol 1627-1642), none of which pauses or closes executeMetaTransaction.
- Ruled out: The dossier lists no other copies of this code and no scan or replay leads; this address is the one in use (29 token ids minted), so no replay is cited.
- Ruled out: The signed path is open today: the EIP-712 domain separator matches the LIT domain and a meta-transaction signed by an EOA succeeds in a call at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

---
id: dummymintableerc1155-205e0bb2-signed-shortcut-lost
format: 2
title: 6ix9ine NFT holders whose accounts take real code lose signed relays
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; direct transfers and approvals keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  name: DummyMintableERC1155
  code: verified
  code_url: https://etherscan.io/address/0x205e0bb234dcbd94469683e7155dbc7c27f26a57#code
  copies: 13
  family: 9609abe253427156e9c458d5291e249c
  upgradeable: 'no'
  admin: '0x3e5e1a443feb2e5e7f611c4f2426c275811a46f5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve by direct call; the signed relay will
  refuse them.
evidence_level: source
checks:
- id: ecdsa
  source: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  file: /Volumes/_Data/blockchain/Bondly/Tekashi/erc1155/contracts/common/NativeMetaTransaction.sol
  lines:
  - 94
  - 102
  has: signer ==
  says: verify requires the named user to equal the address ecrecover returns, with no other way to sign
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  file: /Volumes/_Data/blockchain/Bondly/Tekashi/erc1155/contracts/common/NativeMetaTransaction.sol
  lines:
  - 59
  - 60
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: mixin
  source: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  file: /Volumes/_Data/blockchain/Bondly/Tekashi/erc1155/contracts/common/ContextMixin.sol
  line: 9
  has: if (msg.sender == address(this)) {
  says: msgSender reads the appended user when the contract calls itself
  for:
  - evidence-1
  - what
- id: direct
  source: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  file: /Volumes/_Data/blockchain/Bondly/Tekashi/erc1155/contracts/common/ContextMixin.sol
  line: 20
  has: sender = msg.sender;
  says: for any other caller, msgSender is the caller itself
  for:
  - evidence-2
  - what
- id: override
  source: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  file: /Volumes/_Data/blockchain/Bondly/Tekashi/erc1155/contracts/root/RootToken/DummyMintableERC1155.sol
  line: 121
  has: return ContextMixin.msgSender();
  says: the token's _msgSender is the relayed user or the direct caller
  for:
  - evidence-1
  - what
- id: transfer
  source: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  line: 153
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: safeTransferFrom moves a holder's own tokens when the holder, or an operator it approved, is the sender
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approval
  source: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  line: 126
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the sender's own approval
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-pause
  selector: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - what
- id: predicate
  call: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x12ff340d0cd9c652c747ca35727e68c547d0f0bfa7758d2e77f75acef481b4f2'
  is: 0
  says: nobody holds PREDICATE_ROLE, so nobody can mint at the block
  for:
  - notes
- id: role-admin
  call: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x12ff340d0cd9c652c747ca35727e68c547d0f0bfa7758d2e77f75acef481b4f2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE can grant PREDICATE_ROLE again
  for:
  - notes
- id: admin
  call: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x3e5e1a443feb2e5e7f611c4f2426c275811a46f5'
  says: the account that holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: admin-eoa
  code: '0x3e5e1a443feb2e5e7f611c4f2426c275811a46f5'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: admin-live
  nonce: '0x3e5e1a443feb2e5e7f611c4f2426c275811a46f5'
  min: 154
  says: the admin has sent 154 transactions
  for:
  - notes
- id: name
  call: '0x205e0bb234dcbd94469683e7155dbc7c27f26a57'
  fn: name()(string)
  is: 6ix9ine Digital Collection
  says: the collection's name on chain
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-205e0bb2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The 6ix9ine Digital Collection ERC-1155 0x205e0bb2 relays executeMetaTransaction
    only on an ecrecover match with the named user, with no ERC-1271 or code branch, while safeTransferFrom and
    setApprovalForAll work directly: PQ-19, INFORMATIONAL. The relay is live (no pause, domain separator set); minting
    is closed while no account holds PREDICATE_ROLE, which the live admin can grant again. The refuter agreed with
    no objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NativeMetaTransaction.sol:31-65) needs only ecrecover==user and nonce; _msgSender (line 121) lets holders call safeTransferFrom/setApprovalForAll directly"
  claims: "8ff35cdd814e8fd774e3135075d1f9e04fcf1cc20a3a46019128840fbb010ab4"
related: []
---

## What happens

This ERC-1155 collection, which has no pause, runs a call as the user who signs it with ECDSA, through a relayer. A holder whose account takes real code can no longer sign there; an EIP-7702 delegation keeps working, and direct transfers and approvals stay open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x205e0bb234dcbd94469683e7155dbc7c27f26a57#code) requires ecrecover to return the named user, then calls the contract as that user.
- [safeTransferFrom and setApprovalForAll](https://etherscan.io/address/0x205e0bb234dcbd94469683e7155dbc7c27f26a57#code) also take the holder's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 31-65) builds a MetaTransaction from the user's nonce, requires verify(), which compares userAddress with ecrecover of the EIP-712 hash (lines 87-103), bumps the nonce, then calls address(this) with the user's address appended (lines 59-60). ContextMixin.msgSender (lines 9-20) reads that appended address when the caller is the contract itself, else returns msg.sender; DummyMintableERC1155 overrides _msgSender with it (line 121). ERC1155 safeTransferFrom (line 153) and setApprovalForAll (lines 123-127), burn and burnBatch use _msgSender, so a holder calling directly does the same act without a signature. State at block 26,438,999: the code has no pause and no ERC-1271 selector, so the relay is live for any holder. Minting needs PREDICATE_ROLE, which has no member at the block; its admin role is DEFAULT_ADMIN_ROLE, held by 0x3e5e1a44...46f5, an account without code that has sent 154 transactions and can grant it again. collect and collectNFTs check msg.sender directly and are not reachable through the relay.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the runtime code has no 0x1626ba7e selector and verify has only ecrecover (NativeMetaTransaction.sol, lines 94-102).
- Ruled out: a closed path: the code has no paused() function and executeMetaTransaction has no guard but the signature and the nonce, so relayed transfers and approvals still run.
- Ruled out: a rated issue: Solidity's ecrecover forwards all gas to the precompile, and the signature is checked in the same call that uses it, so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: a proxy or implementation: the address runs its own code with its own state (the constructor set name, roles and domain); the dossier lists no proxies pointing here. Value and activity are this address's own; the 12 other addresses of the same code are separate rows.
- Ruled out: the row's old note counted 112 transactions in 90 days, while the dossier's own read counts none; the card states no activity figure of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

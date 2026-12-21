---
id: childmintableerc1155-6f07df7c-signed-shortcut-lost
format: 2
title: Uninitialized ERC-1155 token drops relayed calls for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the relayed path, by moving its account to real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  name: ChildMintableERC1155
  code: verified
  code_url: https://etherscan.io/address/0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: ecdsa
  source: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  file: contracts/common/NativeMetaTransaction.sol
  line: 78
  has: signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);
  says: verify accepts only when ecrecover of the typed hash equals the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  file: contracts/common/NativeMetaTransaction.sol
  line: 47
  has: address(this).call(abi.encodePacked(functionSignature, userAddress));
  says: executeMetaTransaction calls the token itself with the signer's address appended
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  file: contracts/common/ContextMixin.sol
  lines:
  - 5
  - 13
  has: sender = msg.sender;
  says: the sender is msg.sender unless the call comes from the token itself, then the appended address
  for:
  - evidence-1
- id: override
  source: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  file: contracts/child/ChildMintableERC1155.sol
  line: 142
  has: return ContextMixin.msgSender();
  says: _msgSender, used by the transfer, approval, burn and role checks, is that relay-aware sender
  for:
  - what
- id: direct-src
  source: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  file: contracts/lib/ERC1155Upgradeable.sol
  line: 152
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts on the caller with no signature
  for:
  - evidence-2
  - justification
- id: transfer-src
  source: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  file: contracts/lib/ERC1155Upgradeable.sol
  line: 181
  has: from == _msgSender() || isApprovedForAll(from, _msgSender()),
  says: safeTransferFrom lets the holder or its operator move tokens by a direct call
  for:
  - evidence-2
- id: exec-ok
  call: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  data: '0x0c53c51c000000000000000000000000a20943fc405b912e10c0462a48bc7d442fda5a8500000000000000000000000000000000000000000000000000000000000000a063c7cdf066d447bc49af9a72ff0234f216f4840d7a314b997112f6008c67281554f3b3825947e8929e9dcb0f564ce1ab79dd22925a388592e426ca1b5660b674000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a valid relayed setApprovalForAll signed by a fresh key is accepted at the block
  for:
  - evidence-1
  - what
- id: exec-wrong
  call: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  data: '0x0c53c51c000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000a063c7cdf066d447bc49af9a72ff0234f216f4840d7a314b997112f6008c67281554f3b3825947e8929e9dcb0f564ce1ab79dd22925a388592e426ca1b5660b674000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer and signature do not match
  says: the same signature naming another user is refused
  for:
  - evidence-1
- id: exec-code
  call: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  data: '0x0c53c51c000000000000000000000000a20943fc405b912e10c0462a48bc7d442fda5a8500000000000000000000000000000000000000000000000000000000000000a063c7cdf066d447bc49af9a72ff0234f216f4840d7a314b997112f6008c67281554f3b3825947e8929e9dcb0f564ce1ab79dd22925a388592e426ca1b5660b674000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  override:
    '0xa20943fc405b912e10c0462a48bc7d442fda5a85':
      code: '0x631626ba7e60e01b5f5260205ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: the relayed call is accepted today with ERC-1271-answering code at the signer, so the token never asks the
    account
  for:
  - what
- id: direct-approve
  call: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - true
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: null
  says: an account that has code sets an approval by calling the token directly
  for:
  - evidence-2
  - justification
  - what
- id: mc-code
  code: '0xca11bde05977b3631167028862be2a173976ca11'
  is: contract
  bytes: 3808
  says: the caller used for the direct call has contract code
  for:
  - evidence-2
- id: init-slot
  storage: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  slot: '0x0'
  is: '0x0'
  says: 'the initializer''s flag in slot 0 is unset: initialize has never run here'
  for:
  - evidence-3
  - what
- id: init-src
  source: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  file: contracts/child/ChildMintableERC1155.sol
  lines:
  - 43
  - 44
  has: _setupRole(DEPOSITOR_ROLE, childChainManager);
  says: initialize grants the admin and depositor roles
  for:
  - what
- id: admin-count
  call: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0
  says: no account holds the admin role
  for:
  - evidence-3
  - what
- id: depositor-count
  call: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x8f4f2da22e8ac8f11e15f9fc141cddbb5deea8800186560abb6e68c5496619a9'
  is: 0
  says: no account holds the depositor role
  for:
  - evidence-3
  - what
- id: mint-revert
  call: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  fn: mint(address,uint256,uint256,bytes)()
  args:
  - '0x3333333333333333333333333333333333333333'
  - 1
  - 1
  - 0x
  from: '0x3333333333333333333333333333333333333333'
  reverts: true
  says: mint is refused to an account without the admin role
  for:
  - evidence-3
  - what
- id: init-open
  call: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  fn: initialize(string,string,address,address)()
  args:
  - x
  - x
  - '0x3333333333333333333333333333333333333333'
  - '0x3333333333333333333333333333333333333333'
  from: '0x3333333333333333333333333333333333333333'
  is: null
  says: initialize can still be called at the block by any account
  for:
  - evidence-3
  - what
- id: name
  call: '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  fn: name()(string)
  is: ''
  says: 'the collection has no name: it was never set up'
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c'
  is: 0
  says: the token holds no ETH
  for:
  - notes
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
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
- who: r-6f07df7c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: ChildMintableERC1155 executeMetaTransaction ECDSA-only, direct calls open; never
    initialized, initialize open to anyone; standalone (no proxy, clone or embedding found). LOW -> INFORMATIONAL.
    Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: childmintableerc1155-6f07df7c-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "eab7bb3e4a830c20fb358d04b18ca6ffdca8d3b05954a12dd27360a280ce414d"
related: []
---

## What happens

This ERC-1155 token lets a user act through a relayed call signed with ECDSA, and never asks the account itself. It was never set up: no account holds a role, so nothing can be minted until someone calls initialize. An account with real code loses the relayed path; direct calls still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c#code) recovers the signer with ECDSA, requires the user named in the call, then runs it as that user.
- [setApprovalForAll](https://etherscan.io/address/0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c#code) and safeTransferFrom act on the caller with no signature; an account with code calls them directly.
- [initialize](https://etherscan.io/address/0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c#code) never ran here: no account holds a role, mint is refused, and anyone can still call it.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol lines 25-52) builds the MetaTransaction struct with the user's nonce, and verify (lines 70-79) requires the user to be nonzero and to equal ecrecover of the EIP-712 hash; it then calls the token itself with the user's address appended (line 47), and ContextMixin.msgSender (lines 4-15), which ChildMintableERC1155 uses as _msgSender (line 142), takes that appended address. Transfers, approvals, burns and role checks all use _msgSender, so the same acts are open by a direct call. No ERC-1271 path exists. At the block the initializer flag (slot 0) is unset, the domain separator and name are empty, and neither the admin nor the depositor role has a member, so mint, mintBatch and deposit are refused and no token can exist; grantRole needs an admin, so only initialize, which any account can still call, would set the token up. The recovery calls the ecrecover builtin with all gas. Under EIP-8151 a user whose account has real code no longer recovers and loses the relayed path; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the relayed call is accepted with ERC-1271-answering code at the signer (exec-code), so the account is never asked.
- Ruled out: A fixed gas amount: verify calls the ecrecover builtin, which forwards all gas (NativeMetaTransaction.sol line 78).
- Ruled out: A signature another party relies on later: the signature is checked in the call that uses it and nothing keeps it.
- Ruled out: A closed path: initialize is unset and open to any account (init-open), so the token can still be set up here.
- Ruled out: Proxies or copies: the study's scan lists no proxy, clone or other address running this code (a lead, not re-run here).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

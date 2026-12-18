---
id: nfterc721a-6dbe2633-signed-shortcut-lost
format: 2
title: SONNY-BOOT NFT owner loses signed admin calls if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay stops for an owner with real code; the owner and role holders can still call
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  name: NFTERC721A
  code: verified
  code_url: https://etherscan.io/address/0x6dbe26334df794f7837fdaa15b7389b234325ea6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Call owner and role functions directly, not by signed relayed call, once the owner's account takes real
  code.
evidence_level: source
checks:
- id: code
  code: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  is: contract
  bytes: 12593
  says: the address runs 12,593 bytes of code, as the dossier read
  for:
  - notes
- id: ecdsa
  source: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  file: NFTERC721A.sol
  lines:
  - 488
  - 491
  has: ecrecover(
  says: verify() returns signer == ecrecover(...) of the EIP-712 meta-transaction hash
  for:
  - evidence-1
  - justification
  - what
- id: forward
  source: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  file: NFTERC721A.sol
  lines:
  - 415
  - 416
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check the contract calls itself with the signer's address appended
  for:
  - evidence-1
  - justification
  - what
- id: mixin
  source: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  file: NFTERC721A.sol
  line: 14
  has: if (msg.sender == address(this)) {
  says: msgSender() reads the appended address when the contract calls itself
  for:
  - evidence-1
  - what
- id: override
  source: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  file: NFTERC721A.sol
  line: 3688
  has: return ContextMixin.msgSender();
  says: _msgSender, used by Ownable and AccessControl, returns the relayed signer
  for:
  - evidence-1
  - what
- id: only-owner
  source: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  file: NFTERC721A.sol
  line: 3440
  has: require(owner() == _msgSender()
  says: owner-only functions accept the owner as direct caller or as relayed signer
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: set-uri
  source: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  file: NFTERC721A.sol
  line: 3646
  has: function setBaseTokenURI(string memory _baseTokenURI) public onlyOwner {
  says: setBaseTokenURI, which sets the metadata link, is owner-only
  for:
  - evidence-2
  - what
- id: holder-path
  source: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  file: NFTERC721A.sol
  line: 1630
  has: return msg.sender;
  says: _msgSenderERC721A, used by token functions, returns the direct caller and is not overridden
  for:
  - what
  - whose
- id: holder-transfer
  source: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  file: NFTERC721A.sol
  line: 1420
  has: bool isApprovedOrOwner = (_msgSenderERC721A() == from ||
  says: a transfer is authorised against the direct caller
  for:
  - what
- id: owner
  call: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  fn: owner()(address)
  is: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-live
  nonce: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
  min: 1340
  says: the owner has sent at least 1,340 transactions
  for:
  - action
  - what
- id: owner-meta-nonce
  call: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  fn: getNonce(address)(uint256)
  args:
  - '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
  is: '0'
  says: the owner has never executed a signed relayed call here
  for:
  - what
- id: not-paused
  call: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: own-tokens
  call: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  is: '0'
  says: the contract holds none of its own NFTs
  for:
  - whose
- id: owner-no-admin-role
  call: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
  is: 'false'
  says: the owner does not hold DEFAULT_ADMIN_ROLE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6dbe2633, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or relayed call with no ERC-1271 path, direct approve
    or call open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "a7b6886cb11f71ef3fc91a0c9e8f89d992bc52c7fb6cd8058c5eddedbe64401f"
related: []
---

## What happens

This NFT contract runs owner and role functions, such as setting the metadata link, by a direct call or by a relayed call signed with ECDSA. Holders' transfers read the direct caller only. The owner has never used the signed path; it stays open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x6dbe26334df794f7837fdaa15b7389b234325ea6#code) accepts a call only if ecrecover returns the user named in it, then runs it as that user.
- [Owner-only setters](https://etherscan.io/address/0x6dbe26334df794f7837fdaa15b7389b234325ea6#code) such as setBaseTokenURI check owner() against that relayed sender or the direct caller.

## Reviewer notes

### Mechanism

executeMetaTransaction and executeMetaTransactionWithExternalNonce (lines 387-458) require verify() (lines 480-497): signer == ecrecover(EIP-712 hash, v, r, s), the signer being the userAddress argument. They then call address(this) with the user's address appended (lines 415-416, 452-453). ContextMixin.msgSender (lines 9-28) returns that appended address when msg.sender is the contract itself, and NFTERC721A overrides _msgSender with it (lines 3681-3689). So onlyOwner (line 3440), onlyRole (line 3257), pause and unpause see the signer. ERC721A token functions use _msgSenderERC721A, which is not overridden and returns msg.sender (lines 1629-1631); a relayed transfer acts as the contract itself, which holds none of its tokens, so holders have no working signed path. The same functions stay open to a direct call from the owner or role holder. Solidity's ecrecover forwards all gas, so no fixed gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has one ecrecover (line 490) and no isValidSignature.
- Ruled out: a fixed gas amount for the recovery: the call is Solidity's ecrecover, which forwards the available gas.
- Ruled out: holders losing a signed shortcut: transfers, approvals and burns compare _msgSenderERC721A, which returns msg.sender (lines 1420, 1630).
- Ruled out: a proxy or copies: the dossier lists no proxy and no copies; the code hash read at the block matches the dossier's.
- Ruled out: role holders: the owner holds none of DEFAULT_ADMIN_ROLE, MINER_ROLE or PAUSER_ROLE at the block; who holds them needs RoleGranted logs since deployment, and the notice is the same for them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

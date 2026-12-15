---
id: geomorphs-b6330d7f-signed-shortcut-lost
format: 2
title: GeoMorphs NFT holders whose accounts take real code lose signed relays
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; direct transfers and approvals keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  name: GeoMorphs
  code: verified
  code_url: https://etherscan.io/address/0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a4afc30b7d6090dc9911aa3355979d4c96cd72e'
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
- id: recover
  source: '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 103
  has: ecrecover(
  says: verify requires the named user to equal the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 62
  has: address(this).call(
  says: after the check, the contract calls itself with the signed call data and the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 10
  has: if (msg.sender == address(this)) {
  says: a self-call takes the appended address as the sender
  for:
  - evidence-1
  - what
- id: override
  source: '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  file: contracts/ERC721Tradable.sol
  lines:
  - 126
  - 128
  has: return ContextMixin.msgSender();
  says: _msgSender uses that appended address, so the relayed function acts as the signer
  for:
  - evidence-1
- id: direct-approve
  source: '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 116
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve takes the holder's direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-setall
  source: '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll takes the holder's direct call
  for:
  - evidence-2
- id: direct-transfer
  source: '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom takes the owner's or an approved operator's direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: supply
  call: '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  fn: totalSupply()(uint256)
  args: []
  is: '4'
  says: 4 tokens are minted
  for:
  - what
- id: holder-1
  call: '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xBEdA48Ac95FC22b0Ee889A883a83324583F16c47'
  says: tokens belong to holders, not to the contract
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: owner
  call: '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  fn: owner()(address)
  args: []
  is: '0x5A4afc30b7D6090DC9911Aa3355979d4C96Cd72E'
  says: the owner who alone can mint
  for:
  - notes
- id: owner-eoa
  code: '0x5a4afc30b7d6090dc9911aa3355979d4c96cd72e'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0x5a4afc30b7d6090dc9911aa3355979d4c96cd72e'
  min: 121
  says: the owner has sent 121 transactions
  for:
  - notes
- id: mint
  source: '0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871'
  file: contracts/ERC721Tradable.sol
  line: 50
  has: function mintTo(address _to, string memory _metadata) public onlyOwner {
  says: minting is owner-only and takes a direct call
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
- who: r-b6330d7f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL migration notice: GeoMorphs NFT (4 tokens), executeMetaTransaction relay ECDSA-only
    with no ERC-1271 path, every act has a direct call; refuter agrees'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Settled by source: verify() needs ecrecover == named user (NativeMetaTransaction.sol:96-103), direct approve/setApprovalForAll/transferFrom stay open, no 1271 or pause, no duplicate; PQ-19 fits."
  claims: "3563b1df7c3baa7d606b43923c196d518216ab738834a2d616688e09a3145969"
related: []
---

## What happens

This NFT collection of 4 tokens runs any of its functions for a user who signs with ECDSA, through a relayer. A holder whose account takes real code can no longer sign there; an EIP-7702 delegation keeps working, and direct calls stay open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871#code) requires ecrecover to return the named user, then calls the contract as that user.
- [approve, setApprovalForAll and transferFrom](https://etherscan.io/address/0xb6330d7f08cf4c167b58a491bc55dc43b9e7f871#code) also take the holder's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 32-66) builds a MetaTransaction from the user's nonce, requires verify(), which compares userAddress with ecrecover of the EIP-712 hash (lines 88-104), bumps the nonce, then calls address(this) with the user's address appended. ERC721Tradable overrides _msgSender with ContextMixin.msgSender (lines 126-128), which reads the appended address when the caller is the contract itself (ContentMixin.sol, line 10), so the relayed function acts as the signer. ERC721 approve, setApprovalForAll and transferFrom use _msgSender, so a holder calling directly does the same act without a signature. The only mint, mintTo, is onlyOwner; the owner is an account without code that has sent 121 transactions, and it can call mintTo directly. No pause exists. State at block 26,438,999: totalSupply is 4; token 1 belongs to a holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the runtime code has no 0x1626ba7e selector and verify has only ecrecover (lines 88-104).
- Ruled out: a relay that never acts for the user: _msgSender is overridden to ContextMixin.msgSender (ERC721Tradable.sol, lines 126-128), so relayed calls do act as the signer.
- Ruled out: a rated issue: Solidity's ecrecover forwards all gas, and the signature is checked in the same call that uses it, so nothing breaks with nobody migrating.
- Ruled out: a proxy or implementation: the address runs its own code with its own state (4 tokens, an owner); the dossier lists no copies or proxies.
- Ruled out: an owner key notice: the owner's functions (mintTo, transferOwnership) check the caller, not a stored signer key; the owner can call directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

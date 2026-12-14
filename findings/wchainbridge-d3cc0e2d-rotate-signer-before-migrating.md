---
id: wchainbridge-d3cc0e2d-rotate-signer-before-migrating
format: 2
title: WChainBridge stops counting a signer whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A signer with real code stops counting; over two thirds must still sign, and the owner can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  name: WChainBridge
  code: verified
  code_url: https://etherscan.io/address/0xd3cc0e2df84b94087bd1874e01e58a85c2d41788#code
  copies: 4
  family: 93e873a05abb13ca24be47752e4aeaa4
  upgradeable: 'no'
  admin: '0x92acbc7e96fc1852bdf5fcb51450ce7fc9e1885d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer with removeSigner and addSigner before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  file: contracts/Bridge.sol
  line: 92
  has: address signer = ecrecover(prefixedHashMessage, _v[i], _r[i], _s[i]);
  says: each signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: contains
  source: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  file: contracts/Bridge.sol
  line: 93
  has: if (_signers.contains(signer)) {
  says: a recovery counts only if it is in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: mintquorum
  source: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  file: contracts/Bridge.sol
  lines:
  - 195
  - 196
  has: if (valid_count > (_signers.length() * 2) / 3) {
  says: mint needs more than two thirds of the signers
  for:
  - evidence-1
  - justification
  - what
- id: mintcall
  source: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  file: contracts/Bridge.sol
  line: 201
  has: wco_token.mint(msg.sender, _amount);
  says: a signed mint mints WCO to the caller
  for:
  - what
- id: mintrevert
  source: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  file: contracts/Bridge.sol
  lines:
  - 202
  - 203
  has: revert CustomError("There are no enough signers");
  says: without enough counted signers the mint reverts
  for:
  - what
- id: burnquorum
  source: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  file: contracts/Bridge.sol
  lines:
  - 175
  - 176
  has: if (valid_count > (_signers.length() * 2) / 3) {
  says: burn needs more than two thirds of the signers
  for:
  - evidence-1
  - justification
  - what
- id: burncall
  source: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  file: contracts/Bridge.sol
  line: 181
  has: wco_token.burn(msg.sender, _amount);
  says: a signed burn burns the caller's WCO
  for:
  - what
- id: nozero
  source: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  file: contracts/Bridge.sol
  line: 152
  has: _new_signer == address(0)) revert CustomError("invalid address");
  says: the zero address can never be a signer, so a zero recovery never counts
  for:
  - justification
  - what
- id: addsigner
  source: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  file: contracts/Bridge.sol
  lines:
  - 151
  - 153
  has: function addSigner(address _new_signer) external onlyOwner {
  says: the owner adds signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: removesigner
  source: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  file: contracts/Bridge.sol
  lines:
  - 156
  - 158
  has: function removeSigner(address _signer) external onlyOwner {
  says: the owner removes signers
  for:
  - action
  - evidence-1
  - justification
- id: tokenowner
  source: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  file: contracts/BridgedWcoToken.sol
  lines:
  - 17
  - 22
  has: function burn(address from, uint256 amount) external onlyOwner {
  says: only the token's owner, the bridge that created it, mints and burns WCO
  for:
  - what
- id: tokenaddr
  call: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  fn: wco_token()(address)
  is: '0xb4c0200284ea695263bf4a1894ede07c18d48eca'
  says: the bridge's WCO token
  for:
  - notes
- id: tokenname
  call: '0xb4c0200284ea695263bf4a1894ede07c18d48eca'
  fn: name()(string)
  is: Bridged WCO
  says: the token is Bridged WCO
  for:
  - what
- id: tokenbridge
  call: '0xb4c0200284ea695263bf4a1894ede07c18d48eca'
  fn: owner()(address)
  is: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  says: the token's owner is this bridge
  for:
  - notes
- id: supply
  call: '0xb4c0200284ea695263bf4a1894ede07c18d48eca'
  fn: totalSupply()(uint256)
  is: '0'
  says: no WCO exists at the block
  for:
  - what
- id: signers
  call: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  fn: getSigners()(address[])
  is: []
  says: no signer is set at the block
  for:
  - justification
  - what
- id: signerslot
  storage: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer set's length is 0
  for:
  - what
- id: parent
  call: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  fn: parent_chain_id()(uint256)
  is: '171717'
  says: the parent chain id is set
  for:
  - notes
- id: chainid
  call: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  fn: chain_id()(uint256)
  is: '1'
  says: the bridge's own chain id is 1
  for:
  - notes
- id: owner
  call: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  fn: owner()(address)
  is: '0x92acbc7e96fc1852bdf5fcb51450ce7fc9e1885d'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pending
  call: '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: ownercode
  code: '0x92acbc7e96fc1852bdf5fcb51450ce7fc9e1885d'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x92acbc7e96fc1852bdf5fcb51450ce7fc9e1885d'
  is: 92
  says: the owner has sent 92 transactions
  for:
  - action
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd3cc0e2df84b94087bd1874e01e58a85c2d41788'
  is: '0'
  says: the bridge holds no ETH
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
- who: r-d3cc0e2d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WChainBridge 0xd3cc0e2d is a standalone contract, not a proxy. mint and burn recover each (v,r,s)
    with ecrecover and need distinct recoveries from more than two thirds of the stored signer set. addSigner refuses
    address(0), so a zero recovery under EIP-8151 never counts, and a signer whose account takes real code stops
    counting. The owner 0x92ac...885d (no code, nonce 92, no pending transfer) can change the set with addSigner/removeSigner
    (onlyOwner). At block 26438999 the signer set is empty (getSigners [], slot 4 = 0), Bridged WCO 0xb4c0 has totalSupply
    0, and the bridge holds 0 ETH. The path is dormant: the owner can restart it by adding signers. Rated INFORMATIONAL
    PQ-17 migration notice; whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Bridge.sol confirms ECDSA-only quorum checks and owner-controlled signer rotation; pinned reads establish the stated dormant path, and brief.md lists no duplicate."
  claims: "b38bbc6007026d37ed952709cd246be8b957064cf7cae64578d19d89986f228e"
related: []
---

## What happens

WChainBridge mints or burns its Bridged WCO token only when over two thirds of its signers sign with ECDSA. No signer is set and no WCO exists at this block; the owner can add signers. A signer with real code stops counting; mint and burn revert if too few count. An EIP-7702 delegation still counts.

## Evidence

- [mint and burn](https://etherscan.io/address/0xd3cc0e2df84b94087bd1874e01e58a85c2d41788#code) count only ECDSA recoveries in the stored signer set; the owner edits it with addSigner and removeSigner.

## Reviewer notes

### Mechanism

mint (Bridge.sol 187-205) and burn (167-185) check the caller's next nonce and the parent chain id (171717 at the block), hash the request with the eth-signed prefix and call getValidSignerCount (88-110). It recovers each (v, r, s) with Solidity's ecrecover (92) and counts distinct recoveries found in the stored signer set (93). Over two thirds of the set must count (176, 196), else the call reverts 'There are no enough signers' (183, 203); on success the bridge mints or burns Bridged WCO, whose only minter is this bridge. addSigner refuses the zero address (152), so a zero recovery never counts. Under EIP-8151 a signer with real code recovers to zero and stops counting. addSigner and removeSigner (151-159) are onlyOwner; the owner 0x92ac...885d has no code and has sent 92 transactions; no ownership transfer is pending. At the block the signer set is empty, WCO has no supply, and the bridge holds no ETH, so the signed path is dormant until the owner adds signers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: getValidSignerCount has none (lines 88-110), only ecrecover.
- Ruled out: unused implementation: the address is not a proxy and was set up by its own constructor (chain id 1, parent chain id 171717, its own WCO token).
- Ruled out: path closed for good: no signer is set at the block, but the owner, an account with no code that has sent 92 transactions, can add signers with addSigner, so the path is dormant, not closed.
- Ruled out: a direct path: the WCO token mints and burns only on this bridge's call, and the bridge calls it only from the signed mint and burn; the owner's withdrawToken moves tokens the bridge holds, another act.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: the row names 4 addresses running this code, but the dossier lists no copies; nothing about another address is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

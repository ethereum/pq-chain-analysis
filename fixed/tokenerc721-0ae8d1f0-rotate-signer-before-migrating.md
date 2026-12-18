---
id: tokenerc721-0ae8d1f0-rotate-signer-before-migrating
format: 2
title: 'TokenERC721: replace the minter key before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the minter's account takes real code, and its admin can grant the role to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ae8d1f0463935e0cbcc16b7d4d698bc84cdca3f'
  name: TokenERC721
  code: verified
  code_url: https://etherscan.io/address/0x0ae8d1f0463935e0cbcc16b7d4d698bc84cdca3f#code
  copies: 80
  family: 26b322046794ed086ad70e7e2c347ae7
  admin: '0xa1c9f9efdca363baa33d960138c2b32fdce62594'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant MINTER_ROLE to another key with grantRole before the minter's account takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x0ae8d1f0463935e0cbcc16b7d4d698bc84cdca3f'
  has: 7348eff4014cd676b6590f4043d7ae22c3dac9335b5af4
  says: the address is a clone that delegate-calls the constant implementation 0x48eff4014cd676b6590f4043d7ae22c3dac9335b
  for:
  - name
- id: name
  source: '0x48eff4014cd676b6590f4043d7ae22c3dac9335b'
  file: contracts/prebuilts/token/TokenERC721.sol
  line: 50
  has: contract TokenERC721 is
  says: the implementation's verified contract is TokenERC721
  for:
  - name
- id: recover
  source: '0x48eff4014cd676b6590f4043d7ae22c3dac9335b'
  file: contracts/prebuilts/token/TokenERC721.sol
  line: 336
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the mint request's signer is recovered with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x48eff4014cd676b6590f4043d7ae22c3dac9335b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls ecrecover
  for:
  - what
- id: match
  source: '0x48eff4014cd676b6590f4043d7ae22c3dac9335b'
  file: contracts/prebuilts/token/TokenERC721.sol
  lines:
  - 186
  - 188
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: verify accepts only an unused request signed by a MINTER_ROLE holder
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x48eff4014cd676b6590f4043d7ae22c3dac9335b'
  file: contracts/prebuilts/token/TokenERC721.sol
  lines:
  - 215
  - 221
  has: address signer = verifyRequest(_req, _signature);
  says: mintWithSignature mints only after verifyRequest accepts the signature
  for:
  - what
- id: pay
  source: '0x48eff4014cd676b6590f4043d7ae22c3dac9335b'
  file: contracts/prebuilts/token/TokenERC721.sol
  lines:
  - 390
  - 401
  has: saleRecipient,
  says: collectPrice sends the price from the buyer to the sale recipient
  for:
  - what
  - whose
- id: sale-recipient
  call: '0x0ae8d1f0463935e0cbcc16b7d4d698bc84cdca3f'
  fn: primarySaleRecipient()(address)
  is: '0xa1c9f9efdca363baa33d960138c2b32fdce62594'
  says: the sale recipient is the admin and minter account
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ae8d1f0463935e0cbcc16b7d4d698bc84cdca3f'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: mintto
  source: '0x48eff4014cd676b6590f4043d7ae22c3dac9335b'
  file: contracts/prebuilts/token/TokenERC721.sol
  line: 197
  has: function mintTo(address _to, string calldata _uri) external nonReentrant onlyRole(MINTER_ROLE) returns (uint256)
    {
  says: a minter can mint directly without a signature
  for:
  - what
- id: grant
  source: '0x48eff4014cd676b6590f4043d7ae22c3dac9335b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  lines:
  - 151
  - 153
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole lets the role's admin give the role to another account
  for:
  - action
  - evidence-2
  - justification
- id: role-admin
  call: '0x0ae8d1f0463935e0cbcc16b7d4d698bc84cdca3f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: MINTER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x0ae8d1f0463935e0cbcc16b7d4d698bc84cdca3f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xa1c9f9efdca363baa33d960138c2b32fdce62594'
  says: the DEFAULT_ADMIN_ROLE holder is 0xa1c9…2594
  for:
  - action
  - evidence-2
  - justification
- id: minters
  call: '0x0ae8d1f0463935e0cbcc16b7d4d698bc84cdca3f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '1'
  says: one account holds MINTER_ROLE
  for:
  - what
- id: minter
  call: '0x0ae8d1f0463935e0cbcc16b7d4d698bc84cdca3f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0xa1c9f9efdca363baa33d960138c2b32fdce62594'
  says: the minter is the admin account 0xa1c9…2594
  for:
  - evidence-2
  - what
- id: minter-code
  code: '0xa1c9f9efdca363baa33d960138c2b32fdce62594'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the minter's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: no-pause
  selector: '0x48eff4014cd676b6590f4043d7ae22c3dac9335b'
  fn: paused()
  absent: true
  says: the implementation has no paused() function
  for:
  - what
- id: no-1271
  bytecode: '0x48eff4014cd676b6590f4043d7ae22c3dac9335b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x48eff4014cd676b6590f4043d7ae22c3dac9335b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ae8d1f0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenERC721 clone: signed minting is live and needs the one MINTER_ROLE holder, also the sole
    admin, who can grant the role to another key first. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Clone of TokenERC721: signed mint needs the one MINTER_ROLE holder, who is also sole admin and can grant the role to another key; live (no pause/cap). Checks back each part. PQ-17 INFORMATIONAL."
  claims: "70dd2e49ebe1d5511df0573bf838f938a700cb1fcc63fe6df70fd327e8f87dc8"
- who: "skylenet:T-01a26367-058b-7167-81c3-51dffd5c23e5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed mint recovers by ECDSA to the one MINTER_ROLE holder (recover, match, minter), who is also the sole admin and can grantRole another key (grant, role-admin); the minter holds a 7702 delegation (minter-code)"
  claims: "70dd2e49ebe1d5511df0573bf838f938a700cb1fcc63fe6df70fd327e8f87dc8"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signed mint's ECDSA recovery and minter-role check are read in the verified implementation, with the 7702-delegated minter and the direct mintTo checked"
  claims: "319c67a37a9aa87bb5d37204b208448930f9ad1148d3a2cc02f7ebf74777ed0f"
related: []
---

## What happens

It mints NFTs to buyers who bring a request its minter signed with ECDSA, and passes on their payment. Signed minting is live: one minter key is set and there is no pause. If that account takes real code its signatures are refused; its EIP-7702 delegation keeps working, and mintTo stays open to it.

## Evidence

- [verify](https://etherscan.io/address/0x48eff4014cd676b6590f4043d7ae22c3dac9335b#code) recovers the request's signer with ECDSA and accepts it only if it holds the minter role; the signer's account is never asked.
- [grantRole](https://etherscan.io/address/0x48eff4014cd676b6590f4043d7ae22c3dac9335b#code) lets the admin, who is also the only minter, give the role to another key.

## Reviewer notes

### Mechanism

The address is a 44-byte clone that delegate-calls the constant implementation 0x48eff401…335b (thirdweb's TokenERC721 prebuilt). mintWithSignature (TokenERC721.sol line 215) calls verifyRequest, which calls verify (lines 186-188): recoverAddress hashes the EIP-712 request and recovers it with OpenZeppelin's ECDSA library, which calls ecrecover; verify accepts only an unused uid and a signer holding MINTER_ROLE. verifyRequest then checks the request's time window and recipient, mints, and collectPrice forwards the price from the buyer to the platform fee recipient and the sale recipient. MINTER_ROLE's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin is zero), so a DEFAULT_ADMIN_ROLE holder can grantRole or revokeRole it. At the block the only DEFAULT_ADMIN_ROLE and only MINTER_ROLE member is 0xa1c9…2594, an account holding an EIP-7702 delegation, which still recovers under EIP-8151. It is also the primary sale recipient. A minter can mint without a signature through mintTo, but that path collects no price from a buyer.

### Checks

- Header facts: this address alone, at block 26,438,999; 80 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither isValidSignature selector is in the implementation's code, and verify has no such branch (lines 186-188).
- Ruled out: a closed path: the minter key is set and held by a live account with a delegation, not real code; the code has no pause; each request carries its own time window, and no supply cap exists in the signed path.
- Ruled out: an unused address: this clone was initialized (name, admin and minter set) and has minted one token (nextTokenIdToMint is 1).
- Ruled out: a trusted forwarder routing around the key: a forwarder relays a call as the account whose request it carries, so it cannot replace the minter; the forwarder list is not enumerable without logs and was not read.
- Ruled out: other copies of this code (80 addresses in the family): each has its own state and is its own row.
- Ruled out: the tool read no proxy: the address is a 44-byte clone whose code delegate-calls 0x48eff4014cd676b6590f4043d7ae22c3dac9335b (bytecode check), and a clone has no slot or call that returns that address, so proxy_of is not stated as a header fact.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

---
id: erc721atransactor-76da0986-rotate-signer-before-migrating
format: 2
title: NFT sale stops if its signer key moves to real code before rotating
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key moves to real code, and the admin multisig can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  name: ERC721ATransactor
  code: verified
  code_url: https://etherscan.io/address/0x76da0986bed8eb2c6cd20348972c586036ffa6cf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  file: contracts/libs/ERC721ASignatureLib.sol
  lines:
  - 31
  - 32
  has: bytes32 messageHash = hash.toEthSignedMessageHash(); return messageHash.recover(self.signature);
  says: the purchase signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  file: contracts/transactors/store/ERC721ATransactor.sol
  line: 70
  has: address signer = buy.getSigner(msg.sender, address(this), _getChainId());
  says: buyTokens recovers the signer of the purchase
  for:
  - evidence-1
  - what
- id: role
  source: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  file: contracts/transactors/store/ERC721ATransactor.sol
  line: 71
  has: require(hasRole(SIGNER_ROLE, signer), "!signer");
  says: the recovered address must hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  file: contracts/transactors/store/ERC721ATransactor.sol
  line: 88
  has: ERC721ASource(nft).safeMint(msg.sender, buy.amount);
  says: a valid purchase mints NFTs to the buyer
  for:
  - what
- id: nftname
  call: '0xd393a01ada4a45147091ec521598534a7c120f16'
  fn: name()(string)
  is: 'Fief Avatars: High Fantasy'
  says: 'the NFT this contract mints is Fief Avatars: High Fantasy'
  for:
  - what
- id: nftaddr
  call: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  fn: nft()(address)
  is: '0xd393a01ada4a45147091ec521598534a7c120f16'
  says: the NFT contract this transactor mints
  for:
  - notes
- id: minter
  call: '0xd393a01ada4a45147091ec521598534a7c120f16'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  is: true
  says: this contract holds the minter role on the NFT
  for:
  - what
- id: signer-count
  call: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: one key holds the signer role
  for:
  - notes
- id: signer
  call: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  is: '0x26e0a0e73fd621acded59d00df082d10993079b5'
  says: the signer key
  for:
  - notes
- id: signer-eoa
  code: '0x26e0a0e73fd621acded59d00df082d10993079b5'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: admin
  call: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a'
  says: the Safe holds the admin role
  for:
  - action
  - evidence-2
- id: admin-count
  call: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds the admin role
  for:
  - notes
- id: role-admin
  call: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role governs the signer role
  for:
  - notes
- id: safe
  call: '0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin is a multisig needing 2 signatures
  for:
  - evidence-2
- id: grant
  call: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  from: '0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  is: ''
  says: grantRole(SIGNER_ROLE, new key) from the admin multisig succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  call: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  from: '0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a'
  data: '0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f7000000000000000000000000026e0a0e73fd621acded59d00df082d10993079b5'
  is: ''
  says: revokeRole(SIGNER_ROLE, current signer) from the admin multisig succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: grant-other
  call: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  from: '0x8cb17503d8e0699cc85ca36511be404a54b2ac66'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: is missing role
  says: a configurator that is not admin cannot grant the signer role
  for:
  - notes
- id: paused
  call: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: unpause
  call: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  from: '0x8cb17503d8e0699cc85ca36511be404a54b2ac66'
  data: '0x3f4ba83a'
  is: ''
  says: a configurator can unpause at the block
  for:
  - notes
- id: window
  call: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  fn: secondsToBuy()(uint256)
  is: 150
  says: a purchase signature is accepted for 150 seconds after its timestamp
  for:
  - notes
- id: no1271
  selector: '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x76da0986bed8eb2c6cd20348972c586036ffa6cf'
  is: 0
  says: the contract holds no WETH
  for:
  - notes
- id: signer-nonce
  nonce: '0x26e0a0e73fd621acded59d00df082d10993079b5'
  is: 0
  says: the signer key has sent no transaction by the block
  for:
  - notes
- id: safe-version
  call: '0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a'
  fn: VERSION()(string)
  is: 1.3.0
  says: the admin is a Safe 1.3.0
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
- who: r-76da0986, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): ERC721A transactor sale checks each purchase with ECDSA against
    one signer-role key; the admin Safe can grant and revoke the role (calls pass at the block). Paused, but a configurator
    can unpause; 325 of 1,200 minted. whose and project empty. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored signer, role, admin list or owner, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "db3a5f860fbefe0f7bfd897de70231febf7789f727686df70aa6ae4654c094f5"
related: []
---

## What happens

This contract mints Fief Avatars: High Fantasy NFTs to buyers who bring a purchase signed with ECDSA by a key holding its signer role. If that key's account moves to real code, purchases fail until the admin multisig grants the role to a new key. It is paused at this block.

## Evidence

- [buyTokens](https://etherscan.io/address/0x76da0986bed8eb2c6cd20348972c586036ffa6cf#code) recovers the purchase signature with ECDSA and requires the signer role.
- The [admin multisig](https://etherscan.io/address/0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a) holds the admin role and can grant and revoke the signer role.

## Reviewer notes

### Mechanism

buyTokens (ERC721ATransactor.sol lines 59-99) checks the buyer is the signed sender, recovers the signer from an eth_sign hash of the purchase with OpenZeppelin ECDSA (ERC721ASignatureLib.sol line 32, ecrecover at ECDSA.sol line 157), requires hasRole(SIGNER_ROLE, signer) (line 71), marks the signer's nonce used, takes payment to the multisig and calls safeMint on the NFT clone, where this contract holds MINTER_ROLE. SIGNER_ROLE's admin is DEFAULT_ADMIN_ROLE, held only by a Safe 1.3.0 with a threshold of 2; grantRole and revokeRole from it succeed at the block. The single signer is an account with no code and nonce 0. The contract is paused; a configurator (the Safe or another account) can unpause it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector and buyTokens calls only ECDSA recover.
- Ruled out: a signature another party holds and relies on: a purchase signature is valid only for secondsToBuy, 150 seconds, after its timestamp, so the signer can stop new sales by not signing; no rated finding.
- Ruled out: path closed for good: the contract is paused, but a configurator can call unpause at the block, and the signer role is held by an account.
- Ruled out: the contract holds 0 ETH and 0 WETH at the block; payments go to the multisig in the same call.
- Ruled out: fixed gas: the recovery is OpenZeppelin ECDSA's ecrecover with all gas forwarded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

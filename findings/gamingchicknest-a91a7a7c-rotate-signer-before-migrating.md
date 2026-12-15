---
id: gamingchicknest-a91a7a7c-rotate-signer-before-migrating
format: 2
title: Avatar claims stop if the signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  name: GamingChickNest
  code: verified
  code_url: https://etherscan.io/address/0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff#code
  copies: 1
  upgradeable: 'no'
  admin: '0x53856387e3d8226297969c17a919b16be840c870'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner1 and setSigner2 before the signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  file: GamingChickNest.sol
  line: 266
  has: address _signer = recover(hash2, signature);
  says: claim recovers the signer of the order with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  file: GamingChickNest.sol
  line: 267
  has: require(_signer == signer1 || _signer == signer2, "invalid signer");
  says: the recovered address must be signer1 or signer2
  for:
  - evidence-1
  - justification
  - what
- id: prim
  source: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  file: GamingChickNest.sol
  line: 429
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: len65
  source: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  file: GamingChickNest.sol
  line: 390
  has: if (signature.length != 65) {
  says: only a 65-byte signature is accepted
  for:
  - what
- id: mint
  source: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  file: GamingChickNest.sol
  line: 280
  has: headPortrait721Interface.mint(msg.sender, nftTokenId, attribute);
  says: a valid claim mints an avatar to the caller
  for:
  - what
- id: setters
  source: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  file: GamingChickNest.sol
  lines:
  - 223
  - 229
  has: function setSigner1(address _signer) public onlyOwner{ signer1 = _signer; } function setSigner2(address _signer)
    public onlyOwner{ signer2 = _signer; }
  says: the owner replaces either signer
  for:
  - action
  - evidence-1
  - justification
- id: onlyowner
  source: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  file: GamingChickNest.sol
  line: 91
  has: require(msg.sender == owner,"onlyOwner");
  says: onlyOwner admits the owner alone
  for:
  - action
  - evidence-1
- id: signer1
  call: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  fn: signer1()(address)
  is: '0xd5f6cfca09240650af7c4e46e7337cda495fdfd7'
  says: signer1 at the block
  for:
  - what
- id: signer2
  call: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  fn: signer2()(address)
  is: '0xd5f6cfca09240650af7c4e46e7337cda495fdfd7'
  says: signer2 is the same key
  for:
  - what
- id: signercode
  code: '0xd5f6cfca09240650af7c4e46e7337cda495fdfd7'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  fn: owner()(address)
  is: '0x53856387e3d8226297969c17a919b16be840c870'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - justification
- id: admin
  call: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  fn: admin()(address)
  is: '0x53856387e3d8226297969c17a919b16be840c870'
  says: the admin is the same account as the owner
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0x53856387e3d8226297969c17a919b16be840c870'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownerlive
  nonce: '0x53856387e3d8226297969c17a919b16be840c870'
  min: 29
  says: the owner has sent at least 29 transactions
  for:
  - action
  - justification
- id: count
  call: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  fn: aleadyClaimCount()(uint256)
  is: 0
  says: no signed claim has gone through
  for:
  - notes
- id: cap
  call: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  fn: maxClaimCount()(uint256)
  is: 20
  says: signed claims are capped at 20
  for:
  - notes
- id: capsetter
  source: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  file: GamingChickNest.sol
  line: 203
  has: function updateMaxClaimCount(uint256 _maxClaimCount) public onlyAdmin{
  says: the admin can change the cap
  for:
  - notes
- id: onlyadmin
  source: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  file: GamingChickNest.sol
  line: 101
  has: require(msg.sender == admin || msg.sender == owner,"onlyAdmin");
  says: onlyAdmin admits the admin or the owner
  for:
  - evidence-2
- id: getattr
  call: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  fn: getAttributes(uint256)((uint32,uint32,uint32,uint32,uint32,uint32,uint32,uint32,uint256))
  args:
  - 1
  reverts_with: '0x4e487b710000000000000000000000000000000000000000000000000000000000000012'
  says: getAttributes, which every claim runs, divides by the empty clothes list and reverts
  for:
  - evidence-2
  - what
- id: clothes
  call: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  fn: clothes(uint256)(uint256)
  args:
  - 0
  reverts: true
  says: the clothes list has no first entry
  for:
  - evidence-2
- id: modulo
  source: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  file: GamingChickNest.sol
  line: 328
  has: uint256 clothesIndex = random1 % clothes.length;
  says: getAttributes takes a remainder by the clothes count
  for:
  - evidence-2
- id: initclothes
  source: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  file: GamingChickNest.sol
  lines:
  - 211
  - 217
  has: function initClothes(uint256[] memory _clothes) public onlyAdmin{ clothes = _clothes; } function updateClothes(uint256
    _clothes) public onlyAdmin{
  says: the admin can fill the clothes list
  for:
  - evidence-2
  - what
- id: sim-today
  call: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  data: '0x7b4d3391000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000411aa9e19fc7f543729f07859eedcede92c0a296ea2fc153b3da0796e2ed4022875a689f270e98756be01167a4cfecd3e9b74216bc52fb56a870c8c0bbd909f0b11b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0x4e487b710000000000000000000000000000000000000000000000000000000000000012'
  says: a correctly signed claim (signer stubbed to a test key) reverts at the block on the empty clothes list
  for:
  - evidence-2
  - what
- id: sim-dev
  call: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  data: '0x7b4d3391000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041fdce5877ded18ec8d6caee4e9f229183202d2d0f0c089331bc89fa462da76cd078385ae3ce5680c86cfcf40db838e1d48eb93b45f22dee7b25ac76c9e7fcc4741b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2a8': '0x00000000000000000000000000000000000000000000000000000000000f6ec8'
  reverts_with: onlyDev
  says: with clothes filled too, the claim reverts because the avatar contract refuses this contract as minter
  for:
  - evidence-3
  - what
- id: sim-open
  call: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  data: '0x7b4d3391000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041fdce5877ded18ec8d6caee4e9f229183202d2d0f0c089331bc89fa462da76cd078385ae3ce5680c86cfcf40db838e1d48eb93b45f22dee7b25ac76c9e7fcc4741b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2a8': '0x00000000000000000000000000000000000000000000000000000000000f6ec8'
    '0x463d51d36b740e6073e2349c94157094f154d4fb':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x000000000000000000000000a91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  is: 0x
  says: with clothes filled and this contract named dev of the avatar contract, the signed claim succeeds
  for:
  - evidence-3
  - what
- id: nft
  call: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  fn: headPortrait721()(address)
  is: '0x463d51d36b740e6073e2349c94157094f154d4fb'
  says: the avatar contract this one mints on
  for:
  - evidence-3
- id: nftmint
  source: '0x463d51d36b740e6073e2349c94157094f154d4fb'
  file: GamingChick.sol
  line: 1202
  has: require(msg.sender == dev || msg.sender == owner,"onlyDev");
  says: the avatar contract mints only for its dev or owner
  for:
  - evidence-3
- id: nftmintfn
  source: '0x463d51d36b740e6073e2349c94157094f154d4fb'
  file: GamingChick.sol
  line: 1286
  has: function mint(address user, uint256 tokenId, Attribute memory attribute) public onlyDev{
  says: mint is onlyDev
  for:
  - evidence-3
- id: nftdev
  call: '0x463d51d36b740e6073e2349c94157094f154d4fb'
  fn: dev()(address)
  is: '0x3765ed5cfcdacc0df30768b518597df74ae11c5b'
  says: the avatar contract's dev is another address
  for:
  - evidence-3
  - what
- id: nftowner
  call: '0x463d51d36b740e6073e2349c94157094f154d4fb'
  fn: owner()(address)
  is: '0xc347ec75c59c180e44d720ed2464bbdded10cd11'
  says: the avatar contract's owner
  for:
  - evidence-3
  - what
- id: nftsetdev
  source: '0x463d51d36b740e6073e2349c94157094f154d4fb'
  file: GamingChick.sol
  line: 1235
  has: function setDev(address newDev) public onlyOwner {
  says: the avatar contract's owner names its dev
  for:
  - evidence-3
  - what
- id: adminmint
  source: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  file: GamingChickNest.sol
  line: 289
  has: function claimOfAdmin(address user, uint256 _tokenId) public onlyAdmin{
  says: the admin mints to any user without a signature
  for:
  - notes
- id: gas
  bytecode: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  has: 6001868686866040516000815260200160405260405161173e9493929190611c82565b6020604051602081039080840390855afa
  says: the call to precompile 1 passes all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: erc1271
  selector: '0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a91a7a7c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: dormant PQ-17 notice; both signer slots hold one key, owner''s setSigner1/2 write what claim reads;
    claimOfAdmin is admin-only, so not PQ-19; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers via ecrecover and requires stored signer1/signer2 (lines 266-267, setters 223-229); dormant state settled by sim-today, sim-dev and sim-open at the block"
  claims: "cfdbb330c7431d06f82766c94cf6217924ff43239a391f33ec679041a08d35f9"
related: []
---

## What happens

Callers claim GamingChick avatars with an order signed by one stored key, checked with ECDSA. Claims are dormant: the clothes list is empty and the avatar contract refuses to let it mint; its admin and the avatar owner can reopen them. A signer with real code would then fail.

## Evidence

- [claim](https://etherscan.io/address/0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff#code) recovers the signer with ECDSA and requires signer1 or signer2; the owner replaces them with setSigner1 and setSigner2.
- [getAttributes](https://etherscan.io/address/0xa91a7a7c51ab928eb16d4dc77ac6a628e0e16aff#code), run by every claim, reverts at the block on the empty clothes list; the admin fills it with initClothes.
- [GamingChick](https://etherscan.io/address/0x463d51d36b740e6073e2349c94157094f154d4fb#code) mints only for its dev or owner; its owner can name this contract dev with setDev.

## Reviewer notes

### Mechanism

batchClaim (lines 247-254) checks aleadyClaimCount plus the batch against maxClaimCount (0 of 20 used at the block; the admin changes the cap with updateMaxClaimCount) and runs claim per order. claim (lines 256-287) hashes this address, msg.sender, orderId and tokenId with the eth_sign prefix, recovers a 65-byte signature with ecrecover and requires signer1 or signer2; both hold the same key, an account without code. It then builds attributes with getAttributes, which takes a remainder by the clothes count (line 328) and reverts while the list is empty, and calls mint on GamingChick, which admits only its dev or owner. Simulations at the block with the signer stubbed to a test key: the claim reverts on the empty list; with clothes filled it reverts with onlyDev; with clothes filled and this contract named dev it succeeds. The owner (also the admin, an account with at least 29 transactions) replaces signers with setSigner1 and setSigner2 and fills clothes with initClothes; GamingChick's owner can name this contract dev with setDev. claimOfAdmin lets the admin mint to any user without a signature, an admin act that does not serve claimants.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the isValidSignature selector is absent and recover takes only 65-byte signatures (line 390).
- Ruled out: a fixed gas amount for the recovery: the compiled call to precompile 1 passes all remaining gas.
- Ruled out: a closed path: simulations show the signed claim succeeds once the clothes list is filled and GamingChick names this contract dev, both done by live setters.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

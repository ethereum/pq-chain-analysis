---
id: redeemnft-b804856b-fixed-signer
format: 2
title: RedeemNft redemptions stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the fixed signer takes real code; users submit its ECDSA voucher and cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  name: RedeemNft
  code: verified
  code_url: https://etherscan.io/address/0xb804856b21c57022ca7a5b586ac35d7b06d41f65#code
  copies: 1
  upgradeable: 'no'
  admin: '0x800777feca205029d507982e98139ae219f5fe22'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new contract with a new signer, before the signer
  migrates.
evidence_level: source
checks:
- id: signer-slot
  storage: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  slot: 3
  is: '0x0000000000000000000000f41f1c3d48bb18b0624a38cadc63f3134a65c23e00'
  says: slot 3 holds the signer 0xf41f1c3d48bb18b0624a38cadc63f3134a65c23e and a zero locked byte
  for:
  - action
  - what
- id: locked-false
  call: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  fn: locked()(bool)
  is: false
  says: locked() is false at the block, so the redemption lock is clear
  for:
  - evidence-3
  - what
- id: system-code
  code: '0xf41f1c3d48bb18b0624a38cadc63f3134a65c23e'
  is: empty
  says: the signer account has no code at the block, so its ECDSA signatures recover today
  for:
  - action
  - evidence-3
  - justification
  - what
- id: system-nonce
  nonce: '0xf41f1c3d48bb18b0624a38cadc63f3134a65c23e'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - notes
- id: owner
  call: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  fn: owner()(address)
  is: '0x800777feca205029d507982e98139ae219f5fe22'
  says: owner() is the contract's owner at the block
  for:
  - notes
- id: owner-code
  code: '0x800777feca205029d507982e98139ae219f5fe22'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner account is an EIP-7702 delegation to its implementation
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: constructor
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  line: 1034
  has: systemAddress = _systemAddress;
  says: the constructor sets systemAddress once
  for:
  - action
  - evidence-1
  - what
- id: signer-decl
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  line: 1031
  has: address private systemAddress;
  says: the signer is stored in a private variable with no getter
  for:
  - what
- id: match
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  line: 1077
  has: return systemAddress == hash.toEthSignedMessageHash().recover(signature);
  says: matchSigner compares the ECDSA recovery of the signed hash with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  line: 660
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: empty
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  lines:
  - 661
  - 662
  has: if (signer == address(0)) {
  says: an empty ecrecover answer is read as address zero and rejected
  for:
  - justification
  - what
- id: revert
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  line: 530
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature on an empty answer'
  for:
  - evidence-3
  - justification
  - what
- id: redeem-public
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  line: 1060
  has: function redeemReward(
  says: redeemReward is public, so the redeeming user sends the call
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: redeem-check
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  line: 1061
  has: require(matchSigner(hash, signature), "Please redeem through the website");
  says: redemption first requires the signature to match the signer
  for:
  - what
- id: nonce
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  line: 1062
  has: require(!_usedNonces[nonce], "Invalid hash");
  says: a nonce can be used once; this is a replay mark, not a pause
  for:
  - notes
- id: hash-bind
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  line: 1063
  has: require(hashTransaction(msg.sender, numberOfTokens, nonce) == hash, "Failed hash");
  says: the signed hash binds the caller, the token count and the nonce
  for:
  - notes
- id: lock-check
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  line: 1064
  has: require(locked == false, "Cannot redeem NFT at this moment");
  says: redemption requires the lock to be false
  for:
  - notes
- id: transfer
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  line: 1072
  has: IERC721(_nftAddress).transferFrom(address(this), msg.sender, _tokenId);
  says: a valid redemption sends the NFT from the contract to the caller
  for:
  - evidence-2
  - what
  - whose
- id: deposit
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  line: 1044
  has: IERC721(_nftAddress).transferFrom(msg.sender, address(this), _tokenIds[i]);
  says: users deposit NFTs into the contract from their own accounts
  for:
  - evidence-2
  - what
  - whose
- id: withdraw
  source: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  file: RedeemNft.sol
  line: 1048
  has: function withdrawNFT(address _nftAddress, uint256[] memory _tokenIds) public onlyOwner {
  says: the owner can withdraw held NFTs through withdrawNFT
  for:
  - notes
- id: bad-sig
  call: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  fn: redeemReward(address,uint256,uint256,string,bytes32,bytes)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 1
  - '1'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a bad signature makes redeemReward revert with ECDSA: invalid signature'
  for:
  - evidence-3
- id: no-setter
  selector: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  fn: setSystemAddress(address)
  absent: true
  says: the runtime code has no setSystemAddress function
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - action
  - evidence-2
  - what
- id: impl-slot
  storage: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0xb804856b21c57022ca7a5b586ac35d7b06d41f65'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature function
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b804856b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RedeemNft (verified, not a proxy): redeemReward is public, binds msg.sender and recovers the voucher
    with ECDSA; the recovered address must equal the fixed signer stored in slot 3, set only in the constructor
    (no setter or upgrade, no ERC-1271), which reverts on an empty recovery. PQ-17 fixed-signer, INFORMATIONAL,
    impact liveness, unfixed: third-party, whose users: users submit the voucher and cannot make the signer vouch;
    if the signer''s account takes real code redemptions fail. The path is live at the block (locked() false, no
    pause or cap), the signer 0xf41f...c23e has no code and nonce 0, the contract holds no ETH and the owner can
    withdraw held NFTs but cannot replace the signer. Refuter agreed with no objection; no correction by the reader.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: RedeemNft sends a deposited NFT to the caller on a voucher from the fixed constructor signer; if it takes real code recovery reverts for users, who cannot make it vouch; the path is live; checks pass."
  claims: "33ebcca72664d9b584a38472c6bb2d496ed742fd9c409c69fc32e3f5e782dcaa"
related: []
---

## What happens

RedeemNft gives a deposited NFT to the user who submits the fixed signer's ECDSA signature. The signer is fixed in the constructor, with no setter. If it takes real code, recovery reverts and users cannot redeem or make it vouch; the path is live at the block. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xb804856b21c57022ca7a5b586ac35d7b06d41f65#code) compares the ECDSA recovery of the redemption hash with the signer address set in the constructor.
- [redeemReward](https://etherscan.io/address/0xb804856b21c57022ca7a5b586ac35d7b06d41f65#code) is public and sends the deposited NFT to the caller; the signer has no setter and the contract has no upgrade path.
- The [contract](https://etherscan.io/address/0xb804856b21c57022ca7a5b586ac35d7b06d41f65#code) holds no ETH at the block, locked is false, and the signer account has no code; a failed recovery reverts with "ECDSA: invalid signature".

## Reviewer notes

### Mechanism

RedeemNft (RedeemNft.sol lines 1019-1101) stores the signer in private systemAddress (line 1031), assigned only in the constructor (line 1034). redeemReward (lines 1060-1074) is public: it requires matchSigner(hash, signature) (1061), a fresh nonce (1062), hashTransaction(msg.sender, numberOfTokens, nonce) == hash (1063) and locked == false (1064), then marks the nonce used, removes the tokenId from NFTs[_nftAddress].tokenIds and transfers the NFT to msg.sender (1072). matchSigner (1076-1078) returns systemAddress == hash.toEthSignedMessageHash().recover(signature). ECDSA.tryRecover calls ecrecover (660), turns an empty answer into address(0) (661-662) and _throwError reverts with "ECDSA: invalid signature" (530). Under EIP-8151 an account with real code recovers nothing, so signatures of a signer with real code make redeemReward revert; an EIP-7702 delegation still recovers. systemAddress has no setter and the contract has no proxy or upgrade; withdrawNFT (1048-1058) lets the owner take held NFTs but cannot change the signer. Users call redeemReward and cannot make the signer vouch, so unfixed: third-party. At the block the signer 0xf41f1c3d48bb18b0624a38cadc63f3134a65c23e has no code and nonce 0, locked() is false and no ETH is held.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: matchSigner compares only the ECDSA recovery (line 1077), and the code has no isValidSignature selector.
- Ruled out: a setter or upgrade: systemAddress is assigned only at line 1034 in the constructor; no setSystemAddress or upgradeTo selector, and the EIP-1967 slot is zero.
- Ruled out: a pause, cap or window: locked() is false and locked is set and cleared in the same call (lines 1049-1057, 1064-1073); _usedNonces is per nonce; no function pauses redemptions.
- Ruled out: a direct path for a user to take an NFT: withdrawNFT is onlyOwner and sends NFTs to the owner (line 1055); depositNFT only adds NFTs from msg.sender (line 1044); no other function moves them out.
- Ruled out: a zero or coded signer: slot 3 holds 0xf41f1c3d48bb18b0624a38cadc63f3134a65c23e with a zero locked byte; the signer's code is empty at the block and its nonce is 0.
- Ruled out: a fixed gas amount: matchSigner calls ECDSA.recover, which calls ecrecover with all remaining gas (line 660); no gas constant in the contract.
- Ruled out: NFT holdings: the contract holds no ETH at the block; it emits no deposit event and the dossier lists no token, so the card claims no holdings; depositNFT is open.
- Ruled out: the owner: owner() is 0x800777feca205029d507982e98139ae219f5fe22, an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b; withdrawNFT moves held NFTs to the owner and cannot replace the signer.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.

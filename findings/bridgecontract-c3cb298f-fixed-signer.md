---
id: bridgecontract-c3cb298f-fixed-signer
format: 2
title: "Users' CHORD NFTs lock if the bridge's fixed key takes real code"
status: confirmed
severity: CRITICAL
justification: "If the key takes real code, users' NFTs held for this bridge lock; no function returns them or replaces the key."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  name: BridgeContract
  code: verified
  code_url: https://etherscan.io/address/0xc3cb298f39765c7356a918eda1b20a5b1bd26616#code
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Return users' NFTs, or approve a bridge with a replaceable signer, before the hot wallet's account takes real code."
evidence_level: source
checks:
- id: user-deposit
  tx: "0x6780fb4e857609d49705c48d8718db737db1906c5c273030141db5e44ee47e14"
  to: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  ok: true
  says: "a user minted an NFT through the bridge, which passed it on to the hot wallet"
  for:
  - what
  - justification
  - notes
- id: hotwallet
  source: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  file: contracts/Bridge.sol
  line: 15
  has: address constant hotwallet = address(0x1B933949Ff99A9ce9f0Fe43a3C5Bf6a56c9eA705);
  says: the signer is the constant hot-wallet address 0x1B933949...eA705 fixed at line 15
  for:
  - action
  - evidence-1
  - justification
  - what
- id: hash
  source: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  file: contracts/Bridge.sol
  line: 37
  has: bytes32 _hash = keccak256(abi.encodePacked(_prefix, msg.sender, _requestID, _tokenID));
  says: the signed hash covers the caller, so a signature is bound to the address that submits it
  for:
  - notes
- id: recover
  source: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  file: contracts/Bridge.sol
  line: 38
  has: address signer = ecrecover(_hash, _v, _r, _s);
  says: each signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  file: contracts/Bridge.sol
  line: 40
  has: require(hotwallet == signer, "bad-signer");
  says: the recovered address must equal the constant hot-wallet address or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  file: contracts/Bridge.sol
  lines:
  - 94
  - 104
  has: function withdraw(
  says: withdraw runs the isSigned check and transfers a token from the hot wallet to the caller
  for:
  - justification
  - what
- id: withdraw-transfer
  source: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  file: contracts/Bridge.sol
  line: 102
  has: IERC721(contr).transferFrom(hotwallet, msg.sender, tokenID);
  says: withdraw calls the NFT contract to transfer the hot wallet's token to the caller
  for:
  - evidence-3
  - what
- id: lazywithdraw
  source: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  file: contracts/Bridge.sol
  lines:
  - 106
  - 116
  has: function lazyWithdraw(
  says: lazyWithdraw runs the isSigned check and mints a token to the caller
  for:
  - justification
  - what
- id: lazywithdraw-mint
  source: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  file: contracts/Bridge.sol
  line: 114
  has: uint256 tokenID = IERC721(contr).mint(msg.sender, tokenURI);
  says: lazyWithdraw calls the NFT contract to mint a token to the caller
  for:
  - what
- id: code-constant
  bytecode: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  has: 731b933949ff99a9ce9f0fe43a3c5bf6a56c9ea705
  says: the runtime code embeds the hot-wallet address 0x1B933949...eA705 as a constant
  for:
  - evidence-1
  - what
- id: no-proxy
  storage: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so the address is not a proxy
  for:
  - admin
  - what
- id: admin-slot
  storage: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is zero
  for:
  - admin
- id: no-owner
  selector: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  fn: owner()
  absent: true
  says: the runtime has no owner() function
  for:
  - action
  - admin
  - justification
  - what
- id: no-setter
  selector: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  fn: setSigner(address)
  absent: true
  says: the runtime has no setSigner(address) function
  for:
  - action
  - admin
  - justification
  - what
- id: no-upgrade
  selector: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo(address) function
  for:
  - action
  - admin
  - justification
  - what
- id: no-1271
  selector: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 isValidSignature(bytes32,bytes) function
  for:
  - what
- id: hotwallet-code
  code: '0x1b933949ff99a9ce9f0fe43a3c5bf6a56c9ea705'
  is: empty
  says: the hot-wallet account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: hotwallet-nonce
  nonce: '0x1b933949ff99a9ce9f0fe43a3c5bf6a56c9ea705'
  is: 4
  says: the hot-wallet account has sent 4 transactions
  for:
  - evidence-2
- id: contr-name
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: name()(string)
  is: CHORD NFT
  says: the NFT contract this bridge calls is CHORD NFT
  for:
  - evidence-2
- id: contr-supply
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: totalSupply()(uint256)
  is: 8
  says: the CHORD NFT collection has 8 tokens at the block
  for:
  - evidence-2
- id: contr-owner
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: owner()(address)
  is: '0x1b933949ff99a9ce9f0fe43a3c5bf6a56c9ea705'
  says: the hot wallet owns the CHORD NFT contract
  for:
  - evidence-2
- id: contr-holds
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1b933949ff99a9ce9f0fe43a3c5bf6a56c9ea705'
  is: 8
  says: the hot wallet holds all 8 CHORD NFTs
  for:
  - evidence-2
- id: bridge-nfts
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  is: 0
  says: the bridge holds no CHORD NFTs
  for:
  - evidence-3
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  is: '0'
  says: the bridge holds no ETH at the block
  for:
  - evidence-3
- id: not-approved-all
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x1b933949ff99a9ce9f0fe43a3c5bf6a56c9ea705'
  - '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  is: false
  says: the hot wallet has not approved the bridge to move all its NFTs
  for:
  - evidence-3
  - what
- id: not-approved-0
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: getApproved(uint256)(address)
  args:
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: token 0 has no approved operator at the block
  for:
  - evidence-3
  - what
- id: not-approved-1
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: getApproved(uint256)(address)
  args:
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: token 1 has no approved operator at the block
  for:
  - evidence-3
  - what
- id: not-approved-2
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: getApproved(uint256)(address)
  args:
  - 2
  is: '0x0000000000000000000000000000000000000000'
  says: token 2 has no approved operator at the block
  for:
  - evidence-3
  - what
- id: not-approved-3
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: getApproved(uint256)(address)
  args:
  - 3
  is: '0x0000000000000000000000000000000000000000'
  says: token 3 has no approved operator at the block
  for:
  - evidence-3
  - what
- id: not-approved-4
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: getApproved(uint256)(address)
  args:
  - 4
  is: '0x0000000000000000000000000000000000000000'
  says: token 4 has no approved operator at the block
  for:
  - evidence-3
  - what
- id: not-approved-5
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: getApproved(uint256)(address)
  args:
  - 5
  is: '0x0000000000000000000000000000000000000000'
  says: token 5 has no approved operator at the block
  for:
  - evidence-3
  - what
- id: not-approved-6
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: getApproved(uint256)(address)
  args:
  - 6
  is: '0x0000000000000000000000000000000000000000'
  says: token 6 has no approved operator at the block
  for:
  - evidence-3
  - what
- id: not-approved-7
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: getApproved(uint256)(address)
  args:
  - 7
  is: '0x0000000000000000000000000000000000000000'
  says: token 7 has no approved operator at the block
  for:
  - evidence-3
  - what
- id: transfer-reverts
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: transferFrom(address,address,uint256)
  args:
  - '0x1b933949ff99a9ce9f0fe43a3c5bf6a56c9ea705'
  - '0x000000000000000000000000000000000000dead'
  - 0
  from: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  reverts_with: 'ERC721: transfer caller is not owner nor approved'
  says: the NFT contract refuses the bridge's transfer of the hot wallet's token 0
  for:
  - evidence-3
  - what
- id: withdraw-reverts
  call: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  fn: withdraw(uint256,uint256,bytes32,bytes32,uint8)
  args:
  - 1
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 27
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: bad-signer
  says: withdraw reverts with bad-signer when the signature does not recover the hot wallet
  for:
  - notes
- id: lazywithdraw-reverts
  call: '0xc3cb298f39765c7356a918eda1b20a5b1bd26616'
  fn: lazyWithdraw(uint256,string,bytes32,bytes32,uint8)
  args:
  - 1
  - x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 27
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: bad-signer
  says: lazyWithdraw reverts with bad-signer when the signature does not recover the hot wallet
  for:
  - notes
- id: contr-transfer-source
  source: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  file: contracts/token.sol
  lines:
  - 414
  - 416
  has: 'require(_isApprovedOrOwner(msg.sender, tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: the NFT contract's transferFrom moves a token only for its owner or an approved operator
  for:
  - what
- id: approve-source
  source: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  file: contracts/token.sol
  lines:
  - 404
  - 408
  has: function setApprovalForAll(address operator, bool approved) public virtual override {
  says: the token owner can approve an operator on the NFT contract, which would open withdraw
  for:
  - notes
- id: contr-mint-source
  source: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  file: contracts/token.sol
  lines:
  - 504
  - 507
  has: function mint(address to, string calldata tokenURI) external returns(uint256) {
  says: the NFT contract's mint has no access control
  for:
  - notes
- id: contr-mint-call
  call: '0x69db89ceb4a4c3f4240349d5ce98c16debc047e8'
  fn: mint(address,string)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  - x
  from: '0x000000000000000000000000000000000000dead'
  is: 8
  says: a call to the NFT contract's mint from an unrelated address returns token id 8
  for:
  - notes
- id: eip8151-ref
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns empty output for an account with real code, keeps EIP-7702 delegations and lets its own
    code vouch
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-c3cb298f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CHORD bridge 0xc3cb298f: withdraw and lazyWithdraw take an ECDSA signature that must recover to a
    fixed hot-wallet constant; no function replaces the key, no ERC-1271 path exists, and the bridge has no owner,
    setter or upgrade. Migration notice (PQ-17, INFORMATIONAL, impact liveness, unfixed third-party): if the hot
    wallet''s account takes real code both functions revert, and users who submit its signed vouchers lose while
    the signer keeps its tokens; the hot wallet has not approved the bridge, so withdraw already reverts today.
    Fix: keep the hot-wallet account an EOA or an EIP-7702 delegation, or deploy a new bridge with a new signer,
    before it takes real code. Author and refuter agree; no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: isSigned recovers ecrecover to the constant hot wallet, no setter, owner, upgrade or ERC-1271; bridge holds no ETH or CHORD and has no approval, so the migration notice stands"
  claims: "a251de9b54311e1a8f4adba0c19f3c9a0211f194992bbb27650fb4569318ac4b"
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover must equal the constant hot wallet; it is code-less and holds all 8 CHORD NFTs, the bridge holds none, and no setter, upgrade or ERC-1271 exists."
  claims: "2d2691e0c6fe21b59e83766ab9314df08faf0fb52157d842f4a63326ed8d5bc1"
---

## What happens

Users hand CHORD NFTs to a hot wallet and get them back here only on that wallet's signature. The key is fixed in the code. If its account takes real code, withdrawals fail for good and users can't make it vouch. It holds all 8. The holder may return them, but doesn't have to.

## Evidence

- [The verified source](https://etherscan.io/address/0xc3cb298f39765c7356a918eda1b20a5b1bd26616#code) recovers each signature with ecrecover and requires it to equal the constant hot-wallet address.
- [The hot wallet](https://etherscan.io/address/0x1B933949Ff99A9ce9f0Fe43a3C5Bf6a56c9eA705) has no code at the block, owns the CHORD NFT contract and holds all 8 of its tokens.
- [The bridge](https://etherscan.io/address/0xc3cb298f39765c7356a918eda1b20a5b1bd26616) holds no ETH or CHORD NFTs; the hot wallet has not approved it to move them, so withdraw reverts at the block.

## Reviewer notes

### Mechanism

BridgeContract (verified contracts/Bridge.sol, 6,995 bytes, no proxy) fixes hotwallet 0x1B933949Ff99A9ce9f0Fe43a3C5Bf6a56c9eA705 (line 15) and contr 0x69Db89ceb4a4c3f4240349d5CE98C16debC047e8 (line 16), the CHORD NFT contract. The isSigned modifier (lines 29-42) hashes keccak256(abi.encodePacked(_prefix, msg.sender, _requestID, _tokenID)) and requires ecrecover to return hotwallet (bad-signer otherwise). withdraw (lines 94-104) calls contr.transferFrom(hotwallet, msg.sender, tokenID); lazyWithdraw (lines 106-116) calls contr.mint(msg.sender, tokenURI). hotwallet is a PUSH20 constant; there is no owner, setter or upgrade function, the EIP-1967 slots are zero, and the signers mapping and isSigners (lines 19, 44-52) are unused. The hot wallet is an EOA (nonce 4), owns contr and holds all 8 CHORD NFTs; contr has approved the bridge for no token, so withdraw reverts at transferFrom, and the hot wallet can call setApprovalForAll (token.sol 404-408) to open it. contr.mint (token.sol 504-507) is open, so a CHORD NFT can be minted directly.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL (#6011): the NFTs users handed in come back only on the key's signature, nothing can be updated, and the wallet's holder sending them by hand is its own choice, no way out for users.

### Checks

- Ruled out: a way to replace the signer: hotwallet is a runtime constant; owner(), setSigner(address) and upgradeTo(address) are absent, the EIP-1967 slots are zero, and the signers mapping is never read by isSigned.
- Ruled out: a direct call without the signature: both signed functions call isSigned, and no other function moves an NFT from the hot wallet out.
- Ruled out: a closed path: the hot wallet is an EOA with nonce 4 and can call contr.setApprovalForAll to open withdraw; lazyWithdraw is callable.
- Ruled out: an EIP-7702 delegation at the hot wallet: it still recovers; only real code at the hot wallet stops the check.
- Ruled out: coverage by the amended vouch: only the hot wallet's own code can vouch and users submit its signatures; the signer does not lose, so unfixed: third-party (#3442, #3437).
- Ruled out: a public mint on the NFT contract: contr.mint (token.sol 504-507) is open; an unrelated address's call returns token id 8.
- Ruled out: other copies: the dossier lists none; this address alone runs the code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).

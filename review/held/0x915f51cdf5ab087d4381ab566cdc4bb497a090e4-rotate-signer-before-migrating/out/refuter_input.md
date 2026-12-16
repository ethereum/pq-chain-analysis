# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Origamasks signed minting stops if its signer moves to real code

Contract: Origamasks 0x915f51cdf5ab087d4381ab566cdc4bb497a090e4
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x915f51cdf5ab087d4381ab566cdc4bb497a090e4#code)

Why this severity: Nothing breaks unless the signing account takes real code, and the owner can replace the key first.

What happens: Origamasks sale mints need a signature from its stored signer key, which the owner can replace. If that signer's account takes real code, signed mints fail until the owner replaces it; an EIP-7702 delegation keeps working. The sale is closed at this block; the owner can reopen it.

What the team can do: Replace the signing key with setSignerAddress before that signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x915f51cdf5ab087d4381ab566cdc4bb497a090e4#code) recovers each mint signature with ECDSA and compares it to the stored signer.
- The [owner](https://etherscan.io/address/0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd) can replace the key with setSignerAddress and reopen the Closed sale with setSaleState.
- The [signer](https://etherscan.io/address/0x12367227acba32e16febb990a7a35e61c08664d5) has no code and has never sent a transaction; the contract has no ERC-1271 check.

# Sentences of What happens

- what-1: Origamasks sale mints need a signature from its stored signer key, which the owner can replace.  (checks: recover, signer-compare, vip-sig, buddy-sig, wait-sig, public-sig, setter, onlyowner, owner, owner-code, owner-nonce)
- what-2: If that signer's account takes real code, signed mints fail until the owner replaces it; an EIP-7702 delegation keeps working.  (checks: recover, signer-compare, ecdsa-empty, ecdsa-revert, signer, signer-code, signer-nonce, setter, owner)
- what-3: The sale is closed at this block; the owner can reopen it.  (checks: state, state-enum, state-guard, setstate, owner, owner-code, owner-nonce, mint-reverts)

# Other parts and their checks

- evidence-1: checks recover, signer-compare, vip-sig, buddy-sig, wait-sig, public-sig
- evidence-2: checks setter, onlyowner, owner, owner-code, owner-nonce, state, state-enum, setstate, state-guard
- evidence-3: checks signer, signer-code, signer-nonce, no-1271
- justification: checks recover, signer-compare, ecdsa-empty, ecdsa-revert, setter, onlyowner, owner, owner-nonce
- action: checks setter, onlyowner, owner, owner-code, owner-nonce, setter-reverts
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the mint signature is recovered with ECDSA, with no ERC-1271 branch
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "src/Origamasks.sol", "line": 381, "has": ").recover(signature_);"}
    found: src/Origamasks.sol lines 381-381: ).recover(signature_);
- [ok] signer-compare: the recovered address must equal the stored signerAddress
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "src/Origamasks.sol", "lines": [375, 381], "has": "signerAddress =="}
    found: src/Origamasks.sol lines 375-381: signerAddress == keccak256( abi.encodePacked( "\x19Ethereum Signed Message:\n32", bytes32(abi.encodePacked(msg.sender, s
- [ok] vip-sig: the VIP mint needs the stored signer's signature
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "src/Origamasks.sol", "line": 147, "has": "verifySignature(signature_, \"VIP\")"}
    found: src/Origamasks.sol lines 147-147: if (!verifySignature(signature_, "VIP")) revert InvalidSignature();
- [ok] buddy-sig: the buddy-list mint needs the stored signer's signature
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "src/Origamasks.sol", "line": 178, "has": "verifySignature(signature_, \"BuddyList\")"}
    found: src/Origamasks.sol lines 178-178: if (!verifySignature(signature_, "BuddyList"))
- [ok] wait-sig: the wait-list mint needs the stored signer's signature
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "src/Origamasks.sol", "line": 211, "has": "verifySignature(signature_, \"WaitList\")"}
    found: src/Origamasks.sol lines 211-211: if (!verifySignature(signature_, "WaitList")) revert InvalidSignature();
- [ok] public-sig: the public mint needs the stored signer's signature
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "src/Origamasks.sol", "line": 245, "has": "verifySignature(signature_, \"Public\")"}
    found: src/Origamasks.sol lines 245-245: if (!verifySignature(signature_, "Public")) revert InvalidSignature();
- [ok] setter: the owner replaces the stored signer with setSignerAddress
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "src/Origamasks.sol", "lines": [848, 851], "has": "function setSignerAddress(address signerAddress_) public onlyOwner {"}
    found: src/Origamasks.sol lines 848-851: function setSignerAddress(address signerAddress_) public onlyOwner { if (signerAddress_ == address(0)) revert ZeroAddres
- [ok] onlyowner: onlyOwner compares the caller with the stored owner
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "@openzeppelin/contracts/access/Ownable.sol", "lines": [50, 52], "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: @openzeppelin/contracts/access/Ownable.sol lines 50-52: function _checkOwner() internal view virtual { require(owner() == _msgSender(), "Ownable: caller is not the owner"); }
- [ok] owner: the owner at the block
    {"call": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "fn": "owner()(address)", "is": "0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd"}
    found: 0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd
- [ok] owner-code: the owner is an account, not a contract
    {"code": "0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner key has sent transactions, so it is live
    {"nonce": "0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd", "min": 1}
    found: 509
- [ok] signer: the stored signer at the block
    {"call": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "fn": "signerAddress()(address)", "is": "0x12367227acba32e16febb990a7a35e61c08664d5"}
    found: 0x12367227acba32e16febb990a7a35e61c08664d5
- [ok] signer-code: the signer account has no code, so its signatures recover today
    {"code": "0x12367227acba32e16febb990a7a35e61c08664d5", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer key has never sent a transaction; it is presumed live
    {"nonce": "0x12367227acba32e16febb990a7a35e61c08664d5", "is": 0}
    found: 0
- [ok] setter-reverts: the signer itself cannot rotate the key; only the owner can
    {"call": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "fn": "setSignerAddress(address)", "args": ["0x0000000000000000000000000000000000000001"], "from": "0x12367227acba32e16febb990a7a35e61c08664d5", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] state: the sale state at the block is 0
    {"call": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "fn": "saleState()(uint8)", "is": 0}
    found: 0
- [ok] state-enum: Closed is the first sale state, value 0
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "src/Origamasks.sol", "lines": [62, 70], "has": "Closed,"}
    found: src/Origamasks.sol lines 62-70: enum SaleState { Closed, VIP, BuddyList, WaitList, Public, Finished, Reserve }
- [ok] state-guard: each signed mint needs its own sale state
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "src/Origamasks.sol", "line": 391, "has": "if (saleState != saleState_) revert InvalidSaleState();"}
    found: src/Origamasks.sol lines 391-391: if (saleState != saleState_) revert InvalidSaleState();
- [ok] mint-reverts: at the block a signed mint reverts on the sale state
    {"call": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "fn": "VIPMint(bytes,uint256)", "args": ["0x", 1], "from": "0x12367227acba32e16febb990a7a35e61c08664d5", "reverts_with": "0x3482502f"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x3482502f'})
- [ok] setstate: the owner sets any sale state, so the signed stages can reopen
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "src/Origamasks.sol", "lines": [398, 401], "has": "function setSaleState(uint256 saleState_) external onlyOwner {"}
    found: src/Origamasks.sol lines 398-401: function setSaleState(uint256 saleState_) external onlyOwner { saleState = SaleState(saleState_); emit SaleStateChanged(
- [ok] ecdsa-empty: a recovery that yields no address becomes an error
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [152, 155], "has": "if (signer == address(0))"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 152-155: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] ecdsa-revert: that error reverts the mint
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 27, "has": "revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 27-27: revert("ECDSA: invalid signature");
- [ok] no-1271: the contract has no ERC-1271 check for a signer with real code
    {"selector": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] supply: the tokens minted at the block
    {"call": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "fn": "totalSupply()(uint256)", "is": 257}
    found: 257
- [ok] max-supply: the sale cap at the block
    {"call": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "fn": "maxSupply()(uint256)", "is": 4800}
    found: 4800
- [ok] vip-supply: the VIP cap at the block, below the minted supply
    {"call": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "fn": "vipSupply()(uint256)", "is": 50}
    found: 50
- [ok] public-price: the public mint price is unset at the block
    {"call": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "fn": "publicMintPrice()(uint256)", "is": 0}
    found: 0
- [ok] reserve-nosig: reserve mints without a signature, only for the owner in Reserve
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "src/Origamasks.sol", "lines": [265, 268], "has": "external onlyOwner isSaleState(SaleState.Reserve)"}
    found: src/Origamasks.sol lines 265-268: function reserve(uint256[] memory tokenIds, address receiver_) external onlyOwner isSaleState(SaleState.Reserve)
- [ok] airdrop-nosig: batchMints mints without a signature, only for the owner in Finished
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "src/Origamasks.sol", "lines": [346, 350], "has": "external onlyOwner nonReentrant isSaleState(SaleState.Finished)"}
    found: src/Origamasks.sol lines 346-350: function batchMints(address[] memory tos_) external onlyOwner nonReentrant isSaleState(SaleState.Finished)
- [ok] dismiss-role: the DISMISS role only controls dismissFromFieldTrip, not the signer
    {"source": "0x915f51cdf5ab087d4381ab566cdc4bb497a090e4", "file": "src/Origamasks.sol", "lines": [592, 594], "has": "onlyRole(DISMISS_ROLE)"}
    found: src/Origamasks.sol lines 592-594: function dismissFromFieldTrip(uint256 tokenId_) external onlyRole(DISMISS_ROLE)

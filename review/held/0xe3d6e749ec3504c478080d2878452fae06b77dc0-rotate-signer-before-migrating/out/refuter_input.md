# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT airdrop claims stop if the owner's account moves to real code

Contract: TccBuyer3 0xe3d6e749ec3504c478080d2878452fae06b77dc0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe3d6e749ec3504c478080d2878452fae06b77dc0#code)

Why this severity: Claims work until the owner's account takes real code; the owner can hand the role to a new key first.

What happens: This NFT sale lets a wallet claim an airdrop with a message signed by the contract's owner. If the owner's account takes real code, every claim is refused; an EIP-7702 delegation keeps working. The sale is on, 6 of 60 airdrops are claimed, and the owner can still mint to a wallet directly.

What the team can do: Transfer ownership to a key that signs airdrop claims, or close the airdrop, before moving the owner account to real code.

Evidence:
- [claimAirdrop](https://etherscan.io/address/0xe3d6e749ec3504c478080d2878452fae06b77dc0#code) requires that the recovered signer equals owner().
- The [owner](https://etherscan.io/address/0x7f83eb96b5e7195a44f208ce804624c9ab675ebc) is a plain account with 106 transactions sent and can transfer ownership.

# Sentences of What happens

- what-1: This NFT sale lets a wallet claim an airdrop with a message signed by the contract's owner.  (checks: claim, recover)
- what-2: If the owner's account takes real code, every claim is refused; an EIP-7702 delegation keeps working.  (checks: claim, recover)
- what-3: The sale is on, 6 of 60 airdrops are claimed, and the owner can still mint to a wallet directly.  (checks: saleon, count, max, direct)

# Other parts and their checks

- evidence-1: checks claim, recover
- evidence-2: checks owner, ownercode, ownernonce, rotate
- justification: checks claim, recover, rotate
- action: checks rotate, close
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] claim: claimAirdrop's modifier requires the recovered signer to be the owner
    {"source": "0xe3d6e749ec3504c478080d2878452fae06b77dc0", "file": "TccBuyer3.sol", "line": 801, "has": "require(verifySignature(quantity, signature) == owner(), \"caller not authorized to get airdrop\");"}
    found: TccBuyer3.sol lines 801-801: require(verifySignature(quantity, signature) == owner(), "caller not authorized to get airdrop");
- [ok] recover: the claim signature over this address, the caller and the quantity is recovered with ECDSA
    {"source": "0xe3d6e749ec3504c478080d2878452fae06b77dc0", "file": "TccBuyer3.sol", "lines": [894, 897], "has": ".recover(signature);"}
    found: TccBuyer3.sol lines 894-897: function verifySignature(uint256 quantity, bytes memory signature) internal view returns(address) { return keccak256(abi
- [ok] rotate: the owner can hand ownership, and so the claim signer role, to a new key
    {"source": "0xe3d6e749ec3504c478080d2878452fae06b77dc0", "file": "TccBuyer3.sol", "lines": [90, 92], "has": "function transferOwnership(address newOwner) public virtual onlyOwner {"}
    found: TccBuyer3.sol lines 90-92: function transferOwnership(address newOwner) public virtual onlyOwner { require(newOwner != address(0), "Ownable: new ow
- [ok] close: the owner can switch the sale, and with it claimAirdrop, off
    {"source": "0xe3d6e749ec3504c478080d2878452fae06b77dc0", "file": "TccBuyer3.sol", "line": 820, "has": "function deactivateSale() public onlyOwner {"}
    found: TccBuyer3.sol lines 820-820: function deactivateSale() public onlyOwner {
- [ok] direct: the owner can mint to any recipient by a direct call
    {"source": "0xe3d6e749ec3504c478080d2878452fae06b77dc0", "file": "TccBuyer3.sol", "line": 860, "has": "function mintByOwner(uint256 quantity, address recipient) external onlyOwner {"}
    found: TccBuyer3.sol lines 860-860: function mintByOwner(uint256 quantity, address recipient) external onlyOwner {
- [ok] saleon: the sale, which gates claimAirdrop, is on at the block
    {"call": "0xe3d6e749ec3504c478080d2878452fae06b77dc0", "fn": "saleOn()(bool)", "is": "true"}
    found: True
- [ok] count: 6 airdropped NFTs have been claimed
    {"call": "0xe3d6e749ec3504c478080d2878452fae06b77dc0", "fn": "airdropCount()(uint256)", "is": "6"}
    found: 6
- [ok] max: the airdrop cap is 60
    {"call": "0xe3d6e749ec3504c478080d2878452fae06b77dc0", "fn": "maxAirdrop()(uint256)", "is": "60"}
    found: 60
- [ok] owner: the owner, who signs claims, at the block
    {"call": "0xe3d6e749ec3504c478080d2878452fae06b77dc0", "fn": "owner()(address)", "is": "0x7f83eb96b5e7195a44f208ce804624c9ab675ebc"}
    found: 0x7f83eb96b5e7195a44f208ce804624c9ab675ebc
- [ok] ownercode: the owner account has no code
    {"code": "0x7f83eb96b5e7195a44f208ce804624c9ab675ebc", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent 106 transactions, so the key is live
    {"nonce": "0x7f83eb96b5e7195a44f208ce804624c9ab675ebc", "is": 106}
    found: 106

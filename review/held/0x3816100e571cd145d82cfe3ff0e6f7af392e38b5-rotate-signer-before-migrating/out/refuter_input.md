# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Signed mints stop if this NFT's owner moves its account to real code

Contract: AltNFT 0x3816100e571cd145d82cfe3ff0e6f7af392e38b5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x3816100e571cd145d82cfe3ff0e6f7af392e38b5#code)

Why this severity: Nothing breaks unless the owner moves to real code, and the owner can hand ownership to a new key first.

What happens: This NFT contract mints tokens on requests signed with ECDSA, and accepts only its owner as signer. If the owner's account moves to real code, signed mints stop; an EIP-7702 delegation keeps working. No token is set up for minting yet: a signed request for token 0 reverts.

What the team can do: Hand ownership to a new key with setOwner before moving the owner's account to real code.

Evidence:
- [mintWithSignature](https://etherscan.io/address/0x3816100e571cd145d82cfe3ff0e6f7af392e38b5#code) recovers the request's signer with ECDSA and accepts it only if it is the owner.
- The [owner](https://etherscan.io/address/0x44988fd0c8d026afe4b1594e55dfa141a804bcc0), an account without code, can name a new owner with setOwner.

# Sentences of What happens

- what-1: This NFT contract mints tokens on requests signed with ECDSA, and accepts only its owner as signer.  (checks: ecdsa, verify, signer)
- what-2: If the owner's account moves to real code, signed mints stop; an EIP-7702 delegation keeps working.  (checks: ecdsa, signer, ownercode)
- what-3: No token is set up for minting yet: a signed request for token 0 reverts.  (checks: next, invalid)

# Other parts and their checks

- evidence-1: checks ecdsa, verify, signer
- evidence-2: checks owner, ownercode, setowner, canset
- justification: checks signer, setowner, canset, owner, ownercode
- action: checks setowner, canset, owner, ownercode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the mint request's signer is recovered with ECDSA
    {"source": "0x3816100e571cd145d82cfe3ff0e6f7af392e38b5", "file": "@thirdweb-dev/contracts/extension/SignatureMintERC1155.sol", "line": 54, "has": "return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);"}
    found: @thirdweb-dev/contracts/extension/SignatureMintERC1155.sol lines 54-54: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
- [ok] verify: a request is accepted only when its recovered signer may sign mint requests
    {"source": "0x3816100e571cd145d82cfe3ff0e6f7af392e38b5", "file": "@thirdweb-dev/contracts/extension/SignatureMintERC1155.sol", "lines": [29, 30], "has": "success = !minted[_req.uid] && _canSignMintRequest(signer);"}
    found: @thirdweb-dev/contracts/extension/SignatureMintERC1155.sol lines 29-30: signer = _recoverAddress(_req, _signature); success = !minted[_req.uid] && _canSignMintRequest(signer);
- [ok] signer: only the owner may sign mint requests
    {"source": "0x3816100e571cd145d82cfe3ff0e6f7af392e38b5", "file": "contracts/AltNFT.sol", "line": 153, "has": "return _signer == owner();"}
    found: contracts/AltNFT.sol lines 153-153: return _signer == owner();
- [ok] setowner: setOwner installs a new owner when _canSetOwner allows it
    {"source": "0x3816100e571cd145d82cfe3ff0e6f7af392e38b5", "file": "@thirdweb-dev/contracts/extension/Ownable.sol", "lines": [38, 43], "has": "function setOwner(address _newOwner) external override {"}
    found: @thirdweb-dev/contracts/extension/Ownable.sol lines 38-43: function setOwner(address _newOwner) external override { if (!_canSetOwner()) { revert("Not authorized"); } _setupOwner(
- [ok] canset: only the current owner can set a new owner
    {"source": "0x3816100e571cd145d82cfe3ff0e6f7af392e38b5", "file": "@thirdweb-dev/contracts/base/ERC1155LazyMint.sol", "lines": [286, 288], "has": "return msg.sender == owner();"}
    found: @thirdweb-dev/contracts/base/ERC1155LazyMint.sol lines 286-288: function _canSetOwner() internal view virtual override returns (bool) { return msg.sender == owner(); }
- [ok] owner: the owner, who signs mint requests, at the block
    {"call": "0x3816100e571cd145d82cfe3ff0e6f7af392e38b5", "fn": "owner()(address)", "is": "0x44988fd0c8d026afe4b1594e55dfa141a804bcc0"}
    found: 0x44988fd0c8d026afe4b1594e55dfa141a804bcc0
- [ok] ownercode: the owner's account holds no code at the block
    {"code": "0x44988fd0c8d026afe4b1594e55dfa141a804bcc0", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner account has sent 6 transactions, a live key
    {"nonce": "0x44988fd0c8d026afe4b1594e55dfa141a804bcc0", "is": 6}
    found: 6
- [ok] next: no token id has been set up for minting
    {"call": "0x3816100e571cd145d82cfe3ff0e6f7af392e38b5", "fn": "nextTokenIdToMint()(uint256)", "is": "0"}
    found: 0
- [ok] maxcount: token 0 has no claim cap set, so a new-id signed mint would fail verifyClaim
    {"call": "0x3816100e571cd145d82cfe3ff0e6f7af392e38b5", "fn": "maxClaimableCount(uint256)(uint256)", "args": ["0"], "is": "0"}
    found: 0
- [ok] invalid: a signed mint request for token 0 reverts with invalid id before the signature is checked
    {"call": "0x3816100e571cd145d82cfe3ff0e6f7af392e38b5", "data": "0x98a6e993000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000044988fd0c8d026afe4b1594e55dfa141a804bcc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044988fd0c8d026afe4b1594e55dfa141a804bcc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "invalid id"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: invalid id', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000)

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token renters lose marketplace breeding if their account takes real code

Contract: GenesisRoaringRoccstars 0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa
Found by: ecrecover-caller-census · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa#code)

Why this severity: Another owner sends the call, so a renter whose account takes real code cannot vouch and its listing fails.

Not fixed by the amended EIP-8151: no-vouch

What happens: Token owners rent out tokens for breeding with signed listings. It recovers the renter with ECDSA and requires the result to equal renter. Another owner sends, so a renter whose account has real code cannot vouch; the listing fails. Breeding is off with all 100 tokens minted; the owner can reopen.

What the team can do: Tell renters to finish marketplace breeding before their account takes real code; another owner sends the call.

Evidence:
- [breedUsingMarketplace](https://etherscan.io/address/0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa#code) recovers the renter with ECDSA and requires the result to equal renter, with no ERC-1271 path.
- [breedUsingMarketplace](https://etherscan.io/address/0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa#code) is sent by another owner, who pays the fee and gets the cub; breeding is off, 100 tokens minted.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

# Sentences of What happens

- what-1: Token owners rent out tokens for breeding with signed listings.  (checks: breed, hashlisting, hashtoverify, recover)
- what-2: It recovers the renter with ECDSA and requires the result to equal renter.  (checks: recover, ecrecover, hashtoverify)
- what-3: Another owner sends, so a renter whose account has real code cannot vouch; the listing fails.  (checks: reaches, fee, mint, eip, recover, zero)
- what-4: Breeding is off with all 100 tokens minted; the owner can reopen.  (checks: active, total, max, counter, owner, ownercode, ownernonce, flip, setvars, onlyowner)

# Other parts and their checks

- evidence-1: checks breed, recover, ecrecover, no1271, no1271legacy
- evidence-2: checks breed, ownercheck, fee, mint, active, total
- evidence-3: checks eip
- justification: checks reaches, fee, mint, eip, recover, zero
- action: checks reaches, fee, mint, eip, recover
- pattern PQ-21, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] code: the address runs its verified code directly, 22,703 bytes
    {"code": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "is": "contract", "bytes": 22703}
    found: contract, 22,703 bytes
- [ok] breed: breedUsingMarketplace is the marketplace entry point taking a listing signature
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "GenesisRoaringRoccstars.sol", "line": 123, "has": "function breedUsingMarketplace(uint256 firstTokenId, uint256 secondTokenId, bool instantCooldown, address renter,"}
    found: /home/paras/roaring-leaders/contracts/GenesisRoaringRoccstars.sol lines 123-123 (the run's source cache): function breedUsingMarketplace(uint256 firstTokenId, uint256 secondTokenId, bool instantCooldown, address renter, bool a
- [ok] hashlisting: hashListing binds the token id, rental fee and expiry
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "GenesisRoaringRoccstars.sol", "lines": [78, 84], "has": "function hashListing(uint256 tokenId, uint256 rentalFee, uint256 expiry) public pure returns (bytes32) {"}
    found: /home/paras/roaring-leaders/contracts/GenesisRoaringRoccstars.sol lines 78-84 (the run's source cache): function hashListing(uint256 tokenId, uint256 rentalFee, uint256 expiry) public pure returns (bytes32) { return keccak25
- [ok] hashtoverify: the hash covers the renter's token id, the fee and the expiry
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "GenesisRoaringRoccstars.sol", "line": 136, "has": "bytes32 hashToVerify = hashListing(acceptorIsFirstOwner ? secondTokenId : firstTokenId, rentalFee, expiry);"}
    found: /home/paras/roaring-leaders/contracts/GenesisRoaringRoccstars.sol lines 136-136 (the run's source cache): bytes32 hashToVerify = hashListing(acceptorIsFirstOwner ? secondTokenId : firstTokenId, rentalFee, expiry);
- [ok] recover: the recovered signer must equal the renter named in the call
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "GenesisRoaringRoccstars.sol", "line": 137, "has": "require(renter == hashToVerify.toEthSignedMessageHash().recover(listingSignature), \"Invalid listing signature\");"}
    found: /home/paras/roaring-leaders/contracts/GenesisRoaringRoccstars.sol lines 137-137 (the run's source cache): require(renter == hashToVerify.toEthSignedMessageHash().recover(listingSignature), "Invalid listing signature");
- [ok] ecrecover: ECDSA.recover calls the ecrecover precompile with all remaining gas
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 79, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 79-79 (the run's source cache): address signer = ecrecover(hash, v, r, s);
- [ok] zero: an empty recovery becomes address zero and reverts
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 80, "has": "require(signer != address(0), \"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 80-80 (the run's source cache): require(signer != address(0), "ECDSA: invalid signature");
- [ok] ownercheck: the caller must own one token and the renter the other
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "GenesisRoaringRoccstars.sol", "lines": [130, 132], "has": "hasDepositsOrOwns(acceptorIsFirstOwner ? msg.sender : renter, tokenIds)"}
    found: /home/paras/roaring-leaders/contracts/GenesisRoaringRoccstars.sol lines 130-132 (the run's source cache): require(genesisRoarStakingContractInstance.hasDepositsOrOwns(acceptorIsFirstOwner ? msg.sender : renter, tokenIds), "Not
- [ok] fee: the caller pays the rental fee to the renter
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "GenesisRoaringRoccstars.sol", "line": 140, "has": "roarTokenContractInstance.transferFrom(msg.sender, renter, rentalFee * 10 ** 18);"}
    found: /home/paras/roaring-leaders/contracts/GenesisRoaringRoccstars.sol lines 140-140 (the run's source cache): roarTokenContractInstance.transferFrom(msg.sender, renter, rentalFee * 10 ** 18);
- [ok] mint: the caller receives the new cub
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "GenesisRoaringRoccstars.sol", "line": 143, "has": "_safeMint(msg.sender, _tokenIdCounter.current());"}
    found: /home/paras/roaring-leaders/contracts/GenesisRoaringRoccstars.sol lines 143-143 (the run's source cache): _safeMint(msg.sender, _tokenIdCounter.current());
- [ok] burn: the caller pays the roar token mint cost
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "GenesisRoaringRoccstars.sol", "line": 139, "has": "roarTokenContractInstance.burnFrom(msg.sender, instantCooldown ? (mintRoarPrice + cooldownPillPrice) * 10 ** 18 : mintRoarPrice * 10 ** 18);"}
    found: /home/paras/roaring-leaders/contracts/GenesisRoaringRoccstars.sol lines 139-139 (the run's source cache): roarTokenContractInstance.burnFrom(msg.sender, instantCooldown ? (mintRoarPrice + cooldownPillPrice) * 10 ** 18 : mintRo
- [ok] breedgen: breedGenesisLeaders requires the caller to own both tokens
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "GenesisRoaringRoccstars.sol", "lines": [100, 108], "has": "require(genesisRoarStakingContractInstance.hasDepositsOrOwns(msg.sender, tokenIds), \"Not owner\");"}
    found: /home/paras/roaring-leaders/contracts/GenesisRoaringRoccstars.sol lines 100-108 (the run's source cache): function breedGenesisLeaders(uint256 firstTokenId, uint256 secondTokenId, bool instantCooldown) public { require(_tokenI
- [ok] reaches: with counter and breeding overridden and staking stubbed true, caller 0x00000000000000000000000000000000000000aa reaches the renter check
    {"call": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "fn": "breedUsingMarketplace(uint256,uint256,bool,address,bool,uint256,uint256,bytes)", "args": [1, 2, true, "0x00000000000000000000000000000000000000bb", true, 0, 9999999999, "0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b"], "from": "0x00000000000000000000000000000000000000aa", "reverts_with": "Invalid listing signature", "override": {"0x3faf5ec3b197d77af93d4155bf96cef9e0cfcc8b": {"code": "0x600160005260206000f3"}, "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa": {"stateDiff": {"0x000000000000000000000000000000000000000000000000000000000000000b": "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000013": "0x0000000000000000000000b44b7e7988a225f8c479cb08a63c04e0039b53ff01"}}}}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid listing signature', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000)
- [ok] no1271: the runtime code has no ERC-1271 isValidSignature function
    {"selector": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271legacy: the runtime code has no legacy isValidSignature function
    {"selector": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [skip] eip: EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
    {"ref": "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] active: breeding is switched off at the block
    {"call": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "fn": "breedingIsActive()(bool)", "args": [], "is": false}
    found: False
- [ok] total: 100 tokens exist at the block
    {"call": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "fn": "totalSupply()(uint256)", "args": [], "is": 100}
    found: 100
- [ok] max: the maximum supply is 100 at the block
    {"call": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "fn": "maxTokenSupply()(uint256)", "args": [], "is": 100}
    found: 100
- [ok] counter: the token counter is 100 at the block, at the maximum
    {"storage": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "slot": "0xb", "is": 100}
    found: 0x0000000000000000000000000000000000000000000000000000000000000064
- [ok] owner: the owner at the block is 0x20601758550ea4391cda5a8e2c47b462f3f31c30
    {"call": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "fn": "owner()(address)", "args": [], "is": "0x20601758550ea4391cda5a8e2c47b462f3f31c30"}
    found: 0x20601758550ea4391cda5a8e2c47b462f3f31c30
- [ok] ownercode: the owner is an account without code at the block
    {"code": "0x20601758550ea4391cda5a8e2c47b462f3f31c30", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent 1,452 transactions
    {"nonce": "0x20601758550ea4391cda5a8e2c47b462f3f31c30", "is": 1452}
    found: 1452
- [ok] flip: the owner can toggle breeding with flipBreedingState
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "GenesisRoaringRoccstars.sol", "lines": [67, 69], "has": "function flipBreedingState() public onlyOwner {"}
    found: /home/paras/roaring-leaders/contracts/GenesisRoaringRoccstars.sol lines 67-69 (the run's source cache): function flipBreedingState() public onlyOwner { breedingIsActive = !breedingIsActive; }
- [ok] setvars: the owner can set the maximum supply with setVariables
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "GenesisRoaringRoccstars.sol", "lines": [71, 76], "has": "maxTokenSupply = maxCubSupply;"}
    found: /home/paras/roaring-leaders/contracts/GenesisRoaringRoccstars.sol lines 71-76 (the run's source cache): function setVariables(uint256 newRoarPrice, uint256 maxCubSupply, uint256 newCooldown, uint256 newCooldownPillPrice) pub
- [ok] onlyowner: onlyOwner restricts the call to the owner
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "@openzeppelin/contracts/access/Ownable.sol", "lines": [42, 45], "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: @openzeppelin/contracts/access/Ownable.sol lines 42-45 (the run's source cache): modifier onlyOwner() { require(owner() == _msgSender(), "Ownable: caller is not the owner"); _; }
- [ok] setaddr: setAddresses writes the stored signerAddress
    {"source": "0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa", "file": "GenesisRoaringRoccstars.sol", "lines": [61, 65], "has": "signerAddress = newSignerAddress;"}
    found: /home/paras/roaring-leaders/contracts/GenesisRoaringRoccstars.sol lines 61-65 (the run's source cache): function setAddresses(address roarTokenAddress, address roarStakingAddress, address newSignerAddress) public onlyOwner {
- [ok] eth: the contract holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa"], "is": 0}
    found: 0

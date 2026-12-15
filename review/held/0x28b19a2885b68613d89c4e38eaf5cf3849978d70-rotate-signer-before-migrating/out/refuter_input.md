# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Presale stops accepting signatures if its signer moves to real code

Contract: HyperMintERC721 0x28b19a2885b68613d89c4e38eaf5cf3849978d70
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x28b19a2885b68613d89c4e38eaf5cf3849978d70#code)

Why this severity: Nothing breaks unless the presale signer moves its account to real code, and the owner can replace it first.

What happens: Presale buys need an ECDSA signature from the stored presale signer. Buying is off and the supply is fully minted at this block, but the owner can reopen the sale. If the signer's account takes real code its signatures stop counting until the owner replaces it; an EIP-7702 delegation still works.

What the team can do: Replace the presale signer with setCustomerAddresses before that signer's account takes real code.

Evidence:
- [Source](https://etherscan.io/address/0x28b19a2885b68613d89c4e38eaf5cf3849978d70#code) recovers the signer with ECDSA and compares it with the stored presale address; no ERC-1271 call exists.
- [Source](https://etherscan.io/address/0x28b19a2885b68613d89c4e38eaf5cf3849978d70#code) shows setCustomerAddresses, callable only by the owner, which overwrites the stored presale signer.
- The stored presale signer [0x8ea9…b6a9](https://etherscan.io/address/0x8ea95bdc5cdddc0b7ebad841f0c1f2ca6168b6a9) has no code at block 26,438,999, and the owner is a live account.

# Sentences of What happens

- what-1: Presale buys need an ECDSA signature from the stored presale signer.  (checks: recover, buy-presale, presale-slot)
- what-2: Buying is off and the supply is fully minted at this block, but the owner can reopen the sale.  (checks: allowbuy, supply, total-supply, guard-buy, guard-supply, presale-date, sale-close, owner, owner-eoa, owner-nonce, set-allowbuy, set-data, supply-floor, raise-supply)
- what-3: If the signer's account takes real code its signatures stop counting until the owner replaces it; an EIP-7702 delegation still works.  (checks: recover, no-1271, no-1271-legacy, signer-code, setter, setter-write, owner)

# Other parts and their checks

- evidence-1: checks recover, buy-presale, no-1271, no-1271-legacy, presale-slot
- evidence-2: checks setter, setter-write
- evidence-3: checks signer-code, owner-eoa, owner-nonce
- justification: checks recover, no-1271, no-1271-legacy, setter, setter-write, owner, owner-nonce
- action: checks setter, setter-write, owner, owner-eoa, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: isMessageSignedByPresaleAddress recovers with ECDSA and compares with the stored presale signer
    {"source": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "file": "src/contracts/HyperMintERC721.sol", "line": 180, "has": "return presaleAddress == ecrecover(keccak256(abi.encodePacked(\"\\x19Ethereum Signed Message:\\n32\", hash)), _v, _r, _s);"}
    found: src/contracts/HyperMintERC721.sol lines 180-180: return presaleAddress == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), _v, _r, _s);
- [ok] message: the signed message binds this contract and the buyer address
    {"source": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "file": "src/contracts/HyperMintERC721.sol", "line": 179, "has": "bytes32 hash = keccak256(abi.encodePacked(address(this), _address));"}
    found: src/contracts/HyperMintERC721.sol lines 179-179: bytes32 hash = keccak256(abi.encodePacked(address(this), _address));
- [ok] buy-presale: buyPresale rejects a purchase unless the signature matches the stored signer
    {"source": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "file": "src/contracts/HyperMintERC721.sol", "line": 173, "has": "require(isMessageSignedByPresaleAddress(msg.sender, _v, _r, _s), \"Not authorised\");"}
    found: src/contracts/HyperMintERC721.sol lines 173-173: require(isMessageSignedByPresaleAddress(msg.sender, _v, _r, _s), "Not authorised");
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "has": "1626ba7e", "absent": true}
    found: absent in 12,963 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "has": "20c13b0b", "absent": true}
    found: absent in 12,963 bytes
- [ok] presale-slot: the stored presale signer is 0x8ea95bdc5cdddc0b7ebad841f0c1f2ca6168b6a9
    {"storage": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "slot": "0x15", "is": "0x0000000000000000000000008ea95bdc5cdddc0b7ebad841f0c1f2ca6168b6a9"}
    found: 0x0000000000000000000000008ea95bdc5cdddc0b7ebad841f0c1f2ca6168b6a9
- [ok] signer-code: the presale signer account has no code at the block
    {"code": "0x8ea95bdc5cdddc0b7ebad841f0c1f2ca6168b6a9", "is": "empty"}
    found: empty, 0 bytes
- [ok] allowbuy: buying is switched off at the block
    {"call": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "fn": "allowBuy()(bool)", "is": "false"}
    found: False
- [ok] supply: 3 tokens are minted at the block
    {"call": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "fn": "supply()(uint256)", "is": 3}
    found: 3
- [ok] total-supply: the supply cap is 3, so the sale is full
    {"call": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "fn": "totalSupply()(uint256)", "is": 3}
    found: 3
- [ok] guard-buy: buyPresale requires buying to be switched on
    {"source": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "file": "src/contracts/HyperMintERC721.sol", "line": 171, "has": "require(allowBuy, \"Buy disabled\");"}
    found: src/contracts/HyperMintERC721.sol lines 171-171: require(allowBuy, "Buy disabled");
- [ok] guard-supply: a purchase above the remaining supply reverts
    {"source": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "file": "src/contracts/HyperMintERC721.sol", "line": 136, "has": "require(supply + amount <= totalSupply, \"Not enough supply\");"}
    found: src/contracts/HyperMintERC721.sol lines 136-136: require(supply + amount <= totalSupply, "Not enough supply");
- [ok] presale-date: the presale start date is unset
    {"call": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "fn": "presaleDate()(uint256)", "is": 0}
    found: 0
- [ok] sale-close: no sale close date is set
    {"call": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "fn": "saleCloseDate()(uint256)", "is": 0}
    found: 0
- [ok] owner: the owner who can call the setters
    {"call": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "fn": "owner()(address)", "is": "0xc6b0562605d35ee710138402b878ffe6f2e23807"}
    found: 0xc6b0562605d35ee710138402b878ffe6f2e23807
- [ok] owner-eoa: the owner account has no code
    {"code": "0xc6b0562605d35ee710138402b878ffe6f2e23807", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent at least 579 transactions, so its key is live
    {"nonce": "0xc6b0562605d35ee710138402b878ffe6f2e23807", "min": 579}
    found: 579
- [ok] set-allowbuy: the owner can switch buying back on
    {"source": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "file": "src/contracts/HyperMintERC721.sol", "lines": [113, 115], "has": "function setAllowBuy(bool _allowBuy) public onlyOwner"}
    found: src/contracts/HyperMintERC721.sol lines 113-115: function setAllowBuy(bool _allowBuy) public onlyOwner { allowBuy = _allowBuy; }
- [ok] set-data: only the owner can set a new price and supply cap
    {"source": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "file": "src/contracts/HyperMintERC721.sol", "lines": [100, 106], "has": "function setTokenData(uint256 _price, uint256 _supply, uint256 _maxPerAddress) public onlyOwner"}
    found: src/contracts/HyperMintERC721.sol lines 100-106: function setTokenData(uint256 _price, uint256 _supply, uint256 _maxPerAddress) public onlyOwner { require(supply <= _sup
- [ok] supply-floor: setTokenData requires the new cap to be at least the current supply
    {"source": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "file": "src/contracts/HyperMintERC721.sol", "line": 101, "has": "require(supply <= _supply, \"Supply too low\");"}
    found: src/contracts/HyperMintERC721.sol lines 101-101: require(supply <= _supply, "Supply too low");
- [ok] raise-supply: setTokenData writes the supply cap
    {"source": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "file": "src/contracts/HyperMintERC721.sol", "lines": [100, 106], "has": "totalSupply = _supply;"}
    found: src/contracts/HyperMintERC721.sol lines 100-106: function setTokenData(uint256 _price, uint256 _supply, uint256 _maxPerAddress) public onlyOwner { require(supply <= _sup
- [ok] setter: only the owner can call setCustomerAddresses
    {"source": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "file": "src/contracts/HyperMintERC721.sol", "line": 108, "has": "function setCustomerAddresses(address _customerAddress, address _presaleAddress) public onlyOwner"}
    found: src/contracts/HyperMintERC721.sol lines 108-108: function setCustomerAddresses(address _customerAddress, address _presaleAddress) public onlyOwner {
- [ok] setter-write: setCustomerAddresses overwrites the stored presale signer
    {"source": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "file": "src/contracts/HyperMintERC721.sol", "line": 110, "has": "presaleAddress = _presaleAddress;"}
    found: src/contracts/HyperMintERC721.sol lines 110-110: presaleAddress = _presaleAddress;
- [ok] customer-owner: the customer address can make itself the owner
    {"source": "0x28b19a2885b68613d89c4e38eaf5cf3849978d70", "file": "src/contracts/HyperMintERC721.sol", "lines": [183, 186], "has": "_transferOwnership(customerAddress);"}
    found: src/contracts/HyperMintERC721.sol lines 183-186: function transferContractOwnership() public { require(msg.sender == customerAddress, "Not authorised"); _transferOwnersh

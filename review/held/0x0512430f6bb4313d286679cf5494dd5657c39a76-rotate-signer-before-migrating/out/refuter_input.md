# The author proposes: not-affected

This address is the Bambaswap V3 position manager behind an EIP-1967 proxy, and it keeps no signing key for anyone to rotate. The only signature it recovers is the ERC-721 permit's: it recovers only when the position's owner has no code, requires the recovered address to be that owner, and asks an owner whose account has real code through ERC-1271 instead, exactly as it does today. An owner without code recovers as before, so the change takes nothing away here, and a holder keeps the direct approve call beside the signed one. The contract's privileged address is its owner, 0x1dc816beed85ec4330e9df11c3613938ebc267b1 at the block, and the code checks it as the caller, never by recovering a signature. The other signature this code handles is another token's permit, which selfPermit forwards to that token. The code's two delegatecalls run this same code (multicall) and, for the owner alone, a new implementation; neither recovers a signature. So the row's claim, a stored signing key that a function replaces, is not what this contract does.

# The author's checks, as run

- [ok] impl: the proxy's implementation slot holds 0xd1c2e6b283e111d1a1c1eef00e875d3272ba1186, the code the source checks read
    {"storage": "0x0512430f6bb4313d286679cf5494dd5657c39a76", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0xd1c2e6b283e111d1a1c1eef00e875d3272ba1186"}
    found: 0x000000000000000000000000d1c2e6b283e111d1a1c1eef00e875d3272ba1186
- [ok] permit-fn: the deployed code carries the ERC-721 permit function
    {"selector": "0xd1c2e6b283e111d1a1c1eef00e875d3272ba1186", "fn": "permit(address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0x7ac2ff7b present
- [ok] owner-of: the address the permit compares a signature with is the position's own owner
    {"source": "0xd1c2e6b283e111d1a1c1eef00e875d3272ba1186", "file": "contracts/base/ERC721PermitUpgradeable.sol", "line": 70, "has": "address owner = ownerOf(tokenId);"}
    found: contracts/base/ERC721PermitUpgradeable.sol lines 70-70: address owner = ownerOf(tokenId);
- [ok] code-owner: an owner whose account has code is asked through ERC-1271 and never reaches ecrecover
    {"source": "0xd1c2e6b283e111d1a1c1eef00e875d3272ba1186", "file": "contracts/base/ERC721PermitUpgradeable.sol", "lines": [73, 74], "has": "if (Address.isContract(owner)) { require(IERC1271(owner).isValidSignature(digest, abi.encodePacked(r, s, v)) == 0x1626ba7e, 'Unauthorized');"}
    found: contracts/base/ERC721PermitUpgradeable.sol lines 73-74: if (Address.isContract(owner)) { require(IERC1271(owner).isValidSignature(digest, abi.encodePacked(r, s, v)) == 0x1626ba
- [ok] recover-branch: ecrecover runs only in the branch for an owner with no code, and the recovered address must equal that owner
    {"source": "0xd1c2e6b283e111d1a1c1eef00e875d3272ba1186", "file": "contracts/base/ERC721PermitUpgradeable.sol", "lines": [76, 78], "has": "address recoveredAddress = ecrecover(digest, v, r, s); require(recoveredAddress != address(0), 'Invalid signature'); require(recoveredAddress == owner, 'Unauthorized');"}
    found: contracts/base/ERC721PermitUpgradeable.sol lines 76-78: address recoveredAddress = ecrecover(digest, v, r, s); require(recoveredAddress != address(0), 'Invalid signature'); req
- [ok] is-contract: the branch follows the owner's code size at execution time
    {"source": "0xd1c2e6b283e111d1a1c1eef00e875d3272ba1186", "file": "@openzeppelin/contracts/utils/Address.sol", "line": 45, "has": "return account.code.length > 0;"}
    found: @openzeppelin/contracts/utils/Address.sol lines 45-45: return account.code.length > 0;
- [ok] erc1271: the ERC-1271 answer this permit requires is compiled into the deployed code
    {"bytecode": "0xd1c2e6b283e111d1a1c1eef00e875d3272ba1186", "has": "0x1626ba7e"}
    found: present in 24,032 bytes
- [ok] owner-fn: the contract's privileged address at the block is 0x1dc816beed85ec4330e9df11c3613938ebc267b1
    {"call": "0x0512430f6bb4313d286679cf5494dd5657c39a76", "fn": "owner()(address)", "is": "0x1dc816beed85ec4330e9df11c3613938ebc267b1"}
    found: 0x1dc816beed85ec4330e9df11c3613938ebc267b1
- [ok] owner-check: the owner is checked as the caller of the transaction, not by recovering a signature
    {"source": "0xd1c2e6b283e111d1a1c1eef00e875d3272ba1186", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "line": 56, "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 56-56: require(owner() == _msgSender(), "Ownable: caller is not the owner");
- [ok] selfpermit: the other signature this code handles is forwarded to the token's own permit, whose check is the token's
    {"source": "0xd1c2e6b283e111d1a1c1eef00e875d3272ba1186", "file": "contracts/base/SelfPermit.sol", "line": 26, "has": "IERC20Permit(token).permit(msg.sender, address(this), value, deadline, v, r, s);"}
    found: contracts/base/SelfPermit.sol lines 26-26: IERC20Permit(token).permit(msg.sender, address(this), value, deadline, v, r, s);
- [ok] multicall: one delegatecall runs this same code
    {"source": "0xd1c2e6b283e111d1a1c1eef00e875d3272ba1186", "file": "contracts/base/Multicall.sol", "line": 14, "has": "(bool success, bytes memory result) = address(this).delegatecall(data[i]);"}
    found: contracts/base/Multicall.sol lines 14-14: (bool success, bytes memory result) = address(this).delegatecall(data[i]);
- [ok] upgrade-delegatecall: the other delegatecall runs a new implementation during an upgrade, not a signature check
    {"source": "0xd1c2e6b283e111d1a1c1eef00e875d3272ba1186", "file": "@openzeppelin/contracts-upgradeable/proxy/ERC1967/ERC1967UpgradeUpgradeable.sol", "line": 68, "has": "AddressUpgradeable.functionDelegateCall(newImplementation, data);"}
    found: @openzeppelin/contracts-upgradeable/proxy/ERC1967/ERC1967UpgradeUpgradeable.sol lines 68-68: AddressUpgradeable.functionDelegateCall(newImplementation, data);
- [ok] upgrade-gated: the upgrade delegatecall is gated by the owner check, not by a signature
    {"source": "0xd1c2e6b283e111d1a1c1eef00e875d3272ba1186", "file": "contracts/NonfungiblePositionManager.sol", "line": 428, "has": "function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}"}
    found: contracts/NonfungiblePositionManager.sol lines 428-428: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}

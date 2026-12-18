# The author proposes: not-affected

At block 26,438,999 this address runs the verified NFTAMMVaultDeployer contract (11,050 bytes). Its runtime code accepts one selector, 0x778b4d62, which is deploy(address,address,address,address,address,address,uint256,uint16,uint16); every other selector reverts. The verified source of the contract (src/factory/ContractDeployers.sol, lines 51-79) is that single deploy function: it creates an NFTAMMVault and grants roles on the new vault, and makes no signature recovery. The NFTAMMVault it deploys (src/vaults/NFTAMMVault.sol) has no signature path either: its complete import list holds no ECDSA, permit or signature library, it inherits ERC721Holder, ReentrancyGuard, Pausable and AccessControl, and its functions sell, buy, quote, pause and configure fees. The runtime code contains no permit selector (0xd505accf), no EIP-3009 selector and no ERC-1271 selector (0x1626ba7e), and a call with the permit selector reverts. The verified source bundle also holds CollectionToken, an ERC20 with permit, but that is a different contract deployed by CollectionTokenDeployer; this address deploys only NFTAMMVault. No ecrecover path is reachable at this address, so EIP-8151 changes nothing here.

# The author's checks, as run

- [ok] code: the address holds 11,050 bytes of contract code at the block
    {"code": "0x6f7aa737ffef9477541ff48d10ab3a86ddcdcf2f", "is": "contract", "bytes": 11050}
    found: contract, 11,050 bytes
- [ok] sel: the runtime code carries the deploy selector of NFTAMMVaultDeployer
    {"selector": "0x6f7aa737ffef9477541ff48d10ab3a86ddcdcf2f", "fn": "deploy(address,address,address,address,address,address,uint256,uint16,uint16)"}
    found: 0x778b4d62 present
- [ok] src: the verified source of this contract is a single deploy function that creates an NFTAMMVault and grants roles, with no signature recovery
    {"source": "0x6f7aa737ffef9477541ff48d10ab3a86ddcdcf2f", "file": "src/factory/ContractDeployers.sol", "lines": [51, 79], "has": "contract NFTAMMVaultDeployer { function deploy( address token, address collection, address escrow, address treasury, address burnWallet, address stakingVault, uint256 tokensPerNFT, uint16 randomFeeBps, uint16 specificFeeBps ) external returns (address) { NFTAMMVault vault = new NFTAMMVault( token, collection, escrow, treasury, burnWallet, stakingVault, tokensPerNFT, randomFeeBps, specificFeeBps ); vault.grantRole(vault.DEFAULT_ADMIN_ROLE(), msg.sender); vault.grantRole(vault.PAUSER_ROLE(), msg.sender); vault.renounceRole(vault.DEFAULT_ADMIN_ROLE(), address(this)); return address(vault); } }"}
    found: src/factory/ContractDeployers.sol lines 51-79: contract NFTAMMVaultDeployer { function deploy( address token, address collection, address escrow, address treasury, add
- [ok] vaultsrc: the vault this deployer creates inherits only holder, reentrancy, pause and access-control modules
    {"source": "0x6f7aa737ffef9477541ff48d10ab3a86ddcdcf2f", "file": "src/vaults/NFTAMMVault.sol", "line": 34, "has": "contract NFTAMMVault is ERC721Holder, ReentrancyGuard, Pausable, AccessControl {"}
    found: src/vaults/NFTAMMVault.sol lines 34-34: contract NFTAMMVault is ERC721Holder, ReentrancyGuard, Pausable, AccessControl {
- [ok] vaultimports: the vault's complete import list names no signature, ECDSA or permit library
    {"source": "0x6f7aa737ffef9477541ff48d10ab3a86ddcdcf2f", "file": "src/vaults/NFTAMMVault.sol", "lines": [1, 24], "has": "// SPDX-License-Identifier: MIT pragma solidity ^0.8.24; import {IERC20} from \"openzeppelin-contracts/contracts/token/ERC20/IERC20.sol\"; import {SafeERC20} from \"openzeppelin-contracts/contracts/token/ERC20/utils/SafeERC20.sol\"; import {IERC721} from \"openzeppelin-contracts/contracts/token/ERC721/IERC721.sol\"; import {ERC721Holder} from \"openzeppelin-contracts/contracts/token/ERC721/utils/ERC721Holder.sol\"; import {ReentrancyGuard} from \"openzeppelin-contracts/contracts/utils/ReentrancyGuard.sol\"; import {Pausable} from \"openzeppelin-contracts/contracts/utils/Pausable.sol\"; import {AccessControl} from \"openzeppelin-contracts/contracts/access/AccessControl.sol\"; import {IStakingVault} from \"../interfaces/IStakingVault.sol\"; import {ITokenEscrowReserve} from \"../interfaces/ITokenEscrowReserve.sol\"; import { ZeroAddress, EmptyInventory, NotInInventory, SlippageExceeded, InvalidRandomFee, InvalidSpecificFee, InsufficientSwapFee, StalePrice, InvalidPrice } from \"../libs/Errors.sol\"; import {Events} from \"../libs/Events.sol\";"}
    found: src/vaults/NFTAMMVault.sol lines 1-24: // SPDX-License-Identifier: MIT pragma solidity ^0.8.24; import {IERC20} from "openzeppelin-contracts/contracts/token/ER
- [ok] nopermit: the permit selector is absent from the runtime code
    {"selector": "0x6f7aa737ffef9477541ff48d10ab3a86ddcdcf2f", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "absent": true}
    found: 0xd505accf absent
- [ok] noeip3009: the EIP-3009 transferWithAuthorization selector is absent from the runtime code
    {"selector": "0x6f7aa737ffef9477541ff48d10ab3a86ddcdcf2f", "fn": "transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)", "absent": true}
    found: 0xe3ee160e absent
- [ok] no1271: the ERC-1271 selector is absent from the runtime code
    {"bytecode": "0x6f7aa737ffef9477541ff48d10ab3a86ddcdcf2f", "has": "1626ba7e", "absent": true}
    found: absent in 11,050 bytes
- [ok] permitcall: a call with the permit selector reverts: the contract accepts no permit call
    {"call": "0x6f7aa737ffef9477541ff48d10ab3a86ddcdcf2f", "data": "0xd505accf", "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] nonce: the deployer has created one contract at the block
    {"nonce": "0x6f7aa737ffef9477541ff48d10ab3a86ddcdcf2f", "is": 1}
    found: 1

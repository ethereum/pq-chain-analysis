# The author proposes: not-affected

This address is only implementation code behind two proxies and runs no factory of its own: the one-shot initializer was consumed by the constructor at deployment, so the factory cannot be initialized here, the template is unset, and no vault bundle token exists on it, so there is no holder here whose signed permit shortcut could be lost. The code is in use through the proxies 0x6e9b4c2f6bd57b7b924d29b5dcfca1273ecc94a2 (3,713 vault bundles minted) and 0x7594916540e60fc8d6e9ba5c3c83632f7001cf53 (7 minted), which get rows of their own.

Questions:
- Eight more addresses run this code beside this implementation; whether any of them is used on its own was not read here, and the reader adds a row for each copy in use.

# The author's checks, as run

- [ok] code-here: this address holds the 14,253-byte VaultFactory contract code
    {"code": "0x21b346622e607fcc936a320d3ab8224fb36b3c0c", "is": "contract", "bytes": 14253}
    found: contract, 14,253 bytes
- [ok] impl-slot-1: the first proxy's implementation slot points to this address
    {"storage": "0x6e9b4c2f6bd57b7b924d29b5dcfca1273ecc94a2", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x21b346622e607fcc936a320d3ab8224fb36b3c0c"}
    found: 0x00000000000000000000000021b346622e607fcc936a320d3ab8224fb36b3c0c
- [ok] impl-slot-2: the second proxy's implementation slot points to this address
    {"storage": "0x7594916540e60fc8d6e9ba5c3c83632f7001cf53", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x21b346622e607fcc936a320d3ab8224fb36b3c0c"}
    found: 0x00000000000000000000000021b346622e607fcc936a320d3ab8224fb36b3c0c
- [ok] slot-initialized: the one-shot initializer flag is already set at this address, so the factory cannot be initialized now
    {"storage": "0x21b346622e607fcc936a320d3ab8224fb36b3c0c", "slot": "0x0", "is": "0x1"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] init-one-shot: the constructor already ran the one-shot initializer when this code was deployed
    {"source": "0x21b346622e607fcc936a320d3ab8224fb36b3c0c", "file": "contracts/vault/VaultFactory.sol", "lines": [49, 54], "has": "constructor() initializer {}"}
    found: contracts/vault/VaultFactory.sol lines 49-54: /// @custom:oz-upgrades-unsafe-allow constructor constructor() initializer {} // =======================================
- [ok] template-setter: only the one-shot initialize sets the template
    {"source": "0x21b346622e607fcc936a320d3ab8224fb36b3c0c", "file": "contracts/vault/VaultFactory.sol", "lines": [54, 62], "has": "template = _template;"}
    found: contracts/vault/VaultFactory.sol lines 54-62: function initialize(address _template, address _whitelist) public initializer { __ERC721_init("Asset Vault", "AV"); __ER
- [ok] template-here: no template is set at this address
    {"call": "0x21b346622e607fcc936a320d3ab8224fb36b3c0c", "fn": "template()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] supply-here: no vault bundle token exists at this address
    {"call": "0x21b346622e607fcc936a320d3ab8224fb36b3c0c", "fn": "instanceCount()(uint256)", "is": 0}
    found: 0
- [ok] permit-recover: the code's signed shortcut, permit, checks the signature against the token's owner
    {"source": "0x21b346622e607fcc936a320d3ab8224fb36b3c0c", "file": "contracts/ERC721PermitUpgradeable.sol", "lines": [120, 129], "has": "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"}
    found: contracts/ERC721PermitUpgradeable.sol lines 120-129: if (owner != ERC721Upgradeable.ownerOf(tokenId)) revert ERC721P_NotTokenOwner(owner); bytes32 structHash = keccak256( ab
- [ok] proxy1-live: the first proxy is a live factory with 3,713 vault bundles minted
    {"call": "0x6e9b4c2f6bd57b7b924d29b5dcfca1273ecc94a2", "fn": "instanceCount()(uint256)", "is": 3713}
    found: 3713
- [ok] proxy2-live: the second proxy is a live factory with 7 vault bundles minted
    {"call": "0x7594916540e60fc8d6e9ba5c3c83632f7001cf53", "fn": "instanceCount()(uint256)", "is": 7}
    found: 7

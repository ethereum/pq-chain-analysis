# The author proposes: not-affected

This address is the bare implementation of an upgradeable (UUPS) bridge and was never initialized: its initializer flag is 0, its owner is the zero address, its signer set is empty and its signature threshold is 0. No key is stored here for anyone to rotate, so no signer migration can break it. The study's tables record no proxy that runs this code; whether one does needs the Upgraded logs (see questions).

Questions:
- Which proxies, if any, run this code? The dossier and the study's tables (runs.tsv: proxies_here 0, run_by_proxy 0) list none, and finding them needs EIP-1967 Upgraded logs (topic 0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b with this address as topic 1), which the author cannot read. Each proxy in use is its own row.

# The author's checks, as run

- [ok] init: the Initializable flag in slot 0 is unset: __Bridge_init never ran at this address
    {"storage": "0xeab63f2b55885557391b008160d59b36afd5146b", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner: the owner of this address is the zero address
    {"call": "0xeab63f2b55885557391b008160d59b36afd5146b", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signers: getSigners() returns an empty list: the stored signer set at this address is empty
    {"call": "0xeab63f2b55885557391b008160d59b36afd5146b", "is": "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000", "data": "0x94cf795e"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000
- [ok] threshold: the signature threshold at this address was never set
    {"call": "0xeab63f2b55885557391b008160d59b36afd5146b", "fn": "signaturesThreshold()(uint256)", "is": "0"}
    found: 0
- [ok] self: the runtime code embeds its own address, the UUPS marker of code meant to run behind a proxy
    {"bytecode": "0xeab63f2b55885557391b008160d59b36afd5146b", "has": "eab63f2b55885557391b008160d59b36afd5146b"}
    found: present in 15,670 bytes
- [ok] uups: Bridge is a UUPS implementation whose setup runs through the initializer __Bridge_init
    {"source": "0xeab63f2b55885557391b008160d59b36afd5146b", "file": "contracts/bridge/Bridge.sol", "lines": [16, 33], "has": "function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}"}
    found: contracts/bridge/Bridge.sol lines 16-33: contract Bridge is IBridge, UUPSUpgradeable, Signers, Hashes, ERC20Handler, ERC721Handler, ERC1155Handler, NativeHandler
- [ok] notproxy: the address is not itself a proxy: its EIP-1967 implementation slot is empty
    {"storage": "0xeab63f2b55885557391b008160d59b36afd5146b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] recover: withdrawals recover ECDSA signers and compare them with the stored signer set
    {"source": "0xeab63f2b55885557391b008160d59b36afd5146b", "file": "contracts/utils/Signers.sol", "lines": [42, 50], "has": "signers_[i] = signHash_.toEthSignedMessageHash().recover(signatures_[i]);"}
    found: contracts/utils/Signers.sol lines 42-50: function _checkSignatures(bytes32 signHash_, bytes[] calldata signatures_) internal view { address[] memory signers_ = n
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xeab63f2b55885557391b008160d59b36afd5146b"], "is": "0"}
    found: 0

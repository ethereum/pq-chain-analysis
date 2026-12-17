# The author proposes: not-affected

0x12c26138b666360ab2b7a1b149df9cf6642cdfbf is implementation code, not the token users call: it is what the ERC-1967 proxy at 0xf88baf18fab7e330fa0c4f83949e23f52fececce runs (the proxy's implementation slot reads this address, and its code holds that slot's constant), and the study's scan lists that one proxy and no dependent. This address itself is unused: its initializer flag reads 1 while its token state is empty (empty name, zero supply), initialize() reverts with 'Initializable: contract is already initialized' and no other function sets this copy's name, supply or roles (granting a role needs a role holder, and only initialize() creates the first one), so its token state can never be set; its transaction count is 1, the deployment, and it never created a contract; the study's 90-day read counted 0 transactions calling it directly, and its trace window and replay list record no recovery by it. The code's one signature check is permit's ECDSA recovery and its one delegatecall is the upgrade library's, so nothing here recovers for a live copy: the permit path the row is about runs only at the proxy, which is initialized as Granary Token and holds a supply of about 44.5 million GRAIN. The reader files the proxy as its own row.

# The author's checks, as run

- [ok] code-at-impl: this address holds the verified Grain token code, 11,481 bytes of runtime code
    {"code": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "is": "contract", "bytes": 11481}
    found: contract, 11,481 bytes
- [ok] impl-uninitialized-flag: the Initializable flag reads 1: this copy is marked initialized (the constructor set it and initialize() is the only remaining writer)
    {"storage": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "slot": "0x0", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] impl-initialize-reverts: no one can initialize this copy: initialize() reverts for good, so its token state can never be set
    {"call": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "fn": "initialize(address)", "args": ["0x0000000000000000000000000000000000000001"], "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a00000000000000000000000000000000000000000000000000)
- [ok] impl-empty-name: this copy's own token name is the empty string: its state is empty
    {"call": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "fn": "name()(string)", "is": ""}
    found: 
- [ok] impl-zero-supply: this copy's own token supply is 0: no user holds a token of it
    {"call": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-nonce: its transaction count is 1, the deployment: it never created a contract
    {"nonce": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "is": 1}
    found: 1
- [ok] permit-recover: the one signature check in this code is permit's ECDSA recovery (the scanner's one recovery-shaped call, target known)
    {"source": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol", "line": 71, "has": "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol lines 71-71: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
- [ok] upgrade-delegatecall: the one delegatecall the scanner counts is the upgrade library's, not part of the permit path
    {"source": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "file": "@openzeppelin/contracts-upgradeable/proxy/ERC1967/ERC1967UpgradeUpgradeable.sol", "line": 202, "has": "(bool success, bytes memory returndata) = target.delegatecall(data);"}
    found: @openzeppelin/contracts-upgradeable/proxy/ERC1967/ERC1967UpgradeUpgradeable.sol lines 202-202: (bool success, bytes memory returndata) = target.delegatecall(data);
- [ok] proxy-points-here: the proxy's implementation slot reads this address: the code's live use is through the proxy
    {"storage": "0xf88baf18fab7e330fa0c4f83949e23f52fececce", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000012c26138b666360ab2b7a1b149df9cf6642cdfbf"}
    found: 0x00000000000000000000000012c26138b666360ab2b7a1b149df9cf6642cdfbf
- [ok] proxy-is-erc1967: the proxy's code holds the implementation-slot constant: it is an ERC-1967 proxy
    {"bytecode": "0xf88baf18fab7e330fa0c4f83949e23f52fececce", "has": "360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: present in 680 bytes
- [ok] proxy-live-name: the proxy is initialized as Granary Token: the token users call is the proxy
    {"call": "0xf88baf18fab7e330fa0c4f83949e23f52fececce", "fn": "name()(string)", "is": "Granary Token"}
    found: Granary Token
- [ok] proxy-supply: the proxy's token supply is 44,531,223.848418536886309338 GRAIN (18 decimals): the live copy carries users' balances
    {"call": "0xf88baf18fab7e330fa0c4f83949e23f52fececce", "fn": "totalSupply()(uint256)", "is": 44531223848418536886309338}
    found: 44531223848418536886309338

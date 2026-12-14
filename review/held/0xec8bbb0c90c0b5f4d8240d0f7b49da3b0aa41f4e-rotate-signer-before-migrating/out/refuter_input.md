# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ondo's GM issuer stops minting if Alpaca's signer account takes real code

Contract: GMIssuerManager 0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e · project ondo
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x88e7dc15e79fb8531c7a853843d14c634b6c5bca#code)

Why this severity: Breaks only if Alpaca's signing key moves its account to real code; the admin timelock can grant the role to a new key.

What happens: The proxy mints GM tokens only on a request Alpaca signs with ECDSA, checked against the signer role. If that account takes real code, the recovery stops returning it and mints revert until the team replaces the key. Redeems are direct calls; an EIP-7702 delegation keeps working.

What the team can do: Have Alpaca rotate its signing key, then grant the new key the signer role and revoke the old one before that account takes real code.

Evidence:
- [processMint](https://etherscan.io/address/0x88e7dc15e79fb8531c7a853843d14c634b6c5bca#code) recovers the request's signer with ECDSA and requires ALPACA_SIGNER_ROLE; there is no ERC-1271 path.
- The role has [one member](https://etherscan.io/address/0x27b48877b4c056922f2659dd92c7d3ff2595e4dd), an account with no code at block 26,438,999.
- The [timelock](https://etherscan.io/address/0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1) holding the default admin role can grant the signer role to a new key and revoke the old one.

# Sentences of What happens

- what-1: The proxy mints GM tokens only on a request Alpaca signs with ECDSA, checked against the signer role.  (checks: recover, role-name, role-const, mint-call, submitter-role)
- what-2: If that account takes real code, the recovery stops returning it and mints revert until the team replaces the key.  (checks: eip, signer0, signer-code, role-admin, admin0, grant, grant-ok)
- what-3: Redeems are direct calls; an EIP-7702 delegation keeps working.  (checks: eip, redeem-direct)

# Other parts and their checks

- evidence-1: checks recover, ecdsa-lib, role-const, no-1271
- evidence-2: checks signer-count, signer0, signer-code
- evidence-3: checks admin0, role-admin, grant-ok, revoke-ok, timelock
- justification: checks eip, signer0, signer-code, role-admin, admin0, grant, grant-ok, timelock
- action: checks grant, revoke, grant-ok, revoke-ok, admin0
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "ondo"}

# The author's checks, as run

- [ok] author: the verified source names Ondo Finance as its author
    {"source": "0x88e7dc15e79fb8531c7a853843d14c634b6c5bca", "file": "contracts/globalMarkets/issuer/GMIssuerManager.sol", "line": 40, "has": "@author Ondo Finance"}
    found: contracts/globalMarkets/issuer/GMIssuerManager.sol lines 40-40: * @author Ondo Finance
- [ok] recover: the mint's signer is recovered with ECDSA and must hold the signer role
    {"source": "0x88e7dc15e79fb8531c7a853843d14c634b6c5bca", "file": "contracts/globalMarkets/issuer/GMIssuerManager.sol", "lines": [180, 181], "has": "signer = ECDSA.recover(_hashTypedDataV4(IssuerLib.hashMintRequest(req)), signature); if (!hasRole(ALPACA_SIGNER_ROLE, signer)) revert IssuerTypes.InvalidSigner();"}
    found: contracts/globalMarkets/issuer/GMIssuerManager.sol lines 180-181: signer = ECDSA.recover(_hashTypedDataV4(IssuerLib.hashMintRequest(req)), signature); if (!hasRole(ALPACA_SIGNER_ROLE, si
- [ok] role-name: the role is for Alpaca's keys whose signatures authorize mints
    {"source": "0x88e7dc15e79fb8531c7a853843d14c634b6c5bca", "file": "contracts/globalMarkets/issuer/GMIssuerManager.sol", "lines": [67, 68], "has": "Role for the Alpaca signing keys whose EIP-712 signatures authorize mints"}
    found: contracts/globalMarkets/issuer/GMIssuerManager.sol lines 67-68: /// Role for the Alpaca signing keys whose EIP-712 signatures authorize mints bytes32 public constant ALPACA_SIGNER_ROLE
- [ok] role-const: the role is ALPACA_SIGNER_ROLE, keccak of its name
    {"source": "0x88e7dc15e79fb8531c7a853843d14c634b6c5bca", "file": "contracts/globalMarkets/issuer/GMIssuerManager.sol", "line": 68, "has": "bytes32 public constant ALPACA_SIGNER_ROLE = keccak256(\"ALPACA_SIGNER_ROLE\");"}
    found: contracts/globalMarkets/issuer/GMIssuerManager.sol lines 68-68: bytes32 public constant ALPACA_SIGNER_ROLE = keccak256("ALPACA_SIGNER_ROLE");
- [ok] mint-call: a signed request mints the GM token to the named wallet
    {"source": "0x88e7dc15e79fb8531c7a853843d14c634b6c5bca", "file": "contracts/globalMarkets/issuer/issuerLib/IssuerLib.sol", "line": 137, "has": "IRWALike(gmToken).mint(req.walletAddress, gmTokenAmount);"}
    found: contracts/globalMarkets/issuer/issuerLib/IssuerLib.sol lines 137-137: IRWALike(gmToken).mint(req.walletAddress, gmTokenAmount);
- [ok] submitter-role: a submitter holding its own role sends the signed mint
    {"source": "0x88e7dc15e79fb8531c7a853843d14c634b6c5bca", "file": "contracts/globalMarkets/issuer/GMIssuerManager.sol", "line": 139, "has": ") external nonReentrant onlyRole(SUBMITTER_ROLE) {"}
    found: contracts/globalMarkets/issuer/GMIssuerManager.sol lines 139-139: ) external nonReentrant onlyRole(SUBMITTER_ROLE) {
- [ok] redeem-direct: redeems are direct calls that need no signature
    {"source": "0x88e7dc15e79fb8531c7a853843d14c634b6c5bca", "file": "contracts/globalMarkets/issuer/GMIssuerManager.sol", "line": 196, "has": "function redeem(address gmToken, uint256 amount) external nonReentrant {"}
    found: contracts/globalMarkets/issuer/GMIssuerManager.sol lines 196-196: function redeem(address gmToken, uint256 amount) external nonReentrant {
- [ok] ecdsa-lib: the library calls the ecrecover precompile and nothing else
    {"source": "0x88e7dc15e79fb8531c7a853843d14c634b6c5bca", "file": "contracts/external/openzeppelin-v5/contracts/utils/cryptography/ECDSA.sol", "line": 142, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: contracts/external/openzeppelin-v5/contracts/utils/cryptography/ECDSA.sol lines 142-142: address signer = ecrecover(hash, v, r, s);
- [ok] grant: grantRole is open only to the role's admin role
    {"source": "0x88e7dc15e79fb8531c7a853843d14c634b6c5bca", "file": "contracts/external/openzeppelin-v5/contracts-upgradeable/access/AccessControlUpgradeable.sol", "line": 143, "has": "function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))"}
    found: contracts/external/openzeppelin-v5/contracts-upgradeable/access/AccessControlUpgradeable.sol lines 143-143: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
- [ok] revoke: revokeRole is open only to the role's admin role
    {"source": "0x88e7dc15e79fb8531c7a853843d14c634b6c5bca", "file": "contracts/external/openzeppelin-v5/contracts-upgradeable/access/AccessControlUpgradeable.sol", "line": 158, "has": "function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))"}
    found: contracts/external/openzeppelin-v5/contracts-upgradeable/access/AccessControlUpgradeable.sol lines 158-158: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
- [ok] admin-const: DEFAULT_ADMIN_ROLE is the zero role
    {"source": "0x88e7dc15e79fb8531c7a853843d14c634b6c5bca", "file": "contracts/external/openzeppelin-v5/contracts-upgradeable/access/AccessControlUpgradeable.sol", "line": 56, "has": "bytes32 public constant DEFAULT_ADMIN_ROLE = 0x00;"}
    found: contracts/external/openzeppelin-v5/contracts-upgradeable/access/AccessControlUpgradeable.sol lines 56-56: bytes32 public constant DEFAULT_ADMIN_ROLE = 0x00;
- [ok] no-1271: the ERC-1271 selector is not in the implementation's code
    {"bytecode": "0x88e7dc15e79fb8531c7a853843d14c634b6c5bca", "has": "1626ba7e", "absent": true}
    found: absent in 19,128 bytes
- [skip] eip: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] signer-count: the signer role has one member at the block
    {"call": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb"], "is": "1"}
    found: 1
- [ok] signer0: the one signer is 0x27b4...e4dd
    {"call": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb", "0"], "is": "0x27b48877b4c056922f2659dd92c7d3ff2595e4dd"}
    found: 0x27b48877b4c056922f2659dd92c7d3ff2595e4dd
- [ok] signer-has: 0x27b4...e4dd holds the signer role
    {"call": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb", "0x27b48877b4c056922f2659dd92c7d3ff2595e4dd"], "is": true}
    found: True
- [ok] signer-code: the signer's account has no code at the block
    {"code": "0x27b48877b4c056922f2659dd92c7d3ff2595e4dd", "is": "empty"}
    found: empty, 0 bytes
- [ok] role-admin: the signer role's admin is DEFAULT_ADMIN_ROLE
    {"call": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin-count: one account holds the default admin role
    {"call": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": "1"}
    found: 1
- [ok] admin0: the default admin is 0x3715...34f1
    {"call": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0"], "is": "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"}
    found: 0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1
- [ok] grant-ok: a call from the admin installs a new signer key
    {"call": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "fn": "grantRole(bytes32,address)()", "args": ["0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb", "0x1111111111111111111111111111111111111111"], "from": "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1", "is": "0x"}
    found: 
- [ok] grant-denied: any other address cannot grant the signer role
    {"call": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "fn": "grantRole(bytes32,address)()", "args": ["0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb", "0x1111111111111111111111111111111111111111"], "from": "0x2222222222222222222222222222222222222222", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe2517d3f000000)
- [ok] revoke-ok: the admin can revoke the old signer key
    {"call": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "fn": "revokeRole(bytes32,address)()", "args": ["0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb", "0x27b48877b4c056922f2659dd92c7d3ff2595e4dd"], "from": "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1", "is": "0x"}
    found: 
- [ok] timelock: the admin is a timelock with a 7,200-second delay
    {"call": "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1", "fn": "getMinDelay()(uint256)", "args": [], "is": "7200"}
    found: 7200
- [ok] timelock-code: the admin role holder is a contract, not an EOA
    {"code": "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1", "is": "contract"}
    found: contract, 7,171 bytes
- [ok] proposer: the timelock's proposer is 0x71a4...1646
    {"call": "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0"], "is": "0x71a4d411b5f7941dee020417fca30413712f1646"}
    found: 0x71a4d411b5f7941dee020417fca30413712f1646
- [ok] proposer-code: the proposer is a contract, a Safe
    {"code": "0x71a4d411b5f7941dee020417fca30413712f1646", "is": "contract"}
    found: contract, 171 bytes
- [ok] safe-version: the proposer is a Gnosis Safe 1.4.1
    {"call": "0x71a4d411b5f7941dee020417fca30413712f1646", "fn": "VERSION()(string)", "args": [], "is": "1.4.1"}
    found: 1.4.1
- [ok] safe-threshold: the Safe needs 4 owner signatures to act
    {"call": "0x71a4d411b5f7941dee020417fca30413712f1646", "fn": "getThreshold()(uint256)", "args": [], "is": "4"}
    found: 4
- [ok] safe-nonce: the Safe has executed 183 transactions, so it is live
    {"call": "0x71a4d411b5f7941dee020417fca30413712f1646", "fn": "nonce()(uint256)", "args": [], "is": "183"}
    found: 183
- [ok] mints-paused: mints are not paused at the block
    {"call": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "fn": "mintsPaused()(bool)", "args": [], "is": false}
    found: False
- [ok] network: the proxy is initialized with the ethereum network
    {"call": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "fn": "network()(string)", "args": [], "is": "ethereum"}
    found: ethereum
- [ok] submitter0: one submitter holds the relayer role
    {"call": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0xe1a65d1a914580ff6931bc952f0fb26573e9282358a4458bceb9ccc6d923d041", "0"], "is": "0xbef069828ed464cb6c41b60e608749e4fe76edaf"}
    found: 0xbef069828ed464cb6c41b60e608749e4fe76edaf
- [ok] submitter-nonce: the submitter has sent 101 transactions, a live relayer
    {"nonce": "0xbef069828ed464cb6c41b60e608749e4fe76edaf", "is": "101"}
    found: 101
- [ok] impl-slot: the EIP-1967 implementation slot holds 0x88e7...5bca
    {"storage": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000088e7dc15e79fb8531c7a853843d14c634b6c5bca"}
    found: 0x00000000000000000000000088e7dc15e79fb8531c7a853843d14c634b6c5bca
- [ok] admin-slot: the EIP-1967 admin slot holds 0x48f4...4760
    {"storage": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x00000000000000000000000048f4197fd803cd83b98bd8a097eed8af218b4760"}
    found: 0x00000000000000000000000048f4197fd803cd83b98bd8a097eed8af218b4760
- [ok] proxy-code: the proxy has 2,103 bytes of code
    {"code": "0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e", "is": "contract", "bytes": 2103}
    found: contract, 2,103 bytes
- [ok] impl-code: the implementation has 19,128 bytes of code
    {"code": "0x88e7dc15e79fb8531c7a853843d14c634b6c5bca", "is": "contract", "bytes": 19128}
    found: contract, 19,128 bytes
- [ok] proxyadmin-code: the proxy admin is a contract, a ProxyAdmin
    {"code": "0x48f4197fd803cd83b98bd8a097eed8af218b4760", "is": "contract"}
    found: contract, 1,751 bytes
- [ok] proxyadmin-owner: the proxy admin is owned by the same timelock
    {"call": "0x48f4197fd803cd83b98bd8a097eed8af218b4760", "fn": "owner()(address)", "args": [], "is": "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"}
    found: 0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1

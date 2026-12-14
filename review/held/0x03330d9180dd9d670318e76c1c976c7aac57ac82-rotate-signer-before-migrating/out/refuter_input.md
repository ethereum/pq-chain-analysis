# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Replace the registrar keys before their accounts take real code

Contract: IssueToken 0x03330d9180dd9d670318e76c1c976c7aac57ac82
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 4 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x03330d9180dd9d670318e76c1c976c7aac57ac82#code)

Why this severity: Nothing breaks until a registrar's account takes real code, and the platform key can replace a registrar first.

What happens: Self-registration needs an ECDSA signature recovering to a registrar the controller lists. A registrar whose account takes real code recovers nothing, so the call reverts; an EIP-7702 delegation still works. The platform's admin key can replace a registrar; the token is not activated at the block.

What the team can do: Before a registrar's account takes real code, add a replacement registrar key in the controller; registrars can whitelist users directly.

Evidence:
- [whitelistUserWithRegKey](https://etherscan.io/address/0x03330d9180dd9d670318e76c1c976c7aac57ac82#code) recovers the signer with ecrecover and accepts only an address the controller lists as a registrar.
- [The controller](https://etherscan.io/address/0x13eafb2eb779772C7103F211D15eE4160D69A5f4#code) lists two registrars, and a call from the platform key adds or removes one.
- [The token](https://etherscan.io/address/0x03330d9180dd9d670318e76c1c976c7aac57ac82#code) is not activated and no user is whitelisted at the block.

# Sentences of What happens

- what-1: Self-registration needs an ECDSA signature recovering to a registrar the controller lists.  (checks: recover, recover-call, compare, controller)
- what-2: A registrar whose account takes real code recovers nothing, so the call reverts; an EIP-7702 delegation still works.  (checks: recover, compare, no-1271, no-1271-legacy)
- what-3: The platform's admin key can replace a registrar; the token is not activated at the block.  (checks: add, remove, inactive)

# Other parts and their checks

- evidence-1: checks recover, compare
- evidence-2: checks reg-a, reg-b, add, remove
- evidence-3: checks inactive, wl-count
- justification: checks compare, add, remove
- action: checks add, remove, direct
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: recoverSigner returns the ecrecover precompile's answer
    {"source": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "file": "contracts/IssueToken.sol", "line": 1406, "has": "return ecrecover(hash, v, r, s);"}
    found: contracts/IssueToken.sol lines 1406-1406: return ecrecover(hash, v, r, s);
- [ok] recover-call: whitelistUserWithRegKey recovers the registrar's signature
    {"source": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "file": "contracts/IssueToken.sol", "line": 1340, "has": "recoveredSigner = recoverSigner(ethSignedMessageHash, registrarSignedMessage);"}
    found: contracts/IssueToken.sol lines 1340-1340: recoveredSigner = recoverSigner(ethSignedMessageHash, registrarSignedMessage);
- [ok] compare: the recovered address must be a Registrar or ThirdPartyRegistrar of the controller, else NotRegistrar
    {"source": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "file": "contracts/IssueToken.sol", "lines": [1344, 1350], "has": "KECCAK_REGISTRAR, recoveredSigner"}
    found: contracts/IssueToken.sol lines 1344-1350: if (!_ctrlDouble( KECCAK_REGISTRAR, recoveredSigner, KECCAK_THIRD_PARTY_REGISTRAR, recoveredSigner, false // OR logic: R
- [ok] controller: the check is a call to the token's controller
    {"source": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "file": "contracts/IssueToken.sol", "lines": [511, 513], "has": "IController(peerTreasuryController).isOfficialDoubleEntityFast(t1, a1, t2, a2, isAnd)"}
    found: contracts/IssueToken.sol lines 511-513: function _ctrlDouble(bytes32 t1, address a1, bytes32 t2, address a2, bool isAnd) internal view returns (bool) { return I
- [ok] immutable: the controller address is fixed at deployment
    {"source": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "file": "contracts/ExecutivePeerTreasury.sol", "line": 204, "has": "address public immutable peerTreasuryController;"}
    found: contracts/ExecutivePeerTreasury.sol lines 204-204: address public immutable peerTreasuryController;
- [ok] open: the signed whitelisting function is external and has no activation or gating guard
    {"source": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "file": "contracts/IssueToken.sol", "line": 1306, "has": "function whitelistUserWithRegKey(address user, bool isUS, bytes calldata registrarSignedMessage,  string calldata registrationNote, uint64 expiry) external returns (address recoveredSigner) {"}
    found: contracts/IssueToken.sol lines 1306-1306: function whitelistUserWithRegKey(address user, bool isUS, bytes calldata registrarSignedMessage, string calldata registr
- [ok] direct: a registrar can add whitelist entries itself by direct call
    {"source": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "file": "contracts/IssueToken.sol", "lines": [1126, 1143], "has": "KECCAK_REGISTRAR, msg.sender"}
    found: contracts/IssueToken.sol lines 1126-1143: function addWhitelistedUsers(WhitelistEntry[] calldata entries) external { // Security: msg.sender is SmartContract OR m
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "has": "1626ba7e", "absent": true}
    found: absent in 24,309 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "has": "20c13b0b", "absent": true}
    found: absent in 24,309 bytes
- [ok] reg-a: the controller lists 0xEAD140AF0ec3de7D47C18efc17b1B1e479f2326c as a Registrar at the block
    {"call": "0x13eafb2eb779772c7103f211d15ee4160d69a5f4", "fn": "isOfficialEntityFast(bytes32,address)(bool)", "args": ["0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f", "0xead140af0ec3de7d47c18efc17b1b1e479f2326c"], "is": "true"}
    found: True
- [ok] reg-b: the controller lists 0x60C45e6db8d82A660caC6de8c90c603b1B174023 as a Registrar at the block
    {"call": "0x13eafb2eb779772c7103f211d15ee4160d69a5f4", "fn": "isOfficialEntityFast(bytes32,address)(bool)", "args": ["0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f", "0x60c45e6db8d82a660cac6de8c90c603b1b174023"], "is": "true"}
    found: True
- [ok] reg-count: two registrars are registered on the controller
    {"call": "0x13eafb2eb779772c7103f211d15ee4160d69a5f4", "fn": "getEntityCount(bytes32)(uint256)", "args": ["0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f"], "is": 2}
    found: 2
- [ok] reg-a-code: that registrar's account has no code: an ECDSA key controls it
    {"code": "0xead140af0ec3de7d47c18efc17b1b1e479f2326c", "is": "empty"}
    found: empty, 0 bytes
- [ok] reg-b-code: the second registrar's account has no code: an ECDSA key controls it
    {"code": "0x60c45e6db8d82a660cac6de8c90c603b1b174023", "is": "empty"}
    found: empty, 0 bytes
- [ok] add: the platform key the controller lists as US Fintech LLC can add a registrar (a simulated call)
    {"call": "0x13eafb2eb779772c7103f211d15ee4160d69a5f4", "fn": "addOfficialEntity(string,address,string,string)(bool)", "args": ["Registrar", "0x0000000000000000000000000000000000000001", "check", "check"], "from": "0xead140af0ec3de7d47c18efc17b1b1e479f2326c", "is": "true"}
    found: True
- [ok] remove: the same key can remove a registrar, so a registrar key can be replaced
    {"call": "0x13eafb2eb779772c7103f211d15ee4160d69a5f4", "fn": "removeOfficialEntity(string,address)(bool)", "args": ["Registrar", "0x60c45e6db8d82a660cac6de8c90c603b1b174023"], "from": "0xead140af0ec3de7d47c18efc17b1b1e479f2326c", "is": "true"}
    found: True
- [ok] inactive: the token is not activated at the block
    {"call": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "fn": "isActivated()(bool)", "is": "false"}
    found: False
- [ok] fee: the activation fee is zero
    {"call": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "fn": "getTotalActivationFee()(uint256)", "is": 0}
    found: 0
- [ok] dm: a distribution manager is set, so the activation call does not revert on it
    {"call": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "fn": "distributionManager()(address)", "is": "0xeC8805Aa5e6f83fe9B97113DF871baf0b51E2a68"}
    found: 0xec8805aa5e6f83fe9b97113df871baf0b51e2a68
- [ok] activate: with a zero fee the activation call sets the token active for anyone who sends it
    {"source": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "file": "contracts/IssueToken.sol", "lines": [1629, 1634], "has": "isActivated = true;"}
    found: contracts/IssueToken.sol lines 1629-1634: // If total fee is zero, activate immediately (no permit needed) if (totalActivationFee == 0) { isActivated = true; emit
- [ok] wl-count: no user is whitelisted at the block
    {"call": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "fn": "getWhitelistedUserCount()(uint256)", "is": 0}
    found: 0
- [ok] gating: gating is on: a whitelisted receiver is what the transfer check lets through
    {"call": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "fn": "gatingActive()(bool)", "is": "true"}
    found: True
- [ok] gate: the whitelist entry is what the gating check reads
    {"source": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "file": "contracts/IssueToken.sol", "line": 727, "has": "return whitelistedUsers[user].length > 0 && !isUserRestricted[user];"}
    found: contracts/IssueToken.sol lines 727-727: return whitelistedUsers[user].length > 0 && !isUserRestricted[user];
- [ok] supply: the token has a supply at this address: it is in use here
    {"call": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "fn": "totalSupply()(uint256)", "is": 210000000000000000000000000}
    found: 210000000000000000000000000
- [ok] held: the whole supply sits at the token itself
    {"call": "0x03330d9180dd9d670318e76c1c976c7aac57ac82", "fn": "balanceOf(address)(uint256)", "args": ["0x03330d9180dd9d670318e76c1c976c7aac57ac82"], "is": 210000000000000000000000000}
    found: 210000000000000000000000000

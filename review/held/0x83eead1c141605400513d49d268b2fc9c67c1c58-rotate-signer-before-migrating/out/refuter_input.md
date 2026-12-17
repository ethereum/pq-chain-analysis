# The author proposes: not-affected

Not used on its own: this is the Aragon Agent base code, petrified at deploy (initialization block set to the maximum), so it can never be initialized. Its designated signer and kernel are zero at the block, canPerform returns false while uninitialized, so setDesignatedSigner and presignHash can never pass their role checks, and isValidSignature returns false for every hash. Aragon app proxies run this code with their own state; none was identified here (see questions).

Questions:
- Which Aragon AppProxy instances run this base (kernel SetApp logs with app = 0x83eead1c141605400513d49d268b2fc9c67c1c58)? Each is its own row; find.py has no card, triage entry or row naming a proxy of it, and no proxy can be named without reading logs.

# The author's checks, as run

- [ok] petrified: the base instance is petrified
    {"call": "0x83eead1c141605400513d49d268b2fc9c67c1c58", "fn": "isPetrified()(bool)", "is": "true"}
    found: True
- [ok] initblock: the initialization block is set to uint256 max, a block that never comes
    {"call": "0x83eead1c141605400513d49d268b2fc9c67c1c58", "fn": "getInitializationBlock()(uint256)", "is": "115792089237316195423570985008687907853269984665640564039457584007913129639935"}
    found: 115792089237316195423570985008687907853269984665640564039457584007913129639935
- [ok] notinit: the contract is not initialized
    {"call": "0x83eead1c141605400513d49d268b2fc9c67c1c58", "fn": "hasInitialized()(bool)", "is": "false"}
    found: False
- [ok] signer0: no designated signer is set
    {"call": "0x83eead1c141605400513d49d268b2fc9c67c1c58", "fn": "designatedSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] kernel0: no kernel is linked, so no permission can be granted
    {"call": "0x83eead1c141605400513d49d268b2fc9c67c1c58", "fn": "kernel()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] autopetrify: the constructor petrifies base instances, rendering them uninitializable
    {"source": "0x83eead1c141605400513d49d268b2fc9c67c1c58", "file": "Agent.sol", "lines": [519, 523], "has": "petrify();"}
    found: Agent.sol lines 519-523: constructor() public { // Immediately petrify base (non-proxy) instances of inherited contracts on deploy. // This rende
- [ok] canperform: canPerform returns false while uninitialized or with no kernel
    {"source": "0x83eead1c141605400513d49d268b2fc9c67c1c58", "file": "Agent.sol", "lines": [1115, 1127], "has": "if (!hasInitialized()) {"}
    found: Agent.sol lines 1115-1127: function canPerform(address _sender, bytes32 _role, uint256[] _params) public view returns (bool) { if (!hasInitialized(
- [ok] setter: setDesignatedSigner needs a role that canPerform grants
    {"source": "0x83eead1c141605400513d49d268b2fc9c67c1c58", "file": "Agent.sol", "lines": [1362, 1364], "has": "authP(DESIGNATE_SIGNER_ROLE, arr(_designatedSigner))"}
    found: Agent.sol lines 1362-1364: function setDesignatedSigner(address _designatedSigner) external authP(DESIGNATE_SIGNER_ROLE, arr(_designatedSigner))
- [ok] presign: presignHash needs a role that canPerform grants
    {"source": "0x83eead1c141605400513d49d268b2fc9c67c1c58", "file": "Agent.sol", "lines": [1383, 1385], "has": "authP(ADD_PRESIGNED_HASH_ROLE, arr(_hash))"}
    found: Agent.sol lines 1383-1385: function presignHash(bytes32 _hash) external authP(ADD_PRESIGNED_HASH_ROLE, arr(_hash))
- [ok] nosigner: with no designated signer, isValidSignature returns invalid without recovering
    {"source": "0x83eead1c141605400513d49d268b2fc9c67c1c58", "file": "Agent.sol", "lines": [1425, 1426], "has": "isValid = false;"}
    found: Agent.sol lines 1425-1426: if (designatedSigner == address(0)) { isValid = false;
- [ok] reinit: initialize reverts: the base cannot be initialized
    {"call": "0x83eead1c141605400513d49d268b2fc9c67c1c58", "fn": "initialize()", "reverts_with": "INIT_ALREADY_INITIALIZED"}
    found: reverted (eth_call: {'message': 'execution reverted: INIT_ALREADY_INITIALIZED', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Wallkanda edition minting stops if its operator key moves to real code

Contract: EditionsRegistry 0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f · project wallkanda
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x331d1793b29866659ef9ab6635028c176c58ce06#code)

Why this severity: Minting works until an operator account takes real code; the owner can add a new operator first.

What happens: This NFT editions contract mints a new edition when an operator key has signed the user's address and data, checked with ECDSA. If an operator account moves to real code, the mints it signs fail; an EIP-7702 delegation keeps working. Minting is not paused; no edition has been minted since June 2022.

What the team can do: Add a new operator key with addOperators and remove the old one before an operator account moves to real code.

Evidence:
- [requireOperatorSignature](https://etherscan.io/address/0x331d1793b29866659ef9ab6635028c176c58ce06#code) accepts a mint when the address ecrecover returns is a stored operator.
- [addOperators and removeOperators](https://etherscan.io/address/0x331d1793b29866659ef9ab6635028c176c58ce06#code) let the owner, a key without code, change the operators.

# Sentences of What happens

- what-1: This NFT editions contract mints a new edition when an operator key has signed the user's address and data, checked with ECDSA.  (checks: mint-sig, ecdsa, recover)
- what-2: If an operator account moves to real code, the mints it signs fail; an EIP-7702 delegation keeps working.  (checks: ecdsa, recover)
- what-3: Minting is not paused; no edition has been minted since June 2022.  (checks: paused, minted, minted-before, minted-since)

# Other parts and their checks

- evidence-1: checks ecdsa, recover, mint-sig
- evidence-2: checks add, remove, owner, owner-eoa
- justification: checks ecdsa, mint-sig, add, owner, owner-eoa
- action: checks add, remove, owner, owner-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "wallkanda"}

# The author's checks, as run

- [ok] mint-sig: mint requires an operator signature over the sender and data
    {"source": "0x331d1793b29866659ef9ab6635028c176c58ce06", "file": "contracts/EditionsRegistry.sol", "lines": [104, 105], "has": "requireOperatorSignature(message, v, r, s);"}
    found: contracts/EditionsRegistry.sol lines 104-105: bytes32 message = prepareMessage(msg.sender, data); requireOperatorSignature(message, v, r, s);
- [ok] ecdsa: the recovered address must be a stored operator
    {"source": "0x331d1793b29866659ef9ab6635028c176c58ce06", "file": "contracts/Access/OwnerOperatorControlWithSignature.sol", "line": 16, "has": "require(isOperator(recoverSigner(message, v, r, s)), 'Wrong Signature');"}
    found: contracts/Access/OwnerOperatorControlWithSignature.sol lines 16-16: require(isOperator(recoverSigner(message, v, r, s)), 'Wrong Signature');
- [ok] recover: recoverSigner uses ecrecover on the signed-message hash
    {"source": "0x331d1793b29866659ef9ab6635028c176c58ce06", "file": "contracts/Access/OwnerOperatorControlWithSignature.sol", "lines": [30, 39], "has": "ecrecover("}
    found: contracts/Access/OwnerOperatorControlWithSignature.sol lines 30-39: return ecrecover( keccak256( abi.encodePacked( '\x19Ethereum Signed Message:\n32', message ) ), v, r,
- [ok] add: the owner can add operators
    {"source": "0x331d1793b29866659ef9ab6635028c176c58ce06", "file": "contracts/Access/OwnableOperatorControl.sol", "lines": [24, 28], "has": "function addOperators(address[] calldata operators) external onlyOwner {"}
    found: contracts/Access/OwnableOperatorControl.sol lines 24-28: function addOperators(address[] calldata operators) external onlyOwner { for (uint256 i; i < operators.length; i++) { _a
- [ok] remove: the owner can remove operators
    {"source": "0x331d1793b29866659ef9ab6635028c176c58ce06", "file": "contracts/Access/OwnableOperatorControl.sol", "lines": [30, 34], "has": "_operators[operators[i]] = false;"}
    found: contracts/Access/OwnableOperatorControl.sol lines 30-34: function removeOperators(address[] calldata operators) external onlyOwner { for (uint256 i; i < operators.length; i++) {
- [ok] owner: the owner at the block
    {"call": "0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f", "fn": "owner()(address)", "is": "0x7c2fd19ae183407230f929794ce4d50ce6569b0c"}
    found: 0x7c2fd19ae183407230f929794ce4d50ce6569b0c
- [ok] owner-eoa: the owner is an account without code
    {"code": "0x7c2fd19ae183407230f929794ce4d50ce6569b0c", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner key has sent transactions
    {"nonce": "0x7c2fd19ae183407230f929794ce4d50ce6569b0c", "min": 63}
    found: 63
- [ok] paused: minting is not paused
    {"call": "0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] minted: 53 editions have been created
    {"call": "0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f", "fn": "currentId()(uint256)", "is": 53}
    found: 53
- [ok] minted-earlier: the count was already 53 at block 24,000,000
    {"call": "0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f", "fn": "currentId()(uint256)", "is": 53, "at": 24000000}
    found: 53
- [ok] owner-not-op: the owner key is not itself an operator
    {"call": "0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f", "fn": "isOperator(address)(bool)", "args": ["0x7c2fd19ae183407230f929794ce4d50ce6569b0c"], "is": false}
    found: False
- [ok] team: the contract's own metadata link names the Wallkanda contracts
    {"call": "0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f", "fn": "contractURI()(string)", "is": "https://raw.githubusercontent.com/stendhal-labs/wallkanda-contracts/main/contracts-metadata/mainnet.json"}
    found: https://raw.githubusercontent.com/stendhal-labs/wallkanda-contracts/main/contracts-metadata/mainnet.json
- [ok] minted-before: 52 editions before block 14,995,634
    {"call": "0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f", "fn": "currentId()(uint256)", "is": 52, "at": 14995633}
    found: 52
- [ok] minted-since: the 53rd and last edition was created at block 14,995,634 (2022-06-20); it is still 53 at the block
    {"call": "0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f", "fn": "currentId()(uint256)", "is": 53, "at": 14995634}
    found: 53

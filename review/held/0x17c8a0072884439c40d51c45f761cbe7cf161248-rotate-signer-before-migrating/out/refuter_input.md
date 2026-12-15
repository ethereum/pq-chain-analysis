# The author proposes: not-affected

This EditionsRegistry is implementation code that is not used on its own: at the block owner() is the zero address and currentId() is 0, so no edition was ever minted here. mint, the one signed path, requires the recovered signer to be an operator, and with no owner nobody can add one through addOperators; nothing at this address relies on any key, so no key holder exists whose migration could break it. The deployer's proxy 0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f runs implementation 0x331d1793b29866659ef9ab6635028c176c58ce06 at the block.

# The author's checks, as run

- [ok] owner: no owner is set, so owner-only addOperators cannot be called
    {"call": "0x17c8a0072884439c40d51c45f761cbe7cf161248", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] minted: no edition was ever minted through mint
    {"call": "0x17c8a0072884439c40d51c45f761cbe7cf161248", "fn": "currentId()(uint256)", "is": "0"}
    found: 0
- [ok] addop-owner: the only other way to add operators is owner-only
    {"source": "0x17c8a0072884439c40d51c45f761cbe7cf161248", "file": "contracts/Access/OwnableOperatorControl.sol", "line": 24, "has": "function addOperators(address[] calldata operators) external onlyOwner {"}
    found: contracts/Access/OwnableOperatorControl.sol lines 24-24: function addOperators(address[] calldata operators) external onlyOwner {
- [ok] op-check: a signature counts only if its recovered signer is a stored operator
    {"source": "0x17c8a0072884439c40d51c45f761cbe7cf161248", "file": "contracts/Access/OwnerOperatorControlWithSignature.sol", "line": 16, "has": "require(isOperator(recoverSigner(message, v, r, s)), 'Wrong Signature');"}
    found: contracts/Access/OwnerOperatorControlWithSignature.sol lines 16-16: require(isOperator(recoverSigner(message, v, r, s)), 'Wrong Signature');
- [ok] mint-sig: mint requires an operator's signature
    {"source": "0x17c8a0072884439c40d51c45f761cbe7cf161248", "file": "contracts/EditionsRegistry.sol", "line": 103, "has": "requireOperatorSignature(message, v, r, s);"}
    found: contracts/EditionsRegistry.sol lines 103-103: requireOperatorSignature(message, v, r, s);
- [ok] proxy-now: the deployer's proxy runs another implementation at the block
    {"storage": "0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000331d1793b29866659ef9ab6635028c176c58ce06"}
    found: 0x000000000000000000000000331d1793b29866659ef9ab6635028c176c58ce06

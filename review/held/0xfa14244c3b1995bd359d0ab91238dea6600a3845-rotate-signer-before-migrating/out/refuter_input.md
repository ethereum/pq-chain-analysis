# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
wPIRL bridge validators must rotate keys before moving to real code

Contract: EternalStorageProxy 0xfa14244c3b1995bd359d0ab91238dea6600a3845
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x0da80978128007ae9d8c69f957b43062f641be99#code)

Why this severity: Nothing breaks unless a validator moves to real code, and the owner can replace its key first.

What happens: This bridge mints wPIRL on Ethereum when one of its three validators signs the transfer with ECDSA. A validator whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its validators and owner have sent nothing since June 2024.

What the team can do: Replace a validator's key with addValidator and removeValidator before that validator's account moves to real code.

Evidence:
- [executeSignatures](https://etherscan.io/address/0x0da80978128007ae9d8c69f957b43062f641be99#code) recovers each signature with ecrecover and requires the signer to be a listed validator.
- [addValidator and removeValidator](https://etherscan.io/address/0xf82fddb81bb48b251d544b0b4b7402566403e39c#code) let the validator set's owner replace a validator.

# Sentences of What happens

- what-1: This bridge mints wPIRL on Ethereum when one of its three validators signs the transfer with ECDSA.  (checks: exec, ecdsa, isval, mint, vc, req, count, token, sym)
- what-2: A validator whose account moves to real code stops counting; an EIP-7702 delegation keeps working.  (checks: ecdsa, isval, c1, c2, c3)
- what-3: Its validators and owner have sent nothing since June 2024.  (checks: n1a, n1b, n2a, n2b, n3a, n3b, noa, nob)

# Other parts and their checks

- evidence-1: checks exec, ecdsa, isval
- evidence-2: checks add, remove, onlyowner, vowner
- justification: checks ecdsa, isval, add, remove, vowner, co
- action: checks add, remove, vowner, onlyowner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"proxy_of": "0x0da80978128007ae9d8c69f957b43062f641be99", "upgradeable": "yes"}

# The author's checks, as run

- [ok] impl: the proxy runs ForeignBridgeNativeToErc at 0x0da80978
    {"call": "0xfa14244c3b1995bd359d0ab91238dea6600a3845", "fn": "implementation()(address)", "is": "0x0da80978128007ae9d8c69f957b43062f641be99"}
    found: 0x0da80978128007ae9d8c69f957b43062f641be99
- [ok] upg: the upgradeability owner can replace the implementation
    {"source": "0xfa14244c3b1995bd359d0ab91238dea6600a3845", "file": "EternalStorageProxy.sol", "line": 300, "has": "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"}
    found: EternalStorageProxy.sol lines 300-300: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
- [ok] powner: the proxy's upgradeability owner
    {"call": "0xfa14244c3b1995bd359d0ab91238dea6600a3845", "fn": "upgradeabilityOwner()(address)", "is": "0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2"}
    found: 0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2
- [ok] exec: executeSignatures checks the validators' signatures before relaying
    {"source": "0x0da80978128007ae9d8c69f957b43062f641be99", "file": "ForeignBridgeNativeToErc.sol", "lines": [910, 911], "has": "Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);"}
    found: ForeignBridgeNativeToErc.sol lines 910-911: function executeSignatures(bytes message, bytes signatures) external { Message.hasEnoughValidSignatures(message, signatu
- [ok] ecdsa: each signature is recovered with ecrecover
    {"source": "0x0da80978128007ae9d8c69f957b43062f641be99", "file": "ForeignBridgeNativeToErc.sol", "line": 270, "has": "address recoveredAddress = ecrecover(hash, v, r, s);"}
    found: ForeignBridgeNativeToErc.sol lines 270-270: address recoveredAddress = ecrecover(hash, v, r, s);
- [ok] isval: the recovered address must be a listed validator
    {"source": "0x0da80978128007ae9d8c69f957b43062f641be99", "file": "ForeignBridgeNativeToErc.sol", "line": 271, "has": "require(_validatorContract.isValidator(recoveredAddress));"}
    found: ForeignBridgeNativeToErc.sol lines 271-271: require(_validatorContract.isValidator(recoveredAddress));
- [ok] mint: a relayed message mints the bridged token to the recipient
    {"source": "0x0da80978128007ae9d8c69f957b43062f641be99", "file": "ForeignBridgeNativeToErc.sol", "line": 1352, "has": "return IBurnableMintableERC677Token(erc677token()).mint(_recipient, valueToMint);"}
    found: ForeignBridgeNativeToErc.sol lines 1352-1352: return IBurnableMintableERC677Token(erc677token()).mint(_recipient, valueToMint);
- [ok] vc: the validator set the bridge trusts
    {"call": "0xfa14244c3b1995bd359d0ab91238dea6600a3845", "fn": "validatorContract()(address)", "is": "0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba"}
    found: 0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba
- [ok] req: one validator signature is required
    {"call": "0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba", "fn": "requiredSignatures()(uint256)", "is": "1"}
    found: 1
- [ok] count: the set has three validators
    {"call": "0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba", "fn": "validatorCount()(uint256)", "is": "3"}
    found: 3
- [ok] token: the token the bridge mints
    {"call": "0xfa14244c3b1995bd359d0ab91238dea6600a3845", "fn": "erc677token()(address)", "is": "0xfcf8a5b6c0959cb0d3425afc3b9b39ff79bf5f12"}
    found: 0xfcf8a5b6c0959cb0d3425afc3b9b39ff79bf5f12
- [ok] sym: the minted token is wPIRL
    {"call": "0xfcf8a5b6c0959cb0d3425afc3b9b39ff79bf5f12", "fn": "symbol()(string)", "is": "wPIRL"}
    found: wPIRL
- [ok] add: the owner can add a validator
    {"source": "0xf82fddb81bb48b251d544b0b4b7402566403e39c", "file": "BridgeValidators.sol", "line": 356, "has": "function addValidator(address _validator) external onlyOwner {"}
    found: BridgeValidators.sol lines 356-356: function addValidator(address _validator) external onlyOwner {
- [ok] remove: the owner can remove a validator
    {"source": "0xf82fddb81bb48b251d544b0b4b7402566403e39c", "file": "BridgeValidators.sol", "line": 361, "has": "function removeValidator(address _validator) external onlyOwner {"}
    found: BridgeValidators.sol lines 361-361: function removeValidator(address _validator) external onlyOwner {
- [ok] onlyowner: owner functions check the caller directly, not a signature
    {"source": "0xf82fddb81bb48b251d544b0b4b7402566403e39c", "file": "BridgeValidators.sol", "line": 52, "has": "require(msg.sender == owner());"}
    found: BridgeValidators.sol lines 52-52: require(msg.sender == owner());
- [ok] vowner: the validator set's owner
    {"call": "0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba", "fn": "owner()(address)", "is": "0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2"}
    found: 0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2
- [ok] n1a: validator 1's nonce at block 20,000,000 (2024-06-01)
    {"nonce": "0xeaaaedd8a813b03e4eab38d17fb5230aa1561a33", "is": 41, "at": 20000000}
    found: 41
- [ok] n1b: validator 1's nonce is unchanged at the block
    {"nonce": "0xeaaaedd8a813b03e4eab38d17fb5230aa1561a33", "is": 41}
    found: 41
- [ok] n2a: validator 2's nonce at block 20,000,000
    {"nonce": "0x005ec931085c038b3f93c4c75035864d29a6ecbf", "is": 36, "at": 20000000}
    found: 36
- [ok] n2b: validator 2's nonce is unchanged at the block
    {"nonce": "0x005ec931085c038b3f93c4c75035864d29a6ecbf", "is": 36}
    found: 36
- [ok] n3a: validator 3's nonce at block 20,000,000
    {"nonce": "0x040b91153cb61aa4badf5c84ed27370787a478f4", "is": 23, "at": 20000000}
    found: 23
- [ok] n3b: validator 3's nonce is unchanged at the block
    {"nonce": "0x040b91153cb61aa4badf5c84ed27370787a478f4", "is": 23}
    found: 23
- [ok] noa: the owner's nonce at block 20,000,000
    {"nonce": "0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2", "is": 39, "at": 20000000}
    found: 39
- [ok] nob: the owner's nonce is unchanged at the block
    {"nonce": "0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2", "is": 39}
    found: 39
- [ok] c1: this account has no code at the block
    {"code": "0xeaaaedd8a813b03e4eab38d17fb5230aa1561a33", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: this account has no code at the block
    {"code": "0x005ec931085c038b3f93c4c75035864d29a6ecbf", "is": "empty"}
    found: empty, 0 bytes
- [ok] c3: this account has no code at the block
    {"code": "0x040b91153cb61aa4badf5c84ed27370787a478f4", "is": "empty"}
    found: empty, 0 bytes
- [ok] co: this account has no code at the block
    {"code": "0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2", "is": "empty"}
    found: empty, 0 bytes

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Signed JUSD mint and redeem orders stop if the trusted signer takes real code

Contract: AegisMintingJUSD 0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d#code)

Why this severity: Nothing breaks unless the trusted signer's account takes real code; the config owner can replace that key first.

What happens: This JUSD minter accepts signed mint, redeem and income orders only when ECDSA recovers its config's trusted signer. If that signer's account takes real code, new orders stop; an EIP-7702 delegation keeps working, and the config owner can replace the key. Its JUSD has no supply at the block.

What the team can do: Set a new trusted signer with setTrustedSigner on the config before the current signer's account takes real code.

Evidence:
- [OrderLib.verify](https://etherscan.io/address/0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d#code) recovers the order signature with ECDSA and reverts unless it equals aegisConfig.trustedSigner().
- The [config contract](https://etherscan.io/address/0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00#code) has setTrustedSigner, which its owner, a 3-of-5 Safe, can call and anyone else cannot.

# Sentences of What happens

- what-1: This JUSD minter accepts signed mint, redeem and income orders only when ECDSA recovers its config's trusted signer.  (checks: recover, match, mintsig, redeemsig, incomesig, config, signer, signereoa)
- what-2: If that signer's account takes real code, new orders stop; an EIP-7702 delegation keeps working, and the config owner can replace the key.  (checks: recover, match, setsel, setowner)
- what-3: Its JUSD has no supply at the block.  (checks: minter, supply)

# Other parts and their checks

- evidence-1: checks recover, match, mintsig
- evidence-2: checks setsel, setowner, setother, cfgowner, safe, safeowners
- justification: checks recover, match, setsel, setowner, setother, cfgowner
- action: checks setsel, setowner, setother, cfgowner, safe
- whose (users): checks usercoll
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the order signature is recovered with ECDSA
    {"source": "0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d", "file": "contracts/lib/OrderLib.sol", "line": 66, "has": "address signer = ECDSA.recover(orderHash, signature);"}
    found: contracts/lib/OrderLib.sol lines 66-66: address signer = ECDSA.recover(orderHash, signature);
- [ok] match: the recovered address must equal the expected signer
    {"source": "0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d", "file": "contracts/lib/OrderLib.sol", "line": 69, "has": "if (signer != expectedSigner) revert InvalidSignature();"}
    found: contracts/lib/OrderLib.sol lines 69-69: if (signer != expectedSigner) revert InvalidSignature();
- [ok] mintsig: mint checks the order against the config's trusted signer
    {"source": "0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d", "file": "contracts/AegisMintingJUSD.sol", "line": 280, "has": "order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);"}
    found: contracts/AegisMintingJUSD.sol lines 280-280: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
- [ok] redeemsig: requestRedeem checks the order against the config's trusted signer
    {"source": "0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d", "file": "contracts/AegisMintingJUSD.sol", "line": 319, "has": "order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);"}
    found: contracts/AegisMintingJUSD.sol lines 319-319: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
- [ok] incomesig: depositIncome checks the order against the config's trusted signer
    {"source": "0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d", "file": "contracts/AegisMintingJUSD.sol", "line": 473, "has": "order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);"}
    found: contracts/AegisMintingJUSD.sol lines 473-473: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
- [ok] usercoll: mint takes collateral from the user's wallet
    {"source": "0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d", "file": "contracts/AegisMintingJUSD.sol", "line": 284, "has": "IERC20(order.collateralAsset).safeTransferFrom(order.userWallet, address(this), order.collateralAmount);"}
    found: contracts/AegisMintingJUSD.sol lines 284-284: IERC20(order.collateralAsset).safeTransferFrom(order.userWallet, address(this), order.collateralAmount);
- [ok] config: the config contract the minting contract reads
    {"call": "0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d", "fn": "aegisConfig()(address)", "is": "0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00"}
    found: 0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00
- [ok] signer: the trusted signer at the block
    {"call": "0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00", "fn": "trustedSigner()(address)", "is": "0xb28c97e348c3078fc1f6fcc61b79c8a0da35008e"}
    found: 0xb28c97e348c3078fc1f6fcc61b79c8a0da35008e
- [ok] signereoa: the trusted signer has no code at the block
    {"code": "0xb28c97e348c3078fc1f6fcc61b79c8a0da35008e", "is": "empty"}
    found: empty, 0 bytes
- [ok] setsel: the config code has setTrustedSigner
    {"selector": "0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00", "fn": "setTrustedSigner(address)"}
    found: 0x56a1c701 present
- [ok] setowner: setTrustedSigner succeeds when the config owner calls it
    {"call": "0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00", "data": "0x56a1c701000000000000000000000000000000000000000000000000000000000000dead", "from": "0x4fe78ef65bd8edded480efab030ba680646503c8", "is": "0x"}
    found: 0x
- [ok] setother: setTrustedSigner reverts OwnableUnauthorizedAccount for anyone else
    {"call": "0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00", "data": "0x56a1c701000000000000000000000000000000000000000000000000000000000000dead", "from": "0x000000000000000000000000000000000000beef", "reverts_with": "0x118cdaa7"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef'})
- [ok] cfgowner: the config owner
    {"call": "0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00", "fn": "owner()(address)", "is": "0x4fe78ef65bd8edded480efab030ba680646503c8"}
    found: 0x4fe78ef65bd8edded480efab030ba680646503c8
- [ok] safe: the owner is a Safe with threshold 3
    {"call": "0x4fe78ef65bd8edded480efab030ba680646503c8", "fn": "getThreshold()(uint256)", "is": "3"}
    found: 3
- [ok] safeowners: the Safe has five owners
    {"call": "0x4fe78ef65bd8edded480efab030ba680646503c8", "fn": "getOwners()(address[])", "is": ["0xa09a1319ace58b466d71377b958248265420cf6c", "0x9bd53dda93630ba2856cbbd376e3ed04d3d23d21", "0x0b241d2f1a060feae6968f7ced3221d4ab29d865", "0x89caffdd8f3ca008aaeaa69ba85332ca85d18d3e", "0x7eff43566b8c7491a39f81e3bf9e4d9b2d212787"]}
    found: ('0xa09a1319ace58b466d71377b958248265420cf6c', '0x9bd53dda93630ba2856cbbd376e3ed04d3d23d21', '0x0b241d2f1a060feae6968f7ced3221d4ab29d865', '0x89caffdd8f3ca008aaeaa69ba85332ca85d18d3e', '0x7eff43566b8c
- [ok] minter: this contract is the JUSD token's minter
    {"call": "0x2332e3fdecb44695bad61428cacbd717c8646cf9", "fn": "minter()(address)", "is": "0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d"}
    found: 0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d
- [ok] supply: the JUSD token it mints has no supply at the block
    {"call": "0x2332e3fdecb44695bad61428cacbd717c8646cf9", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0

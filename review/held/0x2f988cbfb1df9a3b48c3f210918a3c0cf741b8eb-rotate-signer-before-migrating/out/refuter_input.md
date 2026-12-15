# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SpaceKid signed mint stops if its signer's account takes real code

Contract: SpaceKidMint 0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da#code)

Why this severity: Breaks only if the signer moves its account to real code; the proxy admin can first upgrade to a new signer.

What happens: SpaceKidMint mints SpaceKid NFTs through mintByOg when one stored signer key has signed the caller's request with ECDSA. If that key's account takes real code, the mint is refused; an EIP-7702 delegation keeps working. No function replaces the key; only a proxy upgrade does.

What the team can do: Upgrade the implementation to set a new signer before the signer key's account takes real code.

Evidence:
- [_verifySignature](https://etherscan.io/address/0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- The signer is set only in [initialize](https://etherscan.io/address/0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da#code); the [proxy](https://etherscan.io/address/0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb#code) admin can upgrade the code.

# Sentences of What happens

- what-1: SpaceKidMint mints SpaceKid NFTs through mintByOg when one stored signer key has signed the caller's request with ECDSA.  (checks: mintbyog, recover, compare, slot, minter)
- what-2: If that key's account takes real code, the mint is refused; an EIP-7702 delegation keeps working. No function replaces the key; only a proxy upgrade does.  (checks: recover, compare, onlywrite, nosetter, upgrade)

# Other parts and their checks

- evidence-1: checks recover, compare
- evidence-2: checks onlywrite, upgrade, admin
- justification: checks recover, compare, slot, upgrade, admin, adminlive
- action: checks upgrade, admin, adminlive, onlywrite
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] mintbyog: mintByOg checks a signature by the stored signer before minting
    {"source": "0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da", "file": "contracts/SpaceKidMint.sol", "lines": [66, 69], "has": "_verifySignature(signer, user, ogIds, count, signature);"}
    found: contracts/SpaceKidMint.sol lines 66-69: function mintByOg(uint256[] memory ogIds, uint256 count, bytes memory signature) external { require(ogIds.length <= coun
- [ok] recover: the signature is recovered with ECDSA
    {"source": "0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da", "file": "contracts/SpaceKidMint.sol", "line": 212, "has": "MessageHashUtils.toEthSignedMessageHash(messageHash).recover(signature);"}
    found: contracts/SpaceKidMint.sol lines 212-212: address _signer = MessageHashUtils.toEthSignedMessageHash(messageHash).recover(signature);
- [ok] compare: the recovered address must equal the stored signer, else the mint reverts
    {"source": "0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da", "file": "contracts/SpaceKidMint.sol", "line": 213, "has": "require(_signer == owner, 'INVALID SIGNATURE');"}
    found: contracts/SpaceKidMint.sol lines 213-213: require(_signer == owner, 'INVALID SIGNATURE');
- [ok] onlywrite: the signer is written in initialize, which runs once
    {"source": "0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da", "file": "contracts/SpaceKidMint.sol", "lines": [40, 48], "has": "signer = _signer;"}
    found: contracts/SpaceKidMint.sol lines 40-48: function initialize( address initialOwner, address _signer, ISpaceKid _spaceKid ) external initializer { __Ownable_init(
- [ok] nosetter: the implementation has no setSigner function
    {"selector": "0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da", "fn": "setSigner(address)", "absent": true}
    found: 0x6c19e783 absent
- [ok] slot: the proxy's stored signer at the block
    {"storage": "0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb", "slot": "0x0", "is": "0x000000000000000000000000abbdd90058f3d204a0393db85a9b2d2e30f8eaaf"}
    found: 0x000000000000000000000000abbdd90058f3d204a0393db85a9b2d2e30f8eaaf
- [ok] minter: SpaceKid accepts a mint call from this proxy at the block
    {"call": "0x765a6c65df8f2e8dc0ac15c57bea48d2a57e33c3", "from": "0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb", "data": "0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000064", "is": "0x"}
    found: 0x
- [ok] upgrade: the proxy admin can replace the implementation
    {"source": "0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb", "file": "contracts/upgradableProxy/BaseAdminUpgradeabilityProxy.sol", "line": 72, "has": "function upgradeTo(address newImplementation) external ifAdmin {"}
    found: contracts/upgradableProxy/BaseAdminUpgradeabilityProxy.sol lines 72-72: function upgradeTo(address newImplementation) external ifAdmin {
- [ok] admin: the proxy admin at the block
    {"storage": "0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x0000000000000000000000003e2c352789767246e9f929af7de13032f6fe7927"}
    found: 0x0000000000000000000000003e2c352789767246e9f929af7de13032f6fe7927
- [ok] adminlive: the proxy admin is an account that has sent transactions
    {"nonce": "0x3e2c352789767246e9f929af7de13032f6fe7927", "min": 1}
    found: 5

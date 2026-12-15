# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Elven Settlement unstaking stops if its validator account takes real code

Contract: ElderSettlements 0xe77c955452cbbe0ffbd23e0f99e88d58ff6b1f14 · project ethernal-elves
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x29a5f717884754a309892ce7a2ca82cfdf2e2207#code)

Why this severity: Breaks only if the validator account moves to real code; the admin can then set a new validator key.

What happens: Players stake their Elven Settlement NFTs in this contract and get them back with unstake, which needs a signature from a stored validator key. It holds 253 staked NFTs. If the validator's account takes real code, unstaking fails until the admin sets a new validator.

What the team can do: Call setValidator with a new ECDSA key before the validator's account moves to real code.

Evidence:
- [_isSignedByValidator](https://etherscan.io/address/0x29a5f717884754a309892ce7a2ca82cfdf2e2207#code) recovers the signer with ecrecover and compares it with the stored validator.
- [setValidator](https://etherscan.io/address/0x29a5f717884754a309892ce7a2ca82cfdf2e2207#code) lets the admin replace the validator key.

# Sentences of What happens

- what-1: Players stake their Elven Settlement NFTs in this contract and get them back with unstake, which needs a signature from a stored validator key.  (checks: stake, unstake, recover)
- what-2: It holds 253 staked NFTs. If the validator's account takes real code, unstaking fails until the admin sets a new validator.  (checks: held, recover, validator, setvalidator)

# Other parts and their checks

- evidence-1: checks recover
- evidence-2: checks setvalidator, admin
- justification: checks recover, validatorcode, setvalidator, admin
- action: checks setvalidator, admin, adminlive
- whose (users): checks stake, held, staked1
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "ethernal-elves"}

# The author's checks, as run

- [ok] recover: the signature is recovered with ecrecover and compared with the stored validator
    {"source": "0x29a5f717884754a309892ce7a2ca82cfdf2e2207", "file": "contracts/Elders/Settlements.sol", "lines": [176, 177], "has": "address signer = ecrecover(_hash, v, r, s);"}
    found: contracts/Elders/Settlements.sol lines 176-177: address signer = ecrecover(_hash, v, r, s); return signer == validator;
- [ok] unstake: unstake returns a staked NFT only with a validator signature
    {"source": "0x29a5f717884754a309892ce7a2ca82cfdf2e2207", "file": "contracts/Elders/Settlements.sol", "lines": [90, 94], "has": "require(_isSignedByValidator("}
    found: contracts/Elders/Settlements.sol lines 90-94: require(_isSignedByValidator(encodeSentinelForSignature(_id[index], owner, authCodes[index]),signatures[index]), "incorr
- [ok] stake: stake moves the player's NFT into the contract and records the player
    {"source": "0x29a5f717884754a309892ce7a2ca82cfdf2e2207", "file": "contracts/Elders/Settlements.sol", "lines": [76, 77], "has": "_transfer(msg.sender, address(this), _id[i]);"}
    found: contracts/Elders/Settlements.sol lines 76-77: _transfer(msg.sender, address(this), _id[i]); landOwner[_id[i]] = msg.sender;
- [ok] setvalidator: setValidator, gated by onlyOwner, replaces the validator
    {"source": "0x29a5f717884754a309892ce7a2ca82cfdf2e2207", "file": "contracts/Elders/Settlements.sol", "lines": [141, 144], "has": "validator = _validator;"}
    found: contracts/Elders/Settlements.sol lines 141-144: function setValidator(address _validator) public { onlyOwner(); validator = _validator; }
- [ok] team: the verified source names the EthernalElves game
    {"source": "0x29a5f717884754a309892ce7a2ca82cfdf2e2207", "file": "contracts/Elders/Settlements.sol", "line": 12, "has": "EthernalElves: Elven Settlement"}
    found: contracts/Elders/Settlements.sol lines 12-12: function name() external pure returns (string memory) { return "EthernalElves: Elven Settlement"; }
- [ok] validator: the stored validator at the block
    {"call": "0xe77c955452cbbe0ffbd23e0f99e88d58ff6b1f14", "fn": "validator()(address)", "is": "0x5A5f094437df669a2ec79a99589bB0E7aa9c26Bb"}
    found: 0x5a5f094437df669a2ec79a99589bb0e7aa9c26bb
- [ok] validatorcode: the validator account has no code at the block, so its signatures recover today
    {"code": "0x5a5f094437df669a2ec79a99589bb0e7aa9c26bb", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin: the admin who can call setValidator
    {"call": "0xe77c955452cbbe0ffbd23e0f99e88d58ff6b1f14", "fn": "admin()(address)", "is": "0xe7AF77629e7ECEd41C7B7490Ca9C4788F7c385E5"}
    found: 0xe7af77629e7eced41c7b7490ca9c4788f7c385e5
- [ok] adminlive: the admin account has sent transactions and is presumed live
    {"nonce": "0xe7af77629e7eced41c7b7490ca9c4788f7c385e5", "min": 748}
    found: 748
- [ok] held: the contract holds 253 Settlement NFTs
    {"call": "0xe77c955452cbbe0ffbd23e0f99e88d58ff6b1f14", "fn": "balanceOf(address)(uint256)", "args": ["0xe77c955452cbbe0ffbd23e0f99e88d58ff6b1f14"], "is": "253"}
    found: 253
- [ok] staked1: token 1 is staked for a player, so the held NFTs are players' own
    {"call": "0xe77c955452cbbe0ffbd23e0f99e88d58ff6b1f14", "fn": "landOwner(uint256)(address)", "args": ["1"], "is": "0xCcB6D1e4ACec2373077Cb4A6151b1506F873a1a5"}
    found: 0xccb6d1e4acec2373077cb4a6151b1506f873a1a5

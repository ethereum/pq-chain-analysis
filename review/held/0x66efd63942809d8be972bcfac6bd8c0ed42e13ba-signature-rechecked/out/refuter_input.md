# The card, as a reader sees it

[HIGH] Breaks when another party migrates · candidate  (as of 2026-11-18)
Honest DKG submitters can be slashed if a signer's account takes real code

Contract: unnamed 0x66efd63942809d8be972bcfac6bd8c0ed42e13ba
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x66efd63942809d8be972bcfac6bd8c0ed42e13ba#code)

Why this severity: A signer can void a submitted result by taking real code; the submitter loses stake unless the registry is upgraded.

What happens: This validator re-checks operators' signatures on a key-generation result when someone challenges it in its wallet registry. If a signer's account takes real code after submission, the honest submitter is slashed 400 WBGL. Its pool has no operators and no key generation has ever run.

What the team can do: Upgrade the registry to check result signatures at submission, or stop treating a signer's real code as a malicious result.

Evidence:
- This [validator](https://etherscan.io/address/0x66efd63942809d8be972bcfac6bd8c0ed42e13ba#code) recovers each signature and rejects the result unless it is the operator's address.
- Its [registry](https://etherscan.io/address/0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a#code) treats a rejected or reverted check as a malicious result and seizes 400e18 units of the submitter's stake.

# Sentences of What happens

- what-1: This validator re-checks operators' signatures on a key-generation result when someone challenges it in its wallet registry.  (checks: registry-validator, recover, compare, challenge)
- what-2: If a signer's account takes real code after submission, the honest submitter is slashed 400 WBGL.  (checks: oz-revert, catch, slash, slash-amount, staking, stake-impl, stake-token, wbgl-symbol)
- what-3: Its pool has no operators and no key generation has ever run.  (checks: registry-pool, pool-operators, never-locked, lock-write)

# Other parts and their checks

- evidence-1: checks recover, compare, meta-here, meta-sibling
- evidence-2: checks registry-validator, challenge, catch, slash, slash-amount
- justification: checks challenge, catch, slash, proxy-admin, pa-owner, eip-amended
- action: checks validator-set-once, proxy-admin, pa-owner, timelock, proposer, safe-threshold
- pattern PQ-15, severity HIGH, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] here-code: the validator has 6,256 bytes of code at the block
    {"code": "0x66efd63942809d8be972bcfac6bd8c0ed42e13ba", "is": "contract", "bytes": 6256}
    found: contract, 6,256 bytes
- [ok] meta-here: this address carries the same compiler metadata hash as validator 0x97bb9bee
    {"bytecode": "0x66efd63942809d8be972bcfac6bd8c0ed42e13ba", "has": "a2646970667358221220dcddaacd5f132ada7a892b606d84e71ca71623f3594507dd456b783b8a6ff8e564736f6c63430008110033"}
    found: present in 6,256 bytes
- [ok] meta-sibling: validator 0x97bb9bee was compiled from the same source and settings
    {"bytecode": "0x97bb9beebad6873b70e694c6a97a8a933ba85724", "has": "a2646970667358221220dcddaacd5f132ada7a892b606d84e71ca71623f3594507dd456b783b8a6ff8e564736f6c63430008110033"}
    found: present in 6,256 bytes
- [ok] meta-registry: the registry's implementation has the same metadata hash as the verified registry 0xd156db40
    {"bytecode": "0x18fa0c0b9fe731fa7f7a82a3a1d5bfcc4a1a2148", "has": "a26469706673582212200eb62e1960b032ef92d1600fa59a0af437d7a205f23b8a7bd4de3ef6aad6860b64736f6c63430008110033"}
    found: present in 24,199 bytes
- [ok] meta-registry-src: the verified registry 0xd156db40 carries that metadata hash
    {"bytecode": "0xd156db4063f0d2be4a945fd8cd575ee3d3e1043a", "has": "a26469706673582212200eb62e1960b032ef92d1600fa59a0af437d7a205f23b8a7bd4de3ef6aad6860b64736f6c63430008110033"}
    found: present in 24,199 bytes
- [ok] recover: each DKG result signature is recovered with ECDSA
    {"source": "0xd156db4063f0d2be4a945fd8cd575ee3d3e1043a", "file": "contracts/EcdsaDkgValidator.sol", "line": 250, "has": "address recoveredAddress = hash.recover(current);"}
    found: contracts/EcdsaDkgValidator.sol lines 250-250 (the run's source cache): address recoveredAddress = hash.recover(current);
- [ok] compare: the result is rejected when a recovered address is not the signing operator's address
    {"source": "0xd156db4063f0d2be4a945fd8cd575ee3d3e1043a", "file": "contracts/EcdsaDkgValidator.sol", "lines": [252, 253], "has": "if (signingMemberAddresses[i] != recoveredAddress) { return false;"}
    found: contracts/EcdsaDkgValidator.sol lines 252-253 (the run's source cache): if (signingMemberAddresses[i] != recoveredAddress) { return false;
- [ok] oz-revert: an empty recovery becomes an invalid-signature error, which recover reverts on
    {"source": "0xd156db4063f0d2be4a945fd8cd575ee3d3e1043a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [157, 159], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 157-159 (the run's source cache): address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] here-pool: this validator reads operators from sortition pool 0x5d83c4fa
    {"call": "0x66efd63942809d8be972bcfac6bd8c0ed42e13ba", "fn": "sortitionPool()(address)", "is": "0x5d83c4faa18428f256bcb1bc5341e927fe2355d4"}
    found: 0x5d83c4faa18428f256bcb1bc5341e927fe2355d4
- [ok] registry-validator: wallet registry 0x307e44e2 stores this address as its DKG validator
    {"storage": "0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a", "slot": 152, "is": "0x66efd63942809d8be972bcfac6bd8c0ed42e13ba"}
    found: 0x00000000000000000000000066efd63942809d8be972bcfac6bd8c0ed42e13ba
- [ok] registry-pool: the registry's sortition pool is 0x5d83c4fa
    {"storage": "0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a", "slot": 151, "is": "0x5d83c4faa18428f256bcb1bc5341e927fe2355d4"}
    found: 0x0000000000000000000000005d83c4faa18428f256bcb1bc5341e927fe2355d4
- [ok] pool-owner: the pool belongs to the registry
    {"call": "0x5d83c4faa18428f256bcb1bc5341e927fe2355d4", "fn": "owner()(address)", "is": "0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a"}
    found: 0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a
- [ok] pool-operators: no operator is in the pool at the block
    {"call": "0x5d83c4faa18428f256bcb1bc5341e927fe2355d4", "fn": "operatorsInPool()(uint256)", "is": 0}
    found: 0
- [ok] chaosnet: the pool admits only beta operators
    {"call": "0x5d83c4faa18428f256bcb1bc5341e927fe2355d4", "fn": "isChaosnetActive()(bool)", "is": true}
    found: True
- [ok] chaosnet-owner: the 6-of-9 Safe can add beta operators
    {"call": "0x5d83c4faa18428f256bcb1bc5341e927fe2355d4", "fn": "chaosnetOwner()(address)", "is": "0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f"}
    found: 0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f
- [ok] never-locked: the registry's stateLockBlock is zero: its pool was never locked for a DKG
    {"storage": "0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a", "slot": 158, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] lock-write: lockState is where stateLockBlock is written; complete() does not delete it
    {"source": "0xd156db4063f0d2be4a945fd8cd575ee3d3e1043a", "file": "contracts/libraries/EcdsaDkg.sol", "line": 224, "has": "self.stateLockBlock = block.number;"}
    found: contracts/libraries/EcdsaDkg.sol lines 224-224 (the run's source cache): self.stateLockBlock = block.number;
- [ok] state-idle: no wallet creation is in progress at the block
    {"call": "0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a", "fn": "getWalletCreationState()(uint8)", "is": 0}
    found: 0
- [ok] registry-impl: the registry is an EIP-1967 proxy of implementation 0x18fa0c0b
    {"storage": "0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x18fa0c0b9fe731fa7f7a82a3a1d5bfcc4a1a2148"}
    found: 0x00000000000000000000000018fa0c0b9fe731fa7f7a82a3a1d5bfcc4a1a2148
- [ok] challenge: a challenge calls the validator and succeeds unless it says the result is valid
    {"source": "0xd156db4063f0d2be4a945fd8cd575ee3d3e1043a", "file": "contracts/libraries/EcdsaDkg.sol", "lines": [411, 421], "has": "self.dkgValidator.validate(result, self.seed, self.startBlock)"}
    found: contracts/libraries/EcdsaDkg.sol lines 411-421 (the run's source cache): try self.dkgValidator.validate(result, self.seed, self.startBlock) returns ( // slither-disable-next-line uninitialized-
- [ok] catch: a reverting validation also counts as an invalid result, and the submitter is marked malicious
    {"source": "0xd156db4063f0d2be4a945fd8cd575ee3d3e1043a", "file": "contracts/libraries/EcdsaDkg.sol", "lines": [428, 439], "has": "// if the validation reverted we consider the DKG result as invalid"}
    found: contracts/libraries/EcdsaDkg.sol lines 428-439 (the run's source cache): } catch { // if the validation reverted we consider the DKG result as invalid emit DkgResultChallenged( self.submittedRe
- [ok] slash: after a successful challenge the registry seizes the submitter's staking provider's stake and rewards the challenger
    {"source": "0xd156db4063f0d2be4a945fd8cd575ee3d3e1043a", "file": "contracts/WalletRegistry.sol", "lines": [819, 825], "has": "staking.seize("}
    found: contracts/WalletRegistry.sol lines 819-825 (the run's source cache): try staking.seize( _maliciousDkgResultSlashingAmount, _maliciousDkgResultNotificationRewardMultiplier, msg.sender, opera
- [ok] slash-amount: the slashing amount for a malicious DKG result is 400e18 at the block
    {"call": "0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a", "fn": "slashingParameters()(uint96)", "is": "400000000000000000000"}
    found: 400000000000000000000
- [ok] staking: the registry's staking contract is 0x9abe40c9
    {"call": "0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a", "fn": "staking()(address)", "is": "0x9abe40c9c1d8d99e42d6b6aa88f7673924deef76"}
    found: 0x9abe40c9c1d8d99e42d6b6aa88f7673924deef76
- [ok] stake-impl: the staking proxy runs implementation 0xc98cdb04
    {"storage": "0x9abe40c9c1d8d99e42d6b6aa88f7673924deef76", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0xc98cdb04bd0928512a5141ce20d0819b0a82cb38"}
    found: 0x000000000000000000000000c98cdb04bd0928512a5141ce20d0819b0a82cb38
- [ok] stake-token: the staking implementation embeds token 0x2ba64efb
    {"bytecode": "0xc98cdb04bd0928512a5141ce20d0819b0a82cb38", "has": "2ba64efb7a4ec8983e22a49c81fa216ac33f383a"}
    found: present in 19,035 bytes
- [ok] wbgl-symbol: the staked token is WBGL
    {"call": "0x2ba64efb7a4ec8983e22a49c81fa216ac33f383a", "fn": "symbol()(string)", "is": "WBGL"}
    found: WBGL
- [ok] validator-set-once: the registry sets its DKG validator only once, so only an upgrade can replace it
    {"source": "0xd156db4063f0d2be4a945fd8cd575ee3d3e1043a", "file": "contracts/libraries/EcdsaDkg.sol", "lines": [183, 186], "has": "address(self.dkgValidator) == address(0), \"DKG Validator address already set\""}
    found: contracts/libraries/EcdsaDkg.sol lines 183-186 (the run's source cache): require( address(self.dkgValidator) == address(0), "DKG Validator address already set" );
- [ok] proxy-admin: ProxyAdmin 0x7affa05f administers the registry proxy
    {"storage": "0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x7affa05f726d293eb1193807a91617318292008e"}
    found: 0x0000000000000000000000007affa05f726d293eb1193807a91617318292008e
- [ok] pa-owner: the ProxyAdmin is owned by 0x92f2d8b7
    {"call": "0x7affa05f726d293eb1193807a91617318292008e", "fn": "owner()(address)", "is": "0x92f2d8b72a7f6a551be60b9aa4194248e9b4913d"}
    found: 0x92f2d8b72a7f6a551be60b9aa4194248e9b4913d
- [ok] timelock: the ProxyAdmin's owner is a timelock with a one-day delay
    {"call": "0x92f2d8b72a7f6a551be60b9aa4194248e9b4913d", "fn": "getMinDelay()(uint256)", "is": 86400}
    found: 86400
- [ok] proposer: Safe 0x9f6e831c holds the timelock's proposer role
    {"call": "0x92f2d8b72a7f6a551be60b9aa4194248e9b4913d", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f"], "is": true}
    found: True
- [ok] safe-threshold: the proposer Safe needs 6 signatures
    {"call": "0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f", "fn": "getThreshold()(uint256)", "is": 6}
    found: 6
- [ok] bridge-registry: bridge 0x706a32ef uses this registry
    {"call": "0x706a32ef44c7660b34cf757bf5f22753472fbe48", "fn": "contractReferences()(address,address,address,address)", "is": ["0xffe90e020592ddbc9d7319b9c772ce19e4a5dc2f", "0x575a010efe4234c2a5ccaa34521a38b11a20d46b", "0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a", "0x06267809b782b52de2a76157ad5773f280335f78"]}
    found: 0xffe90e020592ddbc9d7319b9c772ce19e4a5dc2f, 0x575a010efe4234c2a5ccaa34521a38b11a20d46b, 0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a, 0x06267809b782b52de2a76157ad5773f280335f78
- [ok] bridge-wallets: the bridge has no live wallets at the block
    {"call": "0x706a32ef44c7660b34cf757bf5f22753472fbe48", "fn": "liveWalletsCount()(uint32)", "is": 0}
    found: 0
- [skip] eip-amended: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
    {"ref": "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"}
    found: a written record, not re-run

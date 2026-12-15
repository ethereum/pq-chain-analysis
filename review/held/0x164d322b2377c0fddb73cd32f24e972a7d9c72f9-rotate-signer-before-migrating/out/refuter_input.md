# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Vega validators' multisig stops counting signers that move to real code

Contract: MultisigControl 0x164d322b2377c0fddb73cd32f24e972a7d9c72f9 · project vega-protocol
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x164d322b2377c0fddb73cd32f24e972a7d9c72f9#code)

Why this severity: Nothing breaks unless a signer moves its account to real code, and the signers can replace that key first.

What happens: Vega's MultisigControl lets its validators approve actions on other contracts when enough of them sign with ECDSA. It lists 13 signers and needs more than two thirds of them to sign. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

What the team can do: Replace a validator's key with remove_signer and add_signer before that validator's account takes real code.

Evidence:
- [verify_signatures](https://etherscan.io/address/0x164d322b2377c0fddb73cd32f24e972a7d9c72f9#code) recovers each signature with ecrecover and counts it only if the address is a stored signer.
- [add_signer and remove_signer](https://etherscan.io/address/0x164d322b2377c0fddb73cd32f24e972a7d9c72f9#code) change the signer set when the current signers sign the change.

# Sentences of What happens

- what-1: Vega's MultisigControl lets its validators approve actions on other contracts when enough of them sign with ECDSA.  (checks: team, purpose, recover)
- what-2: It lists 13 signers and needs more than two thirds of them to sign.  (checks: count, threshold, quorum)
- what-3: A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.  (checks: recover, match)

# Other parts and their checks

- evidence-1: checks recover, match
- evidence-2: checks add, remove
- justification: checks recover, match, add, remove
- action: checks add, remove
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "vega-protocol"}

# The author's checks, as run

- [ok] recover: each signature is recovered with ecrecover
    {"source": "0x164d322b2377c0fddb73cd32f24e972a7d9c72f9", "file": "MultisigControl.sol", "line": 211, "has": "address recovered_address = ecrecover(message_hash, v, r, s);"}
    found: MultisigControl.sol lines 211-211: address recovered_address = ecrecover(message_hash, v, r, s);
- [ok] match: a recovered address counts only if it is a stored signer
    {"source": "0x164d322b2377c0fddb73cd32f24e972a7d9c72f9", "file": "MultisigControl.sol", "line": 213, "has": "if(signers[recovered_address] && !has_signed[message_hash][recovered_address]){"}
    found: MultisigControl.sol lines 213-213: if(signers[recovered_address] && !has_signed[message_hash][recovered_address]){
- [ok] quorum: the share of signers that signed, in thousandths, must exceed the threshold
    {"source": "0x164d322b2377c0fddb73cd32f24e972a7d9c72f9", "file": "MultisigControl.sol", "line": 219, "has": "return ((uint256(sig_count) * 1000) / (uint256(signer_count))) > threshold;"}
    found: MultisigControl.sol lines 219-219: return ((uint256(sig_count) * 1000) / (uint256(signer_count))) > threshold;
- [ok] count: 13 signers are stored
    {"call": "0x164d322b2377c0fddb73cd32f24e972a7d9c72f9", "fn": "get_valid_signer_count()(uint8)", "is": 13}
    found: 13
- [ok] threshold: the threshold is 667 thousandths, two thirds
    {"call": "0x164d322b2377c0fddb73cd32f24e972a7d9c72f9", "fn": "get_current_threshold()(uint16)", "is": 667}
    found: 667
- [ok] add: add_signer adds a signer when the current signers sign it
    {"source": "0x164d322b2377c0fddb73cd32f24e972a7d9c72f9", "file": "MultisigControl.sol", "lines": [146, 153], "has": "require(verify_signatures(signatures, message, nonce), \"bad signatures\");"}
    found: MultisigControl.sol lines 146-153: function add_signer(address new_signer, uint256 nonce, bytes calldata signatures) public override{ bytes memory message 
- [ok] remove: remove_signer removes a signer when the current signers sign it
    {"source": "0x164d322b2377c0fddb73cd32f24e972a7d9c72f9", "file": "MultisigControl.sol", "lines": [161, 168], "has": "signers[old_signer] = false;"}
    found: MultisigControl.sol lines 161-168: function remove_signer(address old_signer, uint256 nonce, bytes calldata signatures) public override { bytes memory mess
- [ok] team: the verified source names Vega Protocol as its author
    {"source": "0x164d322b2377c0fddb73cd32f24e972a7d9c72f9", "file": "MultisigControl.sol", "line": 106, "has": "/// @author Vega Protocol"}
    found: MultisigControl.sol lines 106-106: /// @author Vega Protocol
- [ok] purpose: the contract lets validators run functions on other contracts by multisignature
    {"source": "0x164d322b2377c0fddb73cd32f24e972a7d9c72f9", "file": "MultisigControl.sol", "line": 107, "has": "This contract enables validators, through a multisignature process, to run functions on contracts by consensus"}
    found: MultisigControl.sol lines 107-107: /// @notice This contract enables validators, through a multisignature process, to run functions on contracts by consens
- [ok] eth: the address holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x164d322b2377c0fddb73cd32f24e972a7d9c72f9"], "is": 0}
    found: 0
- [ok] pool-old: Vega's asset pool set this multisig as its signer check at block 13,572,047
    {"logs": "0xf0f0fcda832415b935802c6dad0a6da2c7eaed8f", "topic": "0x1143e675ad794f5bd81a05b165b166be3a4e91f17d065f08809d88cefbd65406", "from": 13572047, "to": 13572047, "has": "164d322b2377c0fddb73cd32f24e972a7d9c72f9"}
    found: 1 logs in blocks 13,572,047 to 13,572,047, the last in block 13,572,047
- [ok] pool-new: the asset pool switched to another multisig at block 15,345,959
    {"logs": "0xf0f0fcda832415b935802c6dad0a6da2c7eaed8f", "topic": "0x1143e675ad794f5bd81a05b165b166be3a4e91f17d065f08809d88cefbd65406", "from": 15345959, "to": 15345959, "has": "dd2df0e7583ff2acfed5e49df4a424129ca9b58f"}
    found: 1 logs in blocks 15,345,959 to 15,345,959, the last in block 15,345,959
- [ok] pool-now: at the block the asset pool trusts the other multisig, not this one
    {"call": "0xf0f0fcda832415b935802c6dad0a6da2c7eaed8f", "fn": "multisig_control_address()(address)", "is": "0xdd2df0e7583ff2acfed5e49df4a424129ca9b58f"}
    found: 0xdd2df0e7583ff2acfed5e49df4a424129ca9b58f
- [ok] sig-a: a signer with 59 transactions has no code
    {"code": "0x7e8e08f2991dfd6e8e142f5d5219eca44900ec9b", "is": "empty"}
    found: empty, 0 bytes
- [ok] sig-b: a signer with 27 transactions has no code
    {"code": "0xad3eb716a9c4b7ea98b175f4ca73ad01289104b0", "is": "empty"}
    found: empty, 0 bytes
- [ok] sig-a-valid: it is a signer at the block
    {"call": "0x164d322b2377c0fddb73cd32f24e972a7d9c72f9", "fn": "is_valid_signer(address)(bool)", "args": ["0x7e8e08f2991dfd6e8e142f5d5219eca44900ec9b"], "is": true}
    found: True
- [ok] sig-b-valid: it is a signer at the block
    {"call": "0x164d322b2377c0fddb73cd32f24e972a7d9c72f9", "fn": "is_valid_signer(address)(bool)", "args": ["0xad3eb716a9c4b7ea98b175f4ca73ad01289104b0"], "is": true}
    found: True

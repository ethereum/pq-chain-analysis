# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Multisig's only signer stops counting in signed calls if it takes real code

Contract: MultiSig 0x18a02bdb660bff84253b09397939e04125cf2526
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x18a02bdb660bff84253b09397939e04125cf2526#code)

Why this severity: Breaks only if the signer takes real code; the signer can also add a fresh key with setSigner by a direct call.

What happens: This multisig recovers each signature given to execute with ECDSA and accepts only listed signers. It has one signer, who signs alone. If that signer's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working. No call has run through execute yet.

What the team can do: Add a fresh no-code signer key with setSigner before the current signer's account takes real code, which can then never be removed.

Evidence:
- [execute](https://etherscan.io/address/0x18a02bdb660bff84253b09397939e04125cf2526#code) recovers each signature given with ecrecover and requires each to be a listed signer.
- [setSigner](https://etherscan.io/address/0x18a02bdb660bff84253b09397939e04125cf2526#code) lets the signer add or remove keys by a direct call, but only accounts with no code.

# Sentences of What happens

- what-1: This multisig recovers each signature given to execute with ECDSA and accepts only listed signers. It has one signer, who signs alone.  (checks: ecdsa, count, level)
- what-2: If that signer's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working.  (checks: ecdsa)
- what-3: No call has run through execute yet.  (checks: seq, seqinit, seqinc)

# Other parts and their checks

- evidence-1: checks ecdsa
- evidence-2: checks setter, nocode, iscontract
- justification: checks ecdsa, setter, level
- action: checks setter, nocode, iscontract, level
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: each signature is recovered with ecrecover and the recovered address must be a listed signer
    {"source": "0x18a02bdb660bff84253b09397939e04125cf2526", "file": "MultiSig.sol", "lines": [108, 110], "has": "address signer = ecrecover(transactionHash, v[i], r[i], s[i]);"}
    found: MultiSig.sol lines 108-110: address signer = ecrecover(transactionHash, v[i], r[i], s[i]); uint8 cosignaturesNeeded = signers[signer]; require(cosig
- [ok] setter: setSigner can be called by the contract or directly by a signer whose value is 1
    {"source": "0x18a02bdb660bff84253b09397939e04125cf2526", "file": "MultiSig.sol", "lines": [128, 130], "has": "require(address(this) == msg.sender || signers[msg.sender] == 1, \"not authorized\");"}
    found: MultiSig.sol lines 128-130: function setSigner(address signer, uint8 cosignaturesNeeded) public { require(address(this) == msg.sender || signers[msg
- [ok] nocode: a signer can only be set or removed if its account has no code
    {"source": "0x18a02bdb660bff84253b09397939e04125cf2526", "file": "MultiSig.sol", "line": 134, "has": "require(!Address.isContract(signer));"}
    found: MultiSig.sol lines 134-134: require(!Address.isContract(signer));
- [ok] iscontract: isContract is true for any account whose code hash is not the empty hash
    {"source": "0x18a02bdb660bff84253b09397939e04125cf2526", "file": "Address.sol", "lines": [34, 35], "has": "extcodehash(account)"}
    found: Address.sol lines 34-35: assembly { codehash := extcodehash(account) } return (codehash != accountHash && codehash != 0x0);
- [ok] count: the multisig has one signer
    {"call": "0x18a02bdb660bff84253b09397939e04125cf2526", "fn": "signerCount()(uint16)", "is": 1}
    found: 1
- [ok] level: 0x29fe...d06d is a signer that signs alone
    {"call": "0x18a02bdb660bff84253b09397939e04125cf2526", "fn": "signers(address)(uint8)", "args": ["0x29fe8914e76da5ce2d90de98a64d0055f199d06d"], "is": 1}
    found: 1
- [ok] signer-eoa: the signer account has no code at the block
    {"code": "0x29fe8914e76da5ce2d90de98a64d0055f199d06d", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-live: the signer key has sent 26 transactions
    {"nonce": "0x29fe8914e76da5ce2d90de98a64d0055f199d06d", "is": 26}
    found: 26
- [ok] seq: the sequence number is still the start value (address shifted by 64 bits) plus one
    {"call": "0x18a02bdb660bff84253b09397939e04125cf2526", "fn": "nextSequenceNumber()(uint256)", "is": 2593385657861585822036293226625868765976276991635688343789920845825}
    found: 2593385657861585822036293226625868765976276991635688343789920845825
- [ok] seqinit: the sequence number starts at the address shifted by 64 bits
    {"source": "0x18a02bdb660bff84253b09397939e04125cf2526", "file": "MultiSig.sol", "line": 32, "has": "sequenceNumber = uint256(address(this)) << 64;"}
    found: MultiSig.sol lines 32-32: sequenceNumber = uint256(address(this)) << 64; // 64 bits should be more than enough sequence numbers
- [ok] seqinc: every successful execute raises the sequence number
    {"source": "0x18a02bdb660bff84253b09397939e04125cf2526", "file": "MultiSig.sol", "line": 54, "has": "sequenceNumber = nextSequenceNumber();"}
    found: MultiSig.sol lines 54-54: sequenceNumber = nextSequenceNumber(); // ok to increment here already, will be rolled back in case of failure and saves

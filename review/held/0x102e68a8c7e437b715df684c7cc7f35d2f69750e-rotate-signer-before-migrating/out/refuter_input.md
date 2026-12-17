# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trusted signer account already holds real code; approvals stop under the change

Contract: PToken 0x102e68a8c7e437b715df684c7cc7f35d2f69750e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505#code)

Why this severity: The signer's account already holds real code; approvals stop under the change; a delegation would still recover.

What happens: Relayed calls are accepted only when their signature recovers to the stored trusted signer. Under the change a signature from an account with real code recovers to nothing, and this signer already has code. The owner can install a fresh signer key; the token has holders.

What the team can do: Install a signer key whose account keeps no real code, with setTrustedSigner, before relying on relayed calls under the change.

Evidence:
- [acceptRelayedCall](https://etherscan.io/address/0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505#code) recovers the approval signature and accepts only a recovery to the stored trusted signer.
- [setTrustedSigner](https://etherscan.io/address/0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505#code) is owner-only and writes the stored trusted signer.
- The [stored trusted signer's account](https://etherscan.io/address/0xb5977b683c64fce80a1f5b587964b6f77ee6cfdb) held 171 bytes of real code at the block.

# Sentences of What happens

- what-1: Relayed calls are accepted only when their signature recovers to the stored trusted signer.  (checks: recover, reject, hub)
- what-2: Under the change a signature from an account with real code recovers to nothing, and this signer already has code.  (checks: signercode)
- what-3: The owner can install a fresh signer key; the token has holders.  (checks: setter, owner, ownercode, supply)

# Other parts and their checks

- evidence-1: checks recover, reject
- evidence-2: checks setter
- evidence-3: checks signercode
- justification: checks recover, signercode
- action: checks setter, owner, ownercode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the relayed call's approval signature is recovered with ECDSA and must match the stored trusted signer
    {"source": "0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505", "file": "contracts/ERC777GSN.sol", "line": 96, "has": "if (keccak256(blob).toEthSignedMessageHash().recover(signature) == gsnTrustedSigner) {"}
    found: contracts/ERC777GSN.sol lines 96-96: if (keccak256(blob).toEthSignedMessageHash().recover(signature) == gsnTrustedSigner) {
- [ok] reject: any other recovery rejects the relayed call
    {"source": "0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505", "file": "contracts/ERC777GSN.sol", "line": 99, "has": "return _rejectRelayedCall(uint256(GSNErrorCodes.INVALID_SIGNER));"}
    found: contracts/ERC777GSN.sol lines 99-99: return _rejectRelayedCall(uint256(GSNErrorCodes.INVALID_SIGNER));
- [ok] setter: the owner-only function that replaces the stored signer
    {"source": "0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505", "file": "contracts/ERC777GSN.sol", "line": 49, "has": "function setTrustedSigner(address _gsnTrustedSigner) public onlyOwner {"}
    found: contracts/ERC777GSN.sol lines 49-49: function setTrustedSigner(address _gsnTrustedSigner) public onlyOwner {
- [ok] signer: the stored trusted signer at the block
    {"call": "0x102e68a8c7e437b715df684c7cc7f35d2f69750e", "fn": "gsnTrustedSigner()(address)", "is": "0xb5977b683c64fce80a1f5b587964b6f77ee6cfdb"}
    found: 0xb5977b683c64fce80a1f5b587964b6f77ee6cfdb
- [ok] signercode: the signer account holds 171 bytes of real code, not an EIP-7702 delegation
    {"code": "0xb5977b683c64fce80a1f5b587964b6f77ee6cfdb", "is": "contract", "bytes": 171}
    found: contract, 171 bytes
- [ok] owner: the owner that can call setTrustedSigner
    {"call": "0x102e68a8c7e437b715df684c7cc7f35d2f69750e", "fn": "owner()(address)", "is": "0x26e7622061158f7e66ce9253dbcc4ad7b4c0e236"}
    found: 0x26e7622061158f7e66ce9253dbcc4ad7b4c0e236
- [ok] ownercode: the owner account holds no code, so it can still sign the call
    {"code": "0x26e7622061158f7e66ce9253dbcc4ad7b4c0e236", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner account has sent transactions
    {"nonce": "0x26e7622061158f7e66ce9253dbcc4ad7b4c0e236", "min": 1}
    found: 88
- [ok] supply: the total supply at the block (18 decimals, about 5.07 million pLIBRE); tokens exist, so the token has holders
    {"call": "0x102e68a8c7e437b715df684c7cc7f35d2f69750e", "fn": "totalSupply()(uint256)", "is": 5065388923544549410000000}
    found: 5065388923544549410000000
- [ok] hub: the relay hub the recipient trusts
    {"call": "0x102e68a8c7e437b715df684c7cc7f35d2f69750e", "fn": "getHubAddr()(address)", "is": "0xd216153c06e857cd7f72665e0af1d7d82172f494"}
    found: 0xd216153c06e857cd7f72665e0af1d7d82172f494

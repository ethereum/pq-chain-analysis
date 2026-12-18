# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Installing this delegate as real code stops signed calls

Contract: unnamed 0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e#code)

Why this severity: The account can keep its delegation. Installing this logic as real code breaks its own signature check.

What happens: This account delegates to logic that checks its own signature before making a call. Under EIP-8151 the delegation still works, but if the account installs this logic as real code, it cannot recover its own address and the call fails.

What the team can do: Keep the EIP-7702 delegation or choose logic that accepts a separate signing key before moving to real code.

Evidence:
- [The account](https://etherscan.io/address/0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e#code) points to the delegate through EIP-7702.
- [The delegate](https://etherscan.io/address/0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6#code) compares the recovered signer with the account address before calling the target.

# Sentences of What happens

- what-1: This account delegates to logic that checks its own signature before making a call.  (checks: delegate, context, signature, parse, recover, self, execute, entry, guard, lock, nonce)
- what-2: Under EIP-8151 the delegation still works, but if the account installs this logic as real code, it cannot recover its own address and the call fails.  (checks: delegate, context, signature, parse, recover, self, execute)

# Other parts and their checks

- evidence-1: checks delegate
- evidence-2: checks delegate, context, signature, parse, recover, self, execute
- justification: checks delegate, context, signature, parse, recover, self, execute
- action: checks delegate, context, signature, parse, recover, self, execute
- pattern PQ-20, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] delegate: The account delegates to this runtime.
    {"code": "0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e", "target": "0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6", "is": "delegation"}
    found: delegation, 23 bytes, delegated to 0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6
- [ok] guard: The reentrancy guard is clear.
    {"storage": "0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e", "slot": 2, "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] nonce: The signed call nonce is zero.
    {"storage": "0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e", "slot": 3, "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] entry: The first selector enters the signed call routine.
    {"bytecode": "0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6", "has": "0x608060405260043610610054575f3560e01c80632df486cc14610058578063317b45f81461007457806384b0196e1461009e578063affed0e0146100ce578063d087d288146100f8578063f698da2514610122575b5f5ffd5b610072600480360381019061006d9190610d35565b61014c565b00"}
    found: present in 5,359 bytes
- [ok] context: Caller and value checks precede ADDRESS and the nonce load.
    {"bytecode": "0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6", "has": "0x5b610154610534565b8273ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146101c2576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016101b990611060565b60405180910390fd5b833414610204576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016101fb906110c8565b60405180910390fd5b5f3090505f60035490505f"}
    found: present in 5,359 bytes
- [ok] lock: Slot two must differ from two.
    {"bytecode": "0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6", "has": "0x5b600280540361056f576040517f3ee5aeb500000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b6002808190555056"}
    found: present in 5,359 bytes
- [ok] signature: Recovery errors are checked before returning the signer.
    {"bytecode": "0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6", "has": "0x5b5f5f5f5f61059f868661074a565b9250925092506105af828261079f565b8293505050509291505056"}
    found: present in 5,359 bytes
- [ok] parse: A 65-byte signature leads to the recovery helper.
    {"bytecode": "0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6", "has": "0x5b5f5f5f604184510361078a575f5f5f602087015192506040870151915060608701515f1a905061077c88828585610a43565b955095509550505050610798565b5f600285515f1b9250925092505b925092509256"}
    found: present in 5,359 bytes
- [ok] recover: The helper forwards gas to precompile one and flags a zero result.
    {"bytecode": "0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6", "has": "0x5b5f6001888888886040515f8152602001604052604051610aa29493929190611476565b6020604051602081039080840390855afa158015610ac2573d5f5f3e3d5ffd5b5050506020604051035190505f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1603610b13575f60015f5f1b93509350935050610b20565b805f5f5f1b93509350935050"}
    found: present in 5,359 bytes
- [ok] self: The signer must equal the saved account address before the nonce advances.
    {"bytecode": "0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6", "has": "0x610591565b90508473ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461032e576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401610325906111ac565b60405180910390fd5b60018461033b91906111f7565b6003819055"}
    found: present in 5,359 bytes
- [ok] execute: The account calls the requested target after the check.
    {"bytecode": "0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6", "has": "0x505f5f8c73ffffffffffffffffffffffffffffffffffffffff168b8d60405160200161036c919061124a565b60405160208183030381529060405260405161038891906112a8565b5f6040518083038185875af192505050"}
    found: present in 5,359 bytes

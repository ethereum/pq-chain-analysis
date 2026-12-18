# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
The account loses signature validation if it installs its delegate as real code

Contract: unnamed 0x55916151276081684fb899adb0e987b9c09fed53
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x55916151276081684fb899adb0e987b9c09fed53#code)

Why this severity: Delegation still works. Installing this logic as real code prevents recovery of the account's own address.

What happens: This account delegates its signature checks to logic that accepts only signatures from the account itself. EIP-8151 still allows that recovery under delegation. If the holder installs this logic as real code, the check rejects the holder's signatures.

What the team can do: Keep the delegation or switch to logic that accepts a separate signing key before moving to real code.

Evidence:
- The [account](https://etherscan.io/address/0x55916151276081684fb899adb0e987b9c09fed53#code) has an EIP-7702 delegation.
- The [delegate](https://etherscan.io/address/0x77f0daa0d6c527876b99b2f6a18484b563608ed3#code) returns the ERC-1271 success value only when recovery gives the account address.

# Sentences of What happens

- what-1: This account delegates its signature checks to logic that accepts only signatures from the account itself.  (checks: account, dispatch, verify)
- what-2: EIP-8151 still allows that recovery under delegation.  (checks: account, verify)
- what-3: If the holder installs this logic as real code, the check rejects the holder's signatures.  (checks: verify)

# Other parts and their checks

- evidence-1: checks account
- evidence-2: checks dispatch, verify
- justification: checks account, verify
- action: checks account, verify
- pattern PQ-20, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] account: The signing account delegates to the checked runtime.
    {"code": "0x55916151276081684fb899adb0e987b9c09fed53", "is": "delegation", "target": "0x77f0daa0d6c527876b99b2f6a18484b563608ed3"}
    found: delegation, 23 bytes, delegated to 0x77f0daa0d6c527876b99b2f6a18484b563608ed3
- [ok] dispatch: The ERC-1271 selector leads to the routine at 0x696.
    {"bytecode": "0x77f0daa0d6c527876b99b2f6a18484b563608ed3", "has": "0x80631626ba7e146100575780636afdd85014610094578063ad5c4648146100ce575b5f80fd5b61005561005036600461073d565b6100f5565b005b348015610062575f80fd5b50610076610071366004610774565b61069656"}
    found: present in 2,678 bytes
- [ok] verify: The routine forwards gas to recovery, compares the result with ADDRESS and returns ERC-1271 success only on equality.
    {"bytecode": "0x77f0daa0d6c527876b99b2f6a18484b563608ed3", "has": "0x5b604080515f808252602080830180855287905285840135821a938301849052853560608401819052908601356080840181905291939092849060019060a0016020604051602081039080840390855afa1580156106f5573d5f803e3d5ffd5b5050604051601f190151915050306001600160a01b038216036107265750630b135d3f60e11b935061073692505050565b506001600160e01b031993505050505b939250505056"}
    found: present in 2,678 bytes
- [ok] invalid: The account returns the failure value for an empty signature.
    {"call": "0x55916151276081684fb899adb0e987b9c09fed53", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x"], "is": "0xffffffff"}
    found: 0xffffffff

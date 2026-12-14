# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Algola Token holders whose accounts take real code lose permit approvals

Contract: unnamed 0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe#code)

Why this severity: A holder moving its account to real code loses only permit; it can still call approve itself.

What happens: Algola Token (ALO) lets a holder approve a spender by a direct call or by an ECDSA-signed permit. Permit needs the recovered address to be the holder and never asks the account, so it refuses holders whose accounts take real code; EIP-7702 delegations still work. Permit is live: there is no pause.

What the team can do: Tell holders to approve spenders by a direct call once their accounts take real code; permit will refuse them.

Evidence:
- The [unverified code](https://etherscan.io/address/0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe#code) has permit, reverts with ERC2612InvalidSigner on a wrong signer, and has no ERC-1271 call.

# Sentences of What happens

- what-1: Algola Token (ALO) lets a holder approve a spender by a direct call or by an ECDSA-signed permit.  (checks: name, approve, permit, ecdsa-error)
- what-2: Permit needs the recovered address to be the holder and never asks the account, so it refuses holders whose accounts take real code; EIP-7702 delegations still work.  (checks: invalid-signer, no-1271)
- what-3: Permit is live: there is no pause.  (checks: no-pause, no-paused)

# Other parts and their checks

- evidence-1: checks permit, invalid-signer, no-1271
- justification: checks permit, invalid-signer, no-1271, approve
- action: checks approve, invalid-signer, no-1271
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] name: the token's symbol is ALO
    {"call": "0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe", "fn": "symbol()(string)", "is": "ALO"}
    found: ALO
- [ok] permit: the code has the ERC-2612 permit function
    {"selector": "0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve: the code has approve, which a holder calls directly
    {"selector": "0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] ecdsa-error: the code holds the ECDSAInvalidSignature error of OpenZeppelin's ECDSA recovery
    {"bytecode": "0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe", "has": "f645eedf"}
    found: present in 8,461 bytes
- [ok] invalid-signer: the code holds the ERC2612InvalidSigner error that permit reverts with when the recovered address is not the holder
    {"bytecode": "0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe", "has": "4b800e46"}
    found: present in 8,461 bytes
- [ok] no-1271: the code never uses the ERC-1271 isValidSignature selector
    {"bytecode": "0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe", "has": "1626ba7e", "absent": true}
    found: absent in 8,461 bytes
- [ok] no-pause: the code has no pause function
    {"selector": "0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe", "fn": "pause()", "absent": true}
    found: 0x8456cb59 absent
- [ok] no-paused: the code has no paused flag
    {"selector": "0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe", "fn": "paused()", "absent": true}
    found: 0x5c975abb absent

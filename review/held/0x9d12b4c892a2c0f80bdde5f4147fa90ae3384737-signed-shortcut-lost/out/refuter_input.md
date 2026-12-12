# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Token permit stops working for holders whose accounts take real code

Contract: unnamed 0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 4 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737#code)

Why this severity: Breaks only if a holder moves its account to real code, and approve still does the same.

What happens: This ERC-20 token, which names itself Ethereum (ETH), lets a holder approve a spender by an ECDSA permit signature or by calling approve directly. A holder whose account takes real code can no longer use permit and still has approve; an EIP-7702 delegation keeps permit working.

What the team can do: Tell holders that an account with real code must call approve itself; its permit signatures stop counting.

Evidence:
- [permit](https://etherscan.io/address/0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737#code) recovers the signer with ecrecover and requires it to equal the holder; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737#code) sets the same allowance for the caller through the same internal step, with no signature.

# Sentences of What happens

- what-1: This ERC-20 token, which names itself Ethereum (ETH), lets a holder approve a spender by an ECDSA permit signature or by calling approve directly.  (checks: name, symbol, sel-permit, sel-approve, precompile-call)
- what-2: A holder whose account takes real code can no longer use permit and still has approve; an EIP-7702 delegation keeps permit working.  (checks: permit-cmp, no-1271, approve-caller, permit-approve)

# Other parts and their checks

- evidence-1: checks sel-permit, precompile-call, permit-cmp, no-1271
- evidence-2: checks sel-approve, approve-caller, permit-approve, approve-internal
- justification: checks permit-cmp, approve-caller, permit-approve
- action: checks permit-cmp, approve-caller
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] code: the address holds the 4,067-byte runtime code read for this card
    {"code": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "is": "contract", "bytes": 4067}
    found: contract, 4,067 bytes
- [ok] name: the token names itself Ethereum
    {"call": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "fn": "name()(string)", "args": [], "is": "Ethereum"}
    found: Ethereum
- [ok] symbol: the token's symbol is ETH
    {"call": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "fn": "symbol()(string)", "args": [], "is": "ETH"}
    found: ETH
- [ok] supply: tokens are in circulation at the block
    {"call": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "fn": "totalSupply()(uint256)", "args": [], "is": "100000000000000000000000000000000000000000000"}
    found: 100000000000000000000000000000000000000000000
- [ok] domain: the permit domain answers at the block
    {"call": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "fn": "DOMAIN_SEPARATOR()(bytes32)", "args": [], "is": "0xe4a0c8fa3b4d9865c241b4f2dd39c58510e2ce02845bde32b22e4bfab891f5b3"}
    found: 0xe4a0c8fa3b4d9865c241b4f2dd39c58510e2ce02845bde32b22e4bfab891f5b3
- [ok] owner: the owner at the block
    {"call": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "fn": "owner()(address)", "args": [], "is": "0xe757fb168a653ec85109de57313b408f991259ee"}
    found: 0xe757fb168a653ec85109de57313b408f991259ee
- [ok] sel-permit: the code has an ERC-2612 permit function
    {"selector": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] sel-approve: the code has an approve function
    {"selector": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] precompile-call: the recovery is a STATICCALL to precompile 0x01 that forwards all remaining gas
    {"bytecode": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 4,067 bytes
- [ok] permit-cmp: permit requires the recovered address to equal the owner, else reverts ERC2612InvalidSigner (0x4b800e46 as 0x25c00723 << 1)
    {"bytecode": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "has": "146104fc576040516325c0072360e11b8152"}
    found: present in 4,067 bytes
- [ok] no-1271: the code has no ERC-1271 selector, plain or shifted
    {"bytecode": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "has": "1626ba7e", "absent": true}
    found: absent in 4,067 bytes
- [ok] permit-approve: after the signer check, permit jumps to the internal approve step at 0x0550
    {"bytecode": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "has": "6105078a8a8a61055056"}
    found: present in 4,067 bytes
- [ok] approve-caller: approve jumps to the same internal step at 0x0550 with the caller (CALLER) as owner
    {"bytecode": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "has": "5f3361030d81858561055056"}
    found: present in 4,067 bytes
- [ok] approve-internal: the internal step at 0x0550 calls _approve with the Approval event on
    {"bytecode": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "has": "5b61055d838383600161089356"}
    found: present in 4,067 bytes
- [ok] deadline: permit reverts ERC2612ExpiredSignature once block.timestamp passes the signed deadline
    {"bytecode": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "has": "4211156104015760405163313c898160e11b"}
    found: present in 4,067 bytes
- [ok] nonce: permit uses and increments the owner's nonce in mapping slot 7
    {"bytecode": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "has": "600760205260409020805460018101909155"}
    found: present in 4,067 bytes
- [ok] no-1271-shifted: the one-bit-shifted ERC-1271 selector is not in the code either
    {"bytecode": "0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737", "has": "0b135d3f", "absent": true}
    found: absent in 4,067 bytes

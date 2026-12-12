# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Noop token holders whose accounts take real code lose permit approvals

Contract: unnamed 0x7545aa3e15b4fcc9c370295a6540664a9abd3696
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 65 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x7545aa3e15b4fcc9c370295a6540664a9abd3696#code)

Why this severity: Only the signed approval is lost when a holder moves to real code; approve by direct call still works.

What happens: Noop lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. Permit is live: it checks only the signature, nonce and deadline, and the token has no pause or upgrade. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

What the team can do: Tell holders to approve spenders by direct call, not permit, once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x7545aa3e15b4fcc9c370295a6540664a9abd3696#code) recovers the signer with ecrecover, requires it to be the owner and never asks the owner's code (ERC-1271).
- [approve](https://etherscan.io/address/0x7545aa3e15b4fcc9c370295a6540664a9abd3696#code) sets the caller's own allowance with no signature.

# Sentences of What happens

- what-1: Noop lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly.  (checks: token-name, permit-recover, permit-owner, approve-direct)
- what-2: Permit is live: it checks only the signature, nonce and deadline, and the token has no pause or upgrade.  (checks: permit-deadline, no-pause, no-proxy, no-upgrade)
- what-3: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.  (checks: permit-recover, no-1271)

# Other parts and their checks

- evidence-1: checks permit-recover, permit-owner, no-1271
- evidence-2: checks approve-direct
- justification: checks permit-recover, permit-owner, approve-direct
- action: checks approve-direct
- whose (users): checks permit-owner, pool-balance
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] token-name: the token is named Noop on chain
    {"call": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696", "fn": "name()(string)", "args": [], "is": "Noop"}
    found: Noop
- [ok] permit-recover: the code calls precompile 1 (ecrecover) by STATICCALL with all remaining gas
    {"bytecode": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696", "has": "60015afa"}
    found: present in 3,306 bytes
- [ok] permit-owner: permit compares the recovered address with the owner and approves only on a match
    {"bytecode": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696", "has": "6001600160a01b031684810361029657506102949350610b3b"}
    found: present in 3,306 bytes
- [ok] permit-invalid-signer: a mismatch reverts with ERC2612InvalidSigner (0x4b800e46)
    {"bytecode": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696", "has": "6325c0072360e11b"}
    found: present in 3,306 bytes
- [ok] permit-deadline: permit reverts only when block.timestamp is past the signature's deadline, besides the signature check
    {"bytecode": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696", "has": "84421161"}
    found: present in 3,306 bytes
- [ok] permit-selector: the token has permit
    {"selector": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] no-1271: the code never asks an owner through ERC-1271
    {"bytecode": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696", "has": "1626ba7e", "absent": true}
    found: absent in 3,306 bytes
- [ok] approve-direct: approve passes CALLER as owner to the internal approve, with no signature
    {"bytecode": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696", "has": "6024359033610b3b"}
    found: present in 3,306 bytes
- [ok] no-pause: the token has no pause
    {"selector": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696", "fn": "paused()", "absent": true}
    found: 0x5c975abb absent
- [ok] no-upgrade: the code has no upgrade function
    {"selector": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696", "fn": "upgradeToAndCall(address,bytes)", "absent": true}
    found: 0x4f1ef286 absent
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] pool-balance: the Uniswap v4 PoolManager holds NOOP, so the token is traded by users
    {"call": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696", "fn": "balanceOf(address)(uint256)", "args": ["0x000000000004444c5dc75cB358380D2e3dE08A90"], "is": "16095188158303321834945"}
    found: 16095188158303321834945
- [ok] issuer-token: the token's issuer contract names this address as its token
    {"call": "0x3834fdcb55266515675b63d47120d27447bc721e", "fn": "token()(address)", "args": [], "is": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696"}
    found: 0x7545aa3e15b4fcc9c370295a6540664a9abd3696
- [ok] live-since: goLive already ran (2026-10-07)
    {"call": "0x7545aa3e15b4fcc9c370295a6540664a9abd3696", "fn": "liveSince()(uint256)", "args": [], "is": "1791398663"}
    found: 1791398663

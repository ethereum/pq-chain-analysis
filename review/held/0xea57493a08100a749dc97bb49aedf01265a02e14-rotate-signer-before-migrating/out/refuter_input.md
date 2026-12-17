# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token claims fail once the claim signer's account takes real code

Contract: unnamed 0xea57493a08100a749dc97bb49aedf01265a02e14
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 12 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xea57493a08100a749dc97bb49aedf01265a02e14#code)

Why this severity: Claims trust a stored signer key; it stops working when that account takes real code, and the owner can replace it.

What happens: Users claim tokens with a signature from a signer in a stored list the owner can write. The claim recovers the signer with ECDSA and requires it to be in that enabled list. If a signer's account takes real code, the recovery finds nothing and claims fail until the owner enables another key.

What the team can do: Replace the enabled signer key with the owner-only setter before that signer's account takes real code.

Evidence:
- A [claim](https://etherscan.io/tx/0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd) to this contract succeeded and paid the caller 600,000 tokens from an approved treasury.
- Replaying that claim with real code at the signer's account reverts under the change ([code](https://etherscan.io/address/0xea57493a08100a749dc97bb49aedf01265a02e14#code)).
- The signer that claim used is enabled in stored state only the owner writes; an arbitrary address is not ([code](https://etherscan.io/address/0xea57493a08100a749dc97bb49aedf01265a02e14#code)).

# Sentences of What happens

- what-1: Users claim tokens with a signature from a signer in a stored list the owner can write.  (checks: claim-tx, claim-code, flag-on, setter-owner, owner-live)
- what-2: The claim recovers the signer with ECDSA and requires it to be in that enabled list.  (checks: ecdsa-code, flag-on, flag-off)
- what-3: If a signer's account takes real code, the recovery finds nothing and claims fail until the owner enables another key.  (checks: replay-signer-code, replay-today, signer-eoa, setter-owner, owner-nonce)

# Other parts and their checks

- evidence-1: checks claim-tx, claim-paid, claim-amount, token-decimals, allowance
- evidence-2: checks replay-signer-code, replay-today
- evidence-3: checks flag-on, flag-off, setter-gated, setter-owner
- justification: checks flag-on, replay-signer-code, setter-owner, owner-live
- action: checks setter-owner, setter-gated, owner-live, owner-nonce
- whose (users): checks claim-tx, claim-paid
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level executed

# The author's checks, as run

- [ok] claim-code: this address holds 13,444 bytes of contract code
    {"code": "0xea57493a08100a749dc97bb49aedf01265a02e14", "is": "contract", "bytes": 13444}
    found: contract, 13,444 bytes
- [ok] claim-tx: a real claim call to this contract succeeded
    {"tx": "0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd", "to": "0xea57493a08100a749dc97bb49aedf01265a02e14", "ok": true}
    found: block 26,433,489, to 0xea57493a08100a749dc97bb49aedf01265a02e14, succeeded
- [ok] claim-sel: the claim function's selector is in the runtime code
    {"bytecode": "0xea57493a08100a749dc97bb49aedf01265a02e14", "has": "0xaa184adf"}
    found: present in 13,444 bytes
- [ok] ecdsa-code: the code holds the 65-byte signature length check of an ECDSA recovery
    {"bytecode": "0xea57493a08100a749dc97bb49aedf01265a02e14", "has": "0x45434453413a20696e76616c6964207369676e6174757265206c656e677468"}
    found: present in 13,444 bytes
- [ok] signer-flag: the enabled flag for the signer of the real claim is 1 at the block
    {"storage": "0xea57493a08100a749dc97bb49aedf01265a02e14", "slot": "0x858e1f6c7d775260145be40ccdbefd91e7e718ddaf4533a0386f16f4335eb092", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] flag-on: the stored list enables the signer the real claim recovered
    {"call": "0xea57493a08100a749dc97bb49aedf01265a02e14", "data": "0x736c0d5b00000000000000000000000007d1ef355eb2c394743c2e57c8f11f252f5341e0", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] flag-off: an arbitrary address is not enabled in that list
    {"call": "0xea57493a08100a749dc97bb49aedf01265a02e14", "data": "0x736c0d5b000000000000000000000000000000000000000000000000000000000000dead", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] setter-owner: the owner can call the stored list's write function
    {"call": "0xea57493a08100a749dc97bb49aedf01265a02e14", "data": "0x31cb610500000000000000000000000007d1ef355eb2c394743c2e57c8f11f252f5341e00000000000000000000000000000000000000000000000000000000000000001", "from": "0x2bde30a81c7706325fac20a1028fb9c4f5648eb6", "is": ""}
    found: 0x
- [ok] setter-gated: only the owner can call the stored list's write function
    {"call": "0xea57493a08100a749dc97bb49aedf01265a02e14", "data": "0x31cb610500000000000000000000000007d1ef355eb2c394743c2e57c8f11f252f5341e00000000000000000000000000000000000000000000000000000000000000001", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] owner-live: the contract's owner at the block
    {"call": "0xea57493a08100a749dc97bb49aedf01265a02e14", "fn": "owner()(address)", "is": "0x2bde30a81c7706325fac20a1028fb9c4f5648eb6"}
    found: 0x2bde30a81c7706325fac20a1028fb9c4f5648eb6
- [ok] owner-nonce: the owner has sent transactions and can act
    {"nonce": "0x2bde30a81c7706325fac20a1028fb9c4f5648eb6", "min": 1}
    found: 84
- [ok] signer-eoa: the signer's account holds no code today
    {"code": "0x07d1ef355eb2c394743c2e57c8f11f252f5341e0", "is": "empty"}
    found: empty, 0 bytes
- [ok] replay-today: the real claim succeeds as sent today
    {"replay": "0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd", "run": "today", "ok": true}
    found: today: succeeded
- [ok] replay-signer-code: with real code at the signer's account, the claim reverts under the change
    {"replay": "0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-gas: as sent, the claim fails under the change on the sender's gas limit
    {"replay": "0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd", "run": "eip8151", "ok": false}
    found: eip8151: failed
- [ok] replay-delegated: with a delegation at the signer, the claim fails on the gas limit, not on the signer check
    {"replay": "0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd", "run": "eip8151_signer_delegated", "ok": false}
    found: eip8151_signer_delegated: failed
- [ok] erc1271-absent: no ERC-1271 path for a signer with code, in either compiled form
    {"bytecode": "0xea57493a08100a749dc97bb49aedf01265a02e14", "has": "0x1626ba7e", "absent": true}
    found: absent in 13,444 bytes
- [ok] claim-paid: the claim's block holds a token transfer to the caller
    {"logs": "0x6e7f11641c1ec71591828e531334192d622703f7", "topic": "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef", "from": 26433489, "to": 26433489, "has": "0x0000000000000000000000005ef7fc3f64ddd1f88d7b3eb15d85c913dbf78c16"}
    found: 1 logs in blocks 26,433,489 to 26,433,489, the last in block 26,433,489
- [ok] claim-amount: the transfer in that block is the 600,000-token claim
    {"logs": "0x6e7f11641c1ec71591828e531334192d622703f7", "topic": "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef", "from": 26433489, "to": 26433489, "has": "0x000000000000000000000000000000000000000000007f0e10af47c1c7000000"}
    found: 1 logs in blocks 26,433,489 to 26,433,489, the last in block 26,433,489
- [ok] token-decimals: the token has 18 decimals
    {"call": "0x6e7f11641c1ec71591828e531334192d622703f7", "fn": "decimals()(uint8)", "is": 18}
    found: 18
- [ok] allowance: the treasury's approved allowance to this contract at the block
    {"call": "0x6e7f11641c1ec71591828e531334192d622703f7", "fn": "allowance(address,address)(uint256)", "args": ["0x36fb921386c0e7c503757e337374dc9654d35457", "0xea57493a08100a749dc97bb49aedf01265a02e14"], "is": "143615000000000000000000000"}
    found: 143615000000000000000000000

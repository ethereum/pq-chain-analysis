# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Authority's signed subject changes stop if its account moves to real code

Contract: unnamed 0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863#code)

Why this severity: The authority account moving to real code stops its signed claims; the key is replaceable first.

What happens: Subject changes need the stored authority: its call or signed claim; a 2026-11-17 call added one. If that account takes real code, its signature stops counting; a 7702 delegation still recovers. The key is replaceable first: the authority stages a pending one, which accepts it; one is staged.

What the team can do: Replace the stored authority key before its account takes real code: the authority stages a new one and that address accepts it.

Evidence:
- The [code this address runs](https://etherscan.io/address/0x4ef190de1c6b0e9eee97faaed0a49de197c484bc#code) checks signed changes against the authority it stores.
- [A signed claim call](https://etherscan.io/tx/0x2cc159025f4f3171636e19cf09c1bb45026e931fada22a164bc265803c0b3762) succeeded, and this contract's event names the stored authority.

# Sentences of What happens

- what-1: Subject changes need the stored authority: its call or signed claim; a 2026-11-17 call added one.  (checks: auth, sig-tail, addsub-other, direct-call, claim-tampered, claim-override, tx-used, event-used)
- what-2: If that account takes real code, its signature stops counting; a 7702 delegation still recovers.  (checks: eip, auth-key, claim-override, claim-tampered)
- what-3: The key is replaceable first: the authority stages a pending one, which accepts it; one is staged.  (checks: setter-auth, setter-other, accept-pending, accept-other, slot-pending)

# Other parts and their checks

- evidence-1: checks sig-tail, sig-errors
- evidence-2: checks tx-used, event-used
- justification: checks sig-tail, claim-override, setter-auth, accept-pending
- action: checks setter-auth, accept-pending
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level executed

# The author's checks, as run

- [ok] code-here: this address holds the family's 116-byte forwarder code
    {"code": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "is": "contract", "bytes": 116}
    found: contract, 116 bytes
- [ok] target-here: its code delegates every call to the fixed code at 0x4ef190de
    {"bytecode": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "has": "4ef190de1c6b0e9eee97faaed0a49de197c484bc"}
    found: present in 116 bytes
- [ok] auth: the stored authority is 0x63739dc4
    {"call": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "fn": "authority()(address)", "is": "0x63739dc41ea51fbc36f909203341d222b44db636"}
    found: 0x63739dc41ea51fbc36f909203341d222b44db636
- [ok] slot-auth: the authority sits in storage slot 2
    {"storage": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "slot": "0x02", "is": "0x00000000000000000000000063739dc41ea51fbc36f909203341d222b44db636"}
    found: 0x00000000000000000000000063739dc41ea51fbc36f909203341d222b44db636
- [ok] slot-pending: a pending authority (0x16586b7a) is staged in slot 3
    {"storage": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "slot": "0x03", "is": "0x00000000000000000000000016586b7ab63f353cfa18bb73ec00eb98d07fc68b"}
    found: 0x00000000000000000000000016586b7ab63f353cfa18bb73ec00eb98d07fc68b
- [ok] auth-key: the authority account has no code at the block
    {"code": "0x63739dc41ea51fbc36f909203341d222b44db636", "is": "empty"}
    found: empty, 0 bytes
- [ok] auth-nonce: the authority key has never sent a transaction
    {"nonce": "0x63739dc41ea51fbc36f909203341d222b44db636", "is": 0}
    found: 0
- [ok] pending-key: the staged pending authority has no code at the block
    {"code": "0x16586b7ab63f353cfa18bb73ec00eb98d07fc68b", "is": "empty"}
    found: empty, 0 bytes
- [ok] pending-nonce: the staged pending authority has never sent a transaction
    {"nonce": "0x16586b7ab63f353cfa18bb73ec00eb98d07fc68b", "is": 0}
    found: 0
- [ok] sig-tail: the signed paths read the authority (slot 2) and hand that address to the signature checker
    {"bytecode": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc", "has": "6002546001600160a01b03169150610c48905056"}
    found: present in 6,825 bytes
- [ok] sig-errors: the checker carries invalid-signature revert text
    {"bytecode": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc", "has": "556e617574686f72697a65643a20496e76616c6964207369676e6174757265"}
    found: present in 6,825 bytes
- [ok] ecdsa-const: it carries the secp256k1 half-order constant of an ECDSA recover
    {"bytecode": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc", "has": "7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"}
    found: present in 6,825 bytes
- [ok] nonauth-text: it carries the called-by-non-authority revert text
    {"bytecode": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc", "has": "43616c6c6564206279206e6f6e2d617574686f72697479"}
    found: present in 6,825 bytes
- [ok] recover-gas: the recovery is a staticcall that forwards all remaining gas
    {"bytecode": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc", "has": "6020604051602081039080840390855afa"}
    found: present in 6,825 bytes
- [ok] claim-real: the real signed claim of 2026-11-17 succeeds one block before it was mined
    {"call": "0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2", "data": "0x4f338a20000000000000000000000000e7fe18a7f2d999526513e4a6bc2a109cd652fce800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000009963739dc41ea51fbc36f909203341d222b44db636000000000000000000000079000000006afebffd000000000000000285a0cb7d96eee62864afdea44cd782dc29b2372f0000000000000000000000000000000000000000cf8a379dbbb6bf3907ca5cc59036d68247f5ee7a2595f21412494b84ce6f75e04e6e11e4dbb14ca37da22bf01d866976f8351579013db4b76b15e012a29abebf0100000000000000", "from": "0x764a08952b03246cd43ee181c5f84b52bd3fe7e1", "at": 26433852, "is": "0x"}
    found: 0x
- [ok] claim-tampered: the same call with one signature byte changed is refused
    {"call": "0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2", "data": "0x4f338a20000000000000000000000000e7fe18a7f2d999526513e4a6bc2a109cd652fce800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000009963739dc41ea51fbc36f909203341d222b44db636000000000000000000000079000000006afebffd000000000000000285a0cb7d96eee62864afdea44cd782dc29b2372f0000000000000000000000000000000000000000cf8a379dbbb6bf3907ca5cc59036d68247f5ee7a2595f21412494b84ce6f75e04e6e11e4dbb14ca37da22bf01d866970f8351579013db4b76b15e012a29abebf0100000000000000", "from": "0x764a08952b03246cd43ee181c5f84b52bd3fe7e1", "at": 26433852, "reverts_with": "SigningAuthority claims are disabled"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: SigningAuthority claims are disabled', 'data': '0x08c379a0000000000000000000000000000000000000000000000000)
- [ok] claim-override: with the stored authority replaced by another address in storage, the same real call is refused
    {"call": "0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2", "data": "0x4f338a20000000000000000000000000e7fe18a7f2d999526513e4a6bc2a109cd652fce800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000009963739dc41ea51fbc36f909203341d222b44db636000000000000000000000079000000006afebffd000000000000000285a0cb7d96eee62864afdea44cd782dc29b2372f0000000000000000000000000000000000000000cf8a379dbbb6bf3907ca5cc59036d68247f5ee7a2595f21412494b84ce6f75e04e6e11e4dbb14ca37da22bf01d866976f8351579013db4b76b15e012a29abebf0100000000000000", "from": "0x764a08952b03246cd43ee181c5f84b52bd3fe7e1", "at": 26433852, "override": {"0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "reverts_with": "No issuer confirmation for modifyApproverArray"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: No issuer confirmation for modifyApproverArray', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] addsub-other: a direct subject change from another caller is refused
    {"call": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "data": "0xd3455fbb0000000000000000000000000000000000000000000000000000000000000001", "from": "0x00000000000000000000000000000000c0ffee01", "reverts_with": "Called by non-authority"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Called by non-authority', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000)
- [ok] direct-call: the authority's own direct subject change succeeds
    {"call": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "data": "0xd3455fbb00000000000000000000000000000000000000000000000000000000000000aa", "from": "0x63739dc41ea51fbc36f909203341d222b44db636", "is": "0x"}
    found: 0x
- [ok] setter-auth: the authority can stage a pending authority by a direct call
    {"call": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "data": "0xe7796f3300000000000000000000000016586b7ab63f353cfa18bb73ec00eb98d07fc68b0000000000000000000000000000000000000000000000000000000000000000", "from": "0x63739dc41ea51fbc36f909203341d222b44db636", "is": "0x"}
    found: 0x
- [ok] setter-other: no other caller can name a pending authority
    {"call": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "data": "0xe7796f3300000000000000000000000016586b7ab63f353cfa18bb73ec00eb98d07fc68b0000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "Called by non-authority"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Called by non-authority', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000)
- [ok] accept-pending: the staged pending authority can complete the rotation by calling acceptAuthority
    {"call": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "data": "0x1580798f", "from": "0x16586b7ab63f353cfa18bb73ec00eb98d07fc68b", "is": "0x"}
    found: 0x
- [ok] accept-other: no other caller can complete the rotation
    {"call": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "data": "0x1580798f", "reverts_with": "Invalid sender to accept authority"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid sender to accept authority', 'data': '0x08c379a000000000000000000000000000000000000000000000000000)
- [ok] init-auth: the only other authority writer reverts while an authority is set
    {"call": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "data": "0x19ab453c00000000000000000000000016586b7ab63f353cfa18bb73ec00eb98d07fc68b", "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] no-1271: no ERC-1271 isValidSignature selector in the code
    {"bytecode": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc", "has": "1626ba7e", "absent": true}
    found: absent in 6,825 bytes
- [ok] no-1271-oz: no OpenZeppelin 5.6 shifted ERC-1271 check in the code
    {"bytecode": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc", "has": "630b135d3f60e10b", "absent": true}
    found: absent in 6,825 bytes
- [ok] no-1271-legacy: no legacy isValidSignature(bytes,bytes) selector in the code
    {"bytecode": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc", "has": "20c13b0b", "absent": true}
    found: absent in 6,825 bytes
- [skip] eip: under the change ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] tx-used: the real call of 2026-11-17 succeeded, sent to the system's forwarder
    {"tx": "0x2cc159025f4f3171636e19cf09c1bb45026e931fada22a164bc265803c0b3762", "to": "0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2", "ok": true}
    found: block 26,433,853, to 0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2, succeeded
- [ok] event-used: in that call this contract emitted its add event, which names the stored authority
    {"logs": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "topic": "0x2af71f10069c28afc67c3752e87e0e4616a97948d33c8f404a856c0c334b3e01", "from": 26433853, "to": 26433853, "count": 1, "has": "63739dc41ea51fbc36f909203341d222b44db636"}
    found: 1 logs in blocks 26,433,853 to 26,433,853, the last in block 26,433,853
- [ok] router-code: the call's entry point is a forwarder with the same 116-byte code
    {"code": "0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2", "is": "contract", "bytes": 116}
    found: contract, 116 bytes
- [ok] router-target: it delegates to a sibling implementation, not the code this card reads
    {"bytecode": "0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2", "has": "2aec653485e221704a4cd0d6edff0f14a03c66a3"}
    found: present in 116 bytes

# The author proposes: not-affected

No one uses this copy of the code. It holds the same 116-byte proxy, delegating to 0x4ef190de1c6b0e9eee97faaed0a49de197c484bc, as 0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863, a copy in use. The study's 90-day read found no transaction calling this address. When that copy processed a real call on 2026-11-17, and through the month after, this address emitted none of the two events the code emits. Each copy keeps its own authority address in storage: this copy's is 0xb525c05c3aaf6cc7e305947ed11041ec65ea36c8, an account that has sent transactions; the copy in use stores 0x63739dc41ea51fbc36f909203341d222b44db636, an account that has never sent one. The study's replay of that call gives real code to the stored authority's account, and the call then reverts; with an EIP-7702 delegation instead it still succeeds. The trusted-key notice therefore belongs to the copies in use: this address should be removed, and a row opened for 0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863.

Questions:
- The study counts 15 addresses running this code; only 0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863 is shown in use here. The other copies' use is not established, and each copy in use needs its own row.
- Who holds each copy's authority key is not established.
- The code was read from its bytecode: the signed subject functions build a message from the copy's own address, an AddSubject or RemoveSubject tag and the subject, and pass the stored authority as the address the signature must recover, reverting with an invalid-signature error otherwise; the replace path (setAuthority, or a claim with newAuthority and acceptAuthority) needs the authority's own call. A reader filing the copy in use should confirm this from the code.

# The author's checks, as run

- [ok] code-here: this address holds the family's 116-byte proxy code
    {"code": "0x29ac686ac80eef807cce19bf1b7bb3b5b1b95b8e", "is": "contract", "bytes": 116}
    found: contract, 116 bytes
- [ok] target-here: its proxy delegates to that implementation
    {"bytecode": "0x29ac686ac80eef807cce19bf1b7bb3b5b1b95b8e", "has": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc"}
    found: present in 116 bytes
- [ok] code-used: the copy named as in use holds the same 116-byte proxy code
    {"code": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "is": "contract", "bytes": 116}
    found: contract, 116 bytes
- [ok] target-used: it delegates to the same implementation
    {"bytecode": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "has": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc"}
    found: present in 116 bytes
- [ok] auth-here: this copy's stored authority address
    {"call": "0x29ac686ac80eef807cce19bf1b7bb3b5b1b95b8e", "fn": "authority()(address)", "is": "0xb525c05c3aaf6cc7e305947ed11041ec65ea36c8"}
    found: 0xb525c05c3aaf6cc7e305947ed11041ec65ea36c8
- [ok] slot-here: the authority sits in storage slot 2 of this copy
    {"storage": "0x29ac686ac80eef807cce19bf1b7bb3b5b1b95b8e", "slot": "0x02", "is": "0x000000000000000000000000b525c05c3aaf6cc7e305947ed11041ec65ea36c8"}
    found: 0x000000000000000000000000b525c05c3aaf6cc7e305947ed11041ec65ea36c8
- [ok] auth-used: the copy in use stores this authority address
    {"call": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "fn": "authority()(address)", "is": "0x63739dc41ea51fbc36f909203341d222b44db636"}
    found: 0x63739dc41ea51fbc36f909203341d222b44db636
- [ok] slot-used: the authority sits in storage slot 2 of the copy in use
    {"storage": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "slot": "0x02", "is": "0x00000000000000000000000063739dc41ea51fbc36f909203341d222b44db636"}
    found: 0x00000000000000000000000063739dc41ea51fbc36f909203341d222b44db636
- [ok] auth-here-key: this copy's authority is an account without code
    {"code": "0xb525c05c3aaf6cc7e305947ed11041ec65ea36c8", "is": "empty"}
    found: empty, 0 bytes
- [ok] auth-here-nonce: it has sent transactions
    {"nonce": "0xb525c05c3aaf6cc7e305947ed11041ec65ea36c8", "is": 183}
    found: 183
- [ok] auth-used-key: the copy-in-use authority is an account without code
    {"code": "0x63739dc41ea51fbc36f909203341d222b44db636", "is": "empty"}
    found: empty, 0 bytes
- [ok] auth-used-nonce: it has never sent a transaction
    {"nonce": "0x63739dc41ea51fbc36f909203341d222b44db636", "is": 0}
    found: 0
- [ok] tx-used: the real call that reached the family's code succeeded
    {"tx": "0x2cc159025f4f3171636e19cf09c1bb45026e931fada22a164bc265803c0b3762", "ok": true}
    found: block 26,433,853, to 0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2, succeeded
- [ok] event-used: in that call the copy in use emitted the code's event
    {"logs": "0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863", "topic": "0x2af71f10069c28afc67c3752e87e0e4616a97948d33c8f404a856c0c334b3e01", "from": 26433853, "to": 26433853, "count": 1}
    found: 1 logs in blocks 26,433,853 to 26,433,853, the last in block 26,433,853
- [ok] no-event-used: this address emitted none, from the day of that call to the review
    {"logs": "0x29ac686ac80eef807cce19bf1b7bb3b5b1b95b8e", "topic": "0x2af71f10069c28afc67c3752e87e0e4616a97948d33c8f404a856c0c334b3e01", "from": 26433853, "to": 26438999, "count": 0}
    found: 0 logs in blocks 26,433,853 to 26,438,999
- [ok] no-event-nonce: and none of the code's other event
    {"logs": "0x29ac686ac80eef807cce19bf1b7bb3b5b1b95b8e", "topic": "0x22cd1acb7e7a306800a1b2c0ca9b0280187bbc00b7fbf55d38ad6cbf73082aec", "from": 26433853, "to": 26438999, "count": 0}
    found: 0 logs in blocks 26,433,853 to 26,438,999
- [ok] event-a-in-code: the implementation carries this event's topic
    {"bytecode": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc", "has": "0x2af71f10069c28afc67c3752e87e0e4616a97948d33c8f404a856c0c334b3e01"}
    found: present in 6,825 bytes
- [ok] event-b-in-code: and the other event's topic
    {"bytecode": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc", "has": "0x22cd1acb7e7a306800a1b2c0ca9b0280187bbc00b7fbf55d38ad6cbf73082aec"}
    found: present in 6,825 bytes
- [ok] ecdsa-in-code: it carries the secp256k1 half-order constant of an ECDSA recover with the high-s check
    {"bytecode": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc", "has": "0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"}
    found: present in 6,825 bytes
- [ok] invalid-sig-in-code: it carries the invalid-signature revert text
    {"bytecode": "0x4ef190de1c6b0e9eee97faaed0a49de197c484bc", "has": "0x496e76616c6964207369676e6174757265"}
    found: present in 6,825 bytes
- [ok] replay-today: the replay record: the call succeeds as sent
    {"replay": "0x2cc159025f4f3171636e19cf09c1bb45026e931fada22a164bc265803c0b3762", "run": "today", "ok": true}
    found: today: succeeded
- [ok] replay-code: with real code at the stored authority's account the call reverts
    {"replay": "0x2cc159025f4f3171636e19cf09c1bb45026e931fada22a164bc265803c0b3762", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-delegated: with an EIP-7702 delegation at that account the call still succeeds
    {"replay": "0x2cc159025f4f3171636e19cf09c1bb45026e931fada22a164bc265803c0b3762", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded

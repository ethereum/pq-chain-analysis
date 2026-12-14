# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
The oracle refuses rounds once its reporter account takes real code

Contract: unnamed 0x2530b7a34d070c079ca05a4357dfa48887c76c70
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x2530b7a34d070c079ca05a4357dfa48887c76c70#code)

Why this severity: A signed round is checked against a stored reporter key; that key must be rotated before its account takes real code.

What happens: The proxy is an oracle: a round's signature is checked on chain against the stored reporter key. If that account takes real code the check fails, unless the new code answers ERC-1271, and rounds stop until the key is replaced. An EIP-7702 delegation still signs.

What the team can do: Have the guardian pause the oracle, call setReporter with a new key, then unpause, before the old account takes real code.

Evidence:
- The proxy answers reporter() with 0x840128d4…31e1, the address in its own slot 3, and the implementation holds no reporter of its own. ([its code](https://etherscan.io/address/0x2530b7a34d070c079ca05a4357dfa48887c76c70#code))
- A round relayed to this proxy succeeds with the reporter's signature, and the same calldata reverts with InvalidReporterSignature once slot 3 names another address. ([the transaction](https://etherscan.io/tx/0x37ae4d13d67e0b2e9aaf95bd159038f2b45567c84a6d311ff427e2359a4f2fd4))
- Round 467 is settled while round 3,479 is current, so no round has been accepted for about three weeks. ([its code](https://etherscan.io/address/0x2530b7a34d070c079ca05a4357dfa48887c76c70#code))

# Sentences of What happens

- what-1: The proxy is an oracle: a round's signature is checked on chain against the stored reporter key.  (checks: proxy-code, impl-slot, reporter, reporter-slot, slot3-signer, ecrecover, submit-sel, tx, relay-ok, relay-other)
- what-2: If that account takes real code the check fails, unless the new code answers ERC-1271, and rounds stop until the key is replaced.  (checks: reporter-eoa, ecrecover, erc1271, invalid-sig, delegation, set-sel, set-guard, guardian, guardian-eoa, paused, relay-1271)
- what-3: An EIP-7702 delegation still signs.  (checks: delegation)

# Other parts and their checks

- evidence-1: checks reporter, reporter-slot, impl-unused, impl-slot3
- evidence-2: checks tx, relay-ok, relay-other, new-round
- evidence-3: checks reporter-slot, settled-467, current-round, round-duration
- justification: checks reporter-slot, slot3-signer, reporter-eoa, set-sel
- action: checks guardian, guardian-eoa, paused, set-sel, set-guard, set-write, erc1271, relay-1271
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] proxy-code: this address runs 1,460 bytes of its own code, not an empty account
    {"code": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "is": "contract", "bytes": 1460}
    found: contract, 1,460 bytes
- [ok] impl-slot: the EIP-1967 implementation slot names 0x0a25a733… as the code this proxy runs
    {"storage": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000a25a7337fde482830ac9e14028fc50ce8623097"}
    found: 0x0000000000000000000000000a25a7337fde482830ac9e14028fc50ce8623097
- [ok] impl-code: the implementation holds 14,927 bytes of code
    {"code": "0x0a25a7337fde482830ac9e14028fc50ce8623097", "is": "contract", "bytes": 14927}
    found: contract, 14,927 bytes
- [ok] impl-unused: the implementation's own reporter is the zero address: nothing is set up there
    {"call": "0x0a25a7337fde482830ac9e14028fc50ce8623097", "fn": "reporter()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-slot3: the implementation's slot 3, where the reporter lives, is zero at its own address
    {"storage": "0x0a25a7337fde482830ac9e14028fc50ce8623097", "slot": "0x3", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] reporter: the proxy's stored reporter is 0x840128d4…31e1
    {"call": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "fn": "reporter()(address)", "is": "0x840128d46e23ccc5786840798a87db42461131e1"}
    found: 0x840128d46e23ccc5786840798a87db42461131e1
- [ok] reporter-slot: slot 3 holds that reporter in its low 20 bytes and the last settled round, 467, above it
    {"storage": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "slot": "0x3", "is": "0x00000000000000000001d300840128d46e23ccc5786840798a87db42461131e1"}
    found: 0x00000000000000000001d300840128d46e23ccc5786840798a87db42461131e1
- [ok] guardian: the guardian is 0x545c342b…b7ac
    {"call": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "fn": "guardian()(address)", "is": "0x545c342b83a9700f2b0615a8569b36856e77b7ac"}
    found: 0x545c342b83a9700f2b0615a8569b36856e77b7ac
- [ok] guardian-slot: slot 1 holds the same guardian and the genesis timestamp
    {"storage": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "slot": "0x1", "is": "0x00000000000000006add3618545c342b83a9700f2b0615a8569b36856e77b7ac"}
    found: 0x00000000000000006add3618545c342b83a9700f2b0615a8569b36856e77b7ac
- [ok] paused: the contract is not paused at the block
    {"call": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] reporter-eoa: the reporter's account holds no code today
    {"code": "0x840128d46e23ccc5786840798a87db42461131e1", "is": "empty"}
    found: empty, 0 bytes
- [ok] reporter-nonce: the reporter's account has never sent a transaction: it signs off chain
    {"nonce": "0x840128d46e23ccc5786840798a87db42461131e1", "is": 0}
    found: 0
- [ok] guardian-eoa: the guardian is a plain account with no code
    {"code": "0x545c342b83a9700f2b0615a8569b36856e77b7ac", "is": "empty"}
    found: empty, 0 bytes
- [ok] set-sel: the code has setReporter(address), selector 0x4c925032
    {"selector": "0x0a25a7337fde482830ac9e14028fc50ce8623097", "fn": "setReporter(address)"}
    found: 0x4c925032 present
- [ok] submit-sel: the code has submitRounds taking rounds, a round, a nonce, a deadline and a signature
    {"selector": "0x0a25a7337fde482830ac9e14028fc50ce8623097", "fn": "submitRounds((uint64,uint64,bytes32)[],uint64,uint256,uint256,bytes)"}
    found: 0xa653e51e present
- [ok] slot3-signer: submitRounds loads slot 3, masks it to an address and hands it to the signature checker
    {"bytecode": "0x0a25a7337fde482830ac9e14028fc50ce8623097", "has": "600354909150611a949073ffffffffffffffffffffffffffffffffffffffff168287876123b156"}
    found: present in 14,927 bytes
- [ok] ecrecover: the checker recovers the signature through the ecrecover precompile, giving it all the gas
    {"bytecode": "0x0a25a7337fde482830ac9e14028fc50ce8623097", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 14,927 bytes
- [ok] erc1271: a signer that fails recovery is asked through ERC-1271 isValidSignature
    {"bytecode": "0x0a25a7337fde482830ac9e14028fc50ce8623097", "has": "1626ba7e"}
    found: present in 14,927 bytes
- [ok] invalid-sig: a submission whose signature does not match reverts with InvalidReporterSignature
    {"bytecode": "0x0a25a7337fde482830ac9e14028fc50ce8623097", "has": "c27d68ba"}
    found: present in 14,927 bytes
- [ok] set-guard: setReporter compares the caller with the address in slot 1 before it writes
    {"bytecode": "0x0a25a7337fde482830ac9e14028fc50ce8623097", "has": "5b60015473ffffffffffffffffffffffffffffffffffffffff1633146109de"}
    found: present in 14,927 bytes
- [ok] set-write: setReporter writes the new address into slot 3's low 20 bytes
    {"bytecode": "0x0a25a7337fde482830ac9e14028fc50ce8623097", "has": "600380547fffffffffffffffffffffffff000000000000000000000000000000000000000081169093179055"}
    found: present in 14,927 bytes
- [ok] tx: a real submitRounds transaction to this proxy succeeded
    {"tx": "0x37ae4d13d67e0b2e9aaf95bd159038f2b45567c84a6d311ff427e2359a4f2fd4", "to": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "ok": true}
    found: block 26,288,922, to 0x2530b7a34d070c079ca05a4357dfa48887c76c70, succeeded
- [ok] relay-ok: that signed submission succeeds against the state just before its transaction
    {"call": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "data": "0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d30000000000000000000000000000000000000000000000000000000000000073000000000000000000000000000000000000000000000000000000006ae185030000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c60000000000000000000000000000000000000000000000000000000000000041ab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a241c00000000000000000000000000000000000000000000000000000000000000", "at": 26288921, "is": "0x"}
    found: 0x
- [ok] relay-other: the same submission is rejected once slot 3 names another signer
    {"call": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "data": "0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d30000000000000000000000000000000000000000000000000000000000000073000000000000000000000000000000000000000000000000000000006ae185030000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c60000000000000000000000000000000000000000000000000000000000000041ab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a241c00000000000000000000000000000000000000000000000000000000000000", "at": 26288921, "override": {"0x2530b7a34d070c079ca05a4357dfa48887c76c70": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000003": "0x00000000000000000001ad000000000000000000000000000000000000000001"}}}, "reverts_with": "0xc27d68ba"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xc27d68ba'})
- [ok] new-round: at the block a round for round 468, nonce 116 and a future deadline reaches the signature check
    {"call": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "data": "0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d4000000000000000000000000000000000000000000000000000000000000007400000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c60000000000000000000000000000000000000000000000000000000000000041ab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a241c00000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0xc27d68ba"}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0xc27d68ba', 'code': 3})
- [ok] relay-1271: the same submission is accepted when slot 3 names a contract that answers ERC-1271 with the magic value
    {"call": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "data": "0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d30000000000000000000000000000000000000000000000000000000000000073000000000000000000000000000000000000000000000000000000006ae185030000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c60000000000000000000000000000000000000000000000000000000000000041ab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a241c00000000000000000000000000000000000000000000000000000000000000", "at": 26288921, "override": {"0x2530b7a34d070c079ca05a4357dfa48887c76c70": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000003": "0x00000000000000000001ad0000000000000000000000000000000000000000aa"}}, "0x00000000000000000000000000000000000000aa": {"code": "0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3"}}, "is": "0x"}
    found: 0x
- [ok] settled-467: round 467, the round slot 3 names, is already settled and refused before the signature
    {"call": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "data": "0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d3000000000000000000000000000000000000000000000000000000000000007400000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c60000000000000000000000000000000000000000000000000000000000000041ab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a241c00000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0x0e0914f1"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x0e0914f1'})
- [ok] current-round: the current round at the block is 3,479
    {"call": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "fn": "currentRound()(uint64)", "is": 3479}
    found: 3479
- [ok] round-duration: a round lasts 600 seconds
    {"call": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "fn": "ROUND_DURATION()(uint256)", "is": 600}
    found: 600
- [skip] delegation: the pinned text still recovers an account that holds an EIP-7702 delegation
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run

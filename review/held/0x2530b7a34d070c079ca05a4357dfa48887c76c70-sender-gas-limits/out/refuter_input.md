# The card, as a reader sees it

[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Round submissions to this oracle run out of gas once a recovery costs more

Contract: unnamed 0x2530b7a34d070c079ca05a4357dfa48887c76c70
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x2530b7a34d070c079ca05a4357dfa48887c76c70#code)

Why this severity: 690 gas of headroom today, about 2,410 short under a cold recovery's 3,100; the sender can re-estimate.

What happens: This oracle records rounds; submitRounds accepts one signed by the stored reporter. The proxy's delegatecall runs the code on 63/64 of the gas left, so the sender's limit is the budget. A real submission leaves 690 gas over today's need; a cold recovery adds 3,100, so it is about 2,410 short.

What the team can do: Re-estimate the gas limits of submitRounds submissions under EIP-8151 instead of reusing today's estimates.

Evidence:
- The [code behind this proxy](https://etherscan.io/address/0x0a25a7337fde482830ac9e14028fc50ce8623097#code) recovers the signer with a call that gets all but 1/64 of the gas left.
- [A real submission](https://etherscan.io/tx/0x37ae4d13d67e0b2e9aaf95bd159038f2b45567c84a6d311ff427e2359a4f2fd4) recovers the stored reporter; its 124,768 limit is 690 over the 124,078 a hand bisect gives at the block before.
- Its sender, [0x5a1f...2b0b](https://etherscan.io/address/0x5A1f2581FdcB8d0104a3bd519A8ab4289FBD2b0b), is an account with no code, which sets the gas limit.

# Sentences of What happens

- what-1: This oracle records rounds; submitRounds accepts one signed by the stored reporter.  (checks: delegate, selector, round, recovers, reporter, sig-ok, sig-bad)
- what-2: The proxy's delegatecall runs the code on 63/64 of the gas left, so the sender's limit is the budget.  (checks: ec-gas)
- what-3: A real submission leaves 690 gas over today's need; a cold recovery adds 3,100, so it is about 2,410 short.  (checks: tx, sender-eoa, rep-eoa, eip)

# Other parts and their checks

- evidence-1: checks delegate, selector, ec-gas
- evidence-2: checks tx, log, recovers, reporter, sig-ok, sig-bad
- evidence-3: checks sender-eoa, tx
- justification: checks ec-gas, rep-eoa, eip
- action: checks ec-gas, tx, sender-eoa
- pattern PQ-18, severity LOW, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] delegate: the proxy runs the code at 0x0a25a733…
    {"storage": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0a25a7337fde482830ac9e14028fc50ce8623097"}
    found: 0x0000000000000000000000000a25a7337fde482830ac9e14028fc50ce8623097
- [ok] selector: the code has the submitRounds entry point
    {"selector": "0x0a25a7337fde482830ac9e14028fc50ce8623097", "fn": "submitRounds((uint64,uint64,bytes32)[],uint64,uint256,uint256,bytes)"}
    found: 0xa653e51e present
- [ok] ec-gas: the signature check is a STATICCALL to 0x01 that is given GAS, so no gas amount is fixed
    {"bytecode": "0x0a25a7337fde482830ac9e14028fc50ce8623097", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 14,927 bytes
- [ok] tx: a real submission to this proxy succeeded as sent
    {"tx": "0x37ae4d13d67e0b2e9aaf95bd159038f2b45567c84a6d311ff427e2359a4f2fd4", "to": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "ok": true}
    found: block 26,288,922, to 0x2530b7a34d070c079ca05a4357dfa48887c76c70, succeeded
- [ok] round: the submission recorded a round
    {"logs": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "topic": "0x6f7efb5b00900843c192802a77e52da9f18fee1daa04089fc4bf159963c7968c", "from": 26288922, "to": 26288922, "min": 1}
    found: 1 logs in blocks 26,288,922 to 26,288,922, the last in block 26,288,922
- [ok] log: the submission's log carries the digest 0x5654b98f…
    {"logs": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "topic": "0x66d3b3a53f97d0ca9c3e3df2d021d50358ee2110678472c2dd7ebd9e2834634d", "from": 26288922, "to": 26288922, "has": "5654b98fb9402c65abc43cd19ce6c5228c91333817460d28f3e78c9c5226429e"}
    found: 1 logs in blocks 26,288,922 to 26,288,922, the last in block 26,288,922
- [ok] recovers: the submission's signature recovers the reporter 0x840128d4…31e1
    {"call": "0x0000000000000000000000000000000000000001", "data": "0x5654b98fb9402c65abc43cd19ce6c5228c91333817460d28f3e78c9c5226429e000000000000000000000000000000000000000000000000000000000000001cab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a24", "is": "0x000000000000000000000000840128d46e23ccc5786840798a87db42461131e1"}
    found: 0x000000000000000000000000840128d46e23ccc5786840798a87db42461131e1
- [ok] reporter: the reporter stored before the transaction is the address the signature recovers
    {"call": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "fn": "reporter()(address)", "at": 26288921, "is": "0x840128d46e23ccc5786840798a87db42461131e1"}
    found: 0x840128d46e23ccc5786840798a87db42461131e1
- [ok] sig-ok: the submission's own calldata passes at the block before
    {"call": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "data": "0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d30000000000000000000000000000000000000000000000000000000000000073000000000000000000000000000000000000000000000000000000006ae185030000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c60000000000000000000000000000000000000000000000000000000000000041ab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a241c00000000000000000000000000000000000000000000000000000000000000", "from": "0x5a1f2581fdcb8d0104a3bd519a8ab4289fbd2b0b", "at": 26288921, "is": "0x"}
    found: 0x
- [ok] sig-bad: the same call with a signature from another key over the same digest reverts
    {"call": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "data": "0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d30000000000000000000000000000000000000000000000000000000000000073000000000000000000000000000000000000000000000000000000006ae185030000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c600000000000000000000000000000000000000000000000000000000000000413ca8c8a04c0d7430284adcd53102e5fb78fa4cdc6c6d8489895523720ea5cb8c5619583efe3bfaabb4ac1cbe786f9aef41646b6e7118c28bdf0f88b8e2982fdf1c00000000000000000000000000000000000000000000000000000000000000", "from": "0x5a1f2581fdcb8d0104a3bd519a8ab4289fbd2b0b", "at": 26288921, "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0xc27d68ba', 'code': 3})
- [ok] rep-eoa: the reporter has no code, so the recovery still returns it after the change
    {"code": "0x840128d46e23ccc5786840798a87db42461131e1", "is": "empty"}
    found: empty, 0 bytes
- [ok] sender-eoa: the submission's sender has no code and sets its own gas limit
    {"code": "0x5a1f2581fdcb8d0104a3bd519a8ab4289fbd2b0b", "is": "empty"}
    found: empty, 0 bytes
- [ok] state: the reporter is set and the pause byte above it is clear at the block
    {"storage": "0x2530b7a34d070c079ca05a4357dfa48887c76c70", "slot": "0x3", "is": "0x00000000000000000001d300840128d46e23ccc5786840798a87db42461131e1"}
    found: 0x00000000000000000001d300840128d46e23ccc5786840798a87db42461131e1
- [skip] eip: the change charges 3,100 more for a cold recovery, 6,100 against 3,000
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run

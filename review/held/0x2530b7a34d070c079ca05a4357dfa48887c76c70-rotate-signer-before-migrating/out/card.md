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

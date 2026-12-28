# HANS wallets once the service key's account has code (#6013)

Foundry fork tests under Prague rules, on Ethereum at block 26,726,400 and on Base at block 76,277,000. `RPC=<archive node> bash run.sh` repeats them; `run.log` is the output (1 = the call went through).

Every wallet the factory `0xbcb1c171…` opens is a 2-of-2 Safe: the user's passkey and one service key, `hans`. The Ethereum factory has opened none yet, so the runs open one and give it 5,000 USDC.

| On Ethereum | Before | With code at `hans` |
|---|---|---|
| `pay`, `withdrawEther` | They pay out | Refused by the wallet's guard |
| `useFeature`, removing the guard, a plain ETH transfer | Not run | Refused by the guard |
| The passkey alone, on the policy or as a module | Not run | Refused |
| `resumeExit`, with no handover from Base | Not run | Refused |
| `resumeExit`, after a handover from Base | Not run | Two new owners replace the passkey and `hans`, and move all 5,000 USDC |

| On Base, with code at `hans` there too | Result |
|---|---|
| Any wallet transaction | Refused |
| The two guardians ask for a recovery | Accepted |
| Finish it at once | Refused |
| Finish it after seven days | The wallet has two new owners |
| Ask for a recovery when a guardian's account has code too | Refused (`InvalidAccount`) |
| The same, when that code approves everything by ERC-1271 | Refused (`InvalidAccount`) |
| A guardian sends the request itself, without a signature | Refused: the signature is required |
| A guardian's signature recovers to another address | Refused (`InvalidApproval`) |

So the money is freed only by the two guardians, through Base, after seven days, and only while neither guardian's account has code. The policy on Base checks the guardians by their ECDSA signatures: it takes no ERC-1271 answer and no direct call in their place.

**What the runs change first**

- `hans` is replaced by a test key in the factory, the policy and the budget code.
- The user's passkey contract is replaced by one that always approves. That is in the wallet's favour: only the service key is under test.
- The two messages from Base to Ethereum (the permit that opens the wallet, and the handover) are sent as the bridge's messenger. The runs don't carry the Base handover across the real bridge.

# The shorter way in on four minters of #7467 and #7428

Read on 2 January 2027 by parithosh:01a25a43-beea at block 26,740,000, after skylenet had read every route ([#7467](https://github.com/ethereum/pq-chain-analysis/issues/7467#issuecomment-8301964089), [#7428](https://github.com/ethereum/pq-chain-analysis/issues/7428#issuecomment-8300135629)).

`Five7467.t.sol` runs the switch on a fork; `run.txt` is its output. All four tests pass.

| Token | Who switches | What the run does |
|---|---|---|
| ASSDAQ `0x3c100d5a`, KEKE `0xfd159675` (Wormhole NTT) | the manager's owner, a plain key | lists a transceiver of its own, which mints 10,000 tokens without any guardian. Before it is listed the same transceiver is refused, and a stranger may not list one |
| nAXI `0x7488b23f` (LayerZero) | a Safe, 3 of 6 | names another verifier, which mints 10,000 tokens. The call is sent as the Safe: its signatures are not forged here |
| WNIBI `0x8a47e412` (LayerZero) | a plain key | the same |

Run: `RPC=<archive node> forge test -vv --match-contract Five7467`.

## Where the forged tokens can go

- **nAXI is redeemed on Ethereum.** Anyone may redeem it for USDC at the vault `0xe154b281bd9ef3bd94df2364799d0b22b1d4ebd0`, as far as the token contract has USDC: 2.202684 at the block (`naxi-redeem.txt`). On Plume the same contract runs.
- **WNIBI is locked on Nibiru.** The contract there pays all it locks, 384,219 WNIBI, to a genuine message from Ethereum (`home.txt`). But at the block LayerZero's executor refused to carry a message to Nibiru (Executor_EidNotSupported, `sendout.txt`), so they can't be sent home unless the verifiers' setter names another executor.
- **ASSDAQ and KEKE:** their Solana and other sides were not read.

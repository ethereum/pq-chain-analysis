# contract-b44f70af: the owner's upgrade stops a forged payout (#5773)

`B44.t.sol` runs on a mainnet fork at block 26,720,000 (Foundry; set `RPC`). The pool and the escrow's USDT are set to
6 units and the config's signer to a throwaway key, which stands for the forged one. Every contract runs its real code.

| Test | Result |
|---|---|
| Forged order | Pays the escrow's 6 units of USDT; the same order pays once |
| Owner's upgrade | One call from `0x12a0…888b` installs a new implementation; the forged order is then refused and the USDT stays. Anyone else is refused |
| New ECDSA signer | The owner can set one, and whoever forges the new key is paid |

The escrow accepts only an implementation whose `contractKind()` returns the value the present one returns, and the
stand-in returns it. The stand-in refuses every payout; it shows that the owner can change the check, not a
post-quantum signature check at work.

# The one-time-signer route on eight contracts whose owner names the signer (#5890)

Each contract accepts a payout or a message only with an ECDSA signature by its owner or by a signer that only its owner (or admin) can set. Each run is a Foundry fork test at the card's block, under Prague rules, with every top-level call as its own transaction. `RPC=<archive node> bash run.sh` repeats them; `run.log` is the output.

The route (AGENTS.md, "The one-time-signer route"):

1. The owner hands control to `C`, a contract with its own check. Here that check is a hash commitment to a secret together with the exact calls, which stands in for a post-quantum signature. `C` puts its own address in the signer slot. It has no key, so no signature passes.
2. For each payout, one transaction through `C` makes a fresh key `K` the signer, uses `K`'s signature, and takes `K` out again.
3. `K`'s signature becomes public only in that transaction, and afterwards `K` can do nothing.

| Card | Contract | What the run shows |
|---|---|---|
| `bridgemanager-189d2ea2-owner-key` | `0x189d2ea2…` | `C` passes ownership to `K`, whose EIP-7702 code redeems the voucher, forwards the NFT and hands ownership back |
| `rewards-086b9734-claim-signer` | `0x086b9734…` | `C` sets `K` as signer, the claimant's own account claims 1 WETH through EIP-7702 code, `C` takes `K` out; the other 23.30 WETH stay |
| `contract-5c9e2fbe-dvn-signer-key` | `0x5c9e2fbe…` | `K` signs one LayerZero message; END delivers it and mints for the rightful recipient. `C` also takes over the keeper's role, because the keeper can set the signer as well |
| `multipoolsdvn-5db1ccc7-dvn-signer-key` | `0x5db1ccc7…` | The same for BUGFINDER |
| `contract-82931035-dvn-signer-key` | `0x82931035…` | The same for MOOLS. `C` first removes both signers and takes over the keeper's role, because the keeper can set signers as well |
| `pangeadvnv3-6a9f3126-dvn-signer-key` | `0x6a9f3126…` | The same for bridge `0x52a4b40f` (its coin E/ACC) and for the token GROYPER |
| `pangeadvn-5fa03555-dvn-signer-key` | `0x5fa03555…` | The same for the token MIGRATE |
| `contract-786163ad-honk-placement-proof` | `0x786163ad…` | Simpler: the order signer may be a contract (ERC-1271), so `C` names one with its own check, and a forged proof without its approval is refused |

Every run starts with the forgery it ends: a test key stands in for the key in use, and with it a thief gets the NFT, the WETH, the minted tokens or the entity. Refused in every run after the change:

- the same forgery with the old key;
- the old owner (or admin, or keeper) passing ownership on or setting a signer;
- the calls without the stand-in proof, or a copied proof with other calls (the landscape: a copied approval on another order);
- where a key `K` is used: `K`'s signature before the transaction, `K` signing anything new afterwards, and the same proof a second time.

**Code swapped on the one-time key's account**

A forger who recovers a key while the transaction is pending can point that key's account at code of his own (EIP-7702) before the transaction lands.

- **The five LayerZero verifiers need no code check.** `C` uses `K`'s signature itself and never calls `K`'s account. Their runs swap the code first: the genuine message still goes through, the forger's code never runs, and every later forgery is refused.
- **`bridgemanager-189d2ea2` and `rewards-086b9734` need one.** There `C` calls an account that runs delegated code, so it must first compare that account's code hash with `0xef0100` and the approved code's address. The runs here don't have that check; [`../delegation-swap/`](../delegation-swap/README.md) shows the loss without it and the refusal with it.

**What the runs don't show**

- The owner's handover to `C` is sent as the owner's own account. It has to happen before that key can be forged.
- For the two Pangea verifiers, the other verifier an application needs (LayerZero Labs or Twinstake) is made to approve genuine and forged messages alike. The run shows that this verifier no longer helps a forger. The launch tokens accept any two of their listed verifiers, so two others together can still pass a message, whatever is done here.
- For the landscape, the fixed proof verifier is made to answer true, as it would for a proof forged with the setup's secret.

Two more cards were checked and are not reached: `bridge-1ad3b0b7-signer-key` and `bridge-cbb53f02-signer-key`. Their `setVerifyAddress` and `withdraw` refuse any caller with code (`noContractsAllowed`), so no contract can own the bridge and use it, and no key can act in the owner's transaction. The checks on the cards simulate that refusal.

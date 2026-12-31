# Pools whose contract is the withdrawal address

Reads at block 26,740,000 unless another is named. Stake at epoch 499,359 (block 26,738,500), from the query in README.md.

## EigenPods

563 pods have validators: 2,030,417 ETH, of which 1,997,463 is active. 290 of them have 300 ETH or more (2,009,632 ETH); all 290 name the beacon `0x5a2a4f2f3c18f09179b6703e63d9edd165909073` in their EIP-1967 beacon slot (read at 26,740,000). The other 273 have the same code hash, `0x71d434908b1e…`; their beacon slots weren't read. The 290 hold 5,661 ETH themselves and have 290 different owners.

The beacon's owner is the Safe `0x369e6f59` (1 of 2). Its two owners:

- the timelock `0xc06fd4f8` (ten days), which the Safe `0x461854d8` (3 of 5) orders and runs;
- the Safe `0xfea47018` (9 of 13), with no wait.

`eigenpods.py`, output in `eigenpods-output.txt`, on a fork of block 26,740,000:

- Before: a pod refuses a stranger's exit request.
- Three keys order new code for the beacon. Two are refused. Run at once, the order fails; after ten days the same three keys run it.
- Nine keys do the same at once. Eight are refused.
- Then a stranger makes the pod `0xfc1dc93c` ask for the exit of its validator 1958581, and for its merge into another pubkey. Both system contracts log the request with the pod as the source. The two are tested one after the other in the same run.
- ETH that reaches the pod is sent on to the attacker. 32 ETH is added by hand, because the beacon chain's part isn't run.

EigenLayer's own withdrawal delay doesn't slow the attacker: it lives in code that the new code replaces, and the pod pays out directly. A merge never brings the ETH to the pod.

Who can stop it in the ten days: the Safe `0xbe1685c8` (3 of 6) can cancel the order, and the 9-of-13 Safe can act first. Their owners sign with ECDSA keys too. Against the nine keys nothing waits.

## Lido: no route for forged keys found

`0xb9d79348…`, 9,610,457 ETH. Read from the verified source of the implementation `0xfb4521bd…` and of the gateway `0x17be9793…`.

- `addWithdrawalRequests` takes only the triggerable withdrawals gateway `0xdc00116a…`. The exited ETH stays in the vault, and `withdrawWithdrawals` pays only the Lido contract.
- `addConsolidationRequests` takes only the consolidation gateway `0x17be9793…`. That gateway checks a proof that each target validator has Lido's own withdrawal credentials (`_validatePubKeyWCProof`), so a merge can't leave Lido.
- The proxy's admin, and the admin of the gateway's roles, is Lido's Agent `0x3e40d73e…`, which acts on a vote.
- Not read: who holds the gateways' request roles further up, and whether a forged request could cost Lido something by exiting validators.

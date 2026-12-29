# Four contracts whose owners can end the forgery without new code

Runs of 2026-12-29 for the census's ruling on #6482, on a fork at block 26,732,540. The question for each: only ECDSA keys are ever
listed as signers, so can the contract's own administration still end the forgery and get the money out?

`PQ.sol` in `../one-time-signer` is the contract `C` in every run. It makes calls only on a hash-based one-time signature over the whole list of calls.
Nothing in its own check is an elliptic curve signature. "Test keys" were put into storage and stand for the votes of the real owners today.

| Contract | How | What `C` paid out | Script, output |
|---|---|---|---|
| Wrap's bridge `0x5dc76fd1` | one-time signer | all 2.71969806 WBTC, in two payouts | `wrap.py`, `wrap-run.log` |
| Exchange `0x00f2b67b` | one-time signer | 10 ETH of the pool, credited to a user who left with it | `eng.py`, `engine-run.log` |
| `0xca0f3f92` | the chairmen hand over | all 5,724.07 USDC | `lists.py`, `lists-run.log` |
| `0x00000000a892` | the members hand over | all 2,526.83 USDC | `lists.py`, `lists-run.log` |

**Wrap.** Its administrator is a Safe with four of six owners. The Safe votes its own keys out and `C` in, which a Safe accepts as an owner without a
signature. From then on one transaction lists a fresh key, uses its signature for one payout and removes it again. Between payouts
the only listed owner is an address nobody has a key for. The fresh key is refused before its transaction and after it, and changing the receiver in the pending
transaction makes `C` refuse the list.

**The exchange.** The owner, a plain account, passes ownership to `C`. `C` takes the 11 engine keys off the list. One transaction then lists a fresh key,
runs a batch that credits the user from the pool, and removes the key. The user leaves by the contract's delayed exit, which asks for no signature: it is refused
34,400 blocks later and pays 34,500 blocks later. The fresh key is refused before and after. The user still signs its own record with ECDSA; a forger of
that key could only credit that user.

**The two role contracts.** Both have members who change lists by two ECDSA signatures, and another list of accounts that move tokens by a direct call to
approved receivers. In the run, the members list `C`'s address before `C` exists, because `0xca0f3f92` takes only accounts without code. They approve
the receiver, take the signer off that `isValidSignature` accepts, add two addresses nobody has a key for as members, and remove themselves. Then `C` pays
out, a stranger can't, and the old members' signatures change nothing.

- `0xca0f3f92` keeps at least two chairmen, which the two keyless addresses fill.
- On `0x00000000a892` the third member isn't known. The run left it listed; one member alone changes nothing, because two different ones must sign.
- Which signers `isValidSignature` accepts today wasn't read from logs for either contract; the run lists one and removes it. The members have to remove every one of them.

**Where no such way exists** (everPay `0x38741a69`, Aox `0xb3f2f559`, HymxBridge `0x3d9c68e6`): only the contract itself changes its signers, after the signers' ECDSA
signatures, and only their signatures pay out. No account can be given control that it uses without one.

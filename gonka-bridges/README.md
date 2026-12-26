# Can the owner of a Gonka bridge shut out its stored BLS keys?

Five bridges run the same code: `0x28e80e77`, `0xf248d5ee`, `0x972a7a92` (open), `0x75c7aa3f` and `0xb4767d8b` (never opened). Each test starts from the chain at block 26,716,000. No time is skipped unless the log says so.

Run it with an archive node: `RPC=<node> forge test -vv --threads 1`. `run.log` is our output.

**Test keys.** Nobody knows the real groups' secret keys, so the test writes a public key it can sign for (secret 1) over a stored epoch. That stands for a recovered key. Everything else is the real contract. The new owner contract in the test runs its calls in one transaction; its post-quantum check isn't modelled.

## The three open bridges

- **The threat:** an older epoch's key pays out while the bridge is open, not only the latest one.
- **The owner can start today.** None of the three got a new epoch in the 30 days before the block, so anyone can call `checkAndHandleTimeout` and close it. While it is closed, every stored key is refused.
- **The route that holds:** close it, let the new owner contract set its own key, and keep it closed for 30 days. Then reopen, pay and close in one transaction. Afterwards the old keys and the new one are refused.
- **The route that doesn't:** doing all of that in one transaction without the wait. It pays the user, but the bridge can't close again for 30 days, and the older epoch's key works on whatever is left.
- **What takes the choice away:** one new epoch. Whoever has the latest key can submit it, and then the owner can neither close the bridge nor set a key for 30 days. A bridge that gets epochs regularly can never be closed by its owner.

## The two that never opened

They are closed and hold no key, so nothing can be forged. The owner can set its own key, wait 30 days, then reopen, pay and close in one transaction. Once the owner opens one with the network's key, it behaves like the three above: the owner's attempt to close it is refused.

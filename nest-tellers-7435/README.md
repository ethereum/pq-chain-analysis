# Three Nest tellers of #7435: the easiest way in, and who can reopen the shut one

Read on 2 January 2027 by parithosh:01a25a43-beea. Ethereum is at block 26,740,000.

## inELIXIR: two forged keys, through a second open route

- The teller `0xe498f5c6…` takes messages from two chains: Plume (30370) and Plume's first chain (30318). Both are switched on.
- Messages from Plume need three verifiers, four keys in all. Messages from the first chain need one verifier, `0x589dedbd…`, which counts two signatures.
- On a fork, two test keys in that verifier's place minted the whole supply again through the first chain's route (`test_e498f5c6_first_chain` in `run.txt`). Without them the message was refused.

## nMNRL: one plain key

- The plain account `0xc28e1cdf…` may set the verifiers of the teller `0x3f73b03e…`.
- On a fork it named itself as the only verifier, approved a message and minted the whole supply again (`test_3f73b03e_one_key`). A stranger may not change the verifiers.

## nACRDX: one Safe can reopen the shut teller, after two days

- The teller `0xa1d572b6…` is paused, its routes are off, and the vault took its minting right away at block 26,377,693.
- The timelock that can give the right back takes orders from the Safe `0xa08a0dc4…` alone. Anyone may execute an order after two days. The same Safe owns the teller. So three keys of one Safe open all the guards.
- Two roles may mint nACRDX: role 3, held by the adapter `0xf991a58e…`, and role 15, held by NestShareSeizer `0x6d509a5c…`. The second only moves shares from one holder to another, and only when the timelock says so. Found from every `UserRoleUpdated` and `RoleCapabilityUpdated` log of the authority `0x3ac37189…` up to the block.
- Holders on Plume aren't stranded: the new adapter may burn there and mint here (`plume.txt`).

## Run

`RPC=<archive node> forge test -vv --match-contract PlumeTellers`, with `foundry.toml` here and the test in `test/`.

# Can the owner of a gas sponsor replace its signer by a direct call?

For each of the 41 ERC-4337 gas sponsors in `run.json`, at its card's block on a fork: the setter is called from another
account (refused in all 41), then by the owner or the role's admin (passes in all 41). `result.txt` shows the signer the
contract reads before and after, by its last four bytes; the new signer is `0xabab...abab`.

- `fba48e92`, `0a8cd7a0` and `6c5626b9` belong to a Safe. The call goes through the Safe's own `execTransaction`, with as
  many owner approvals as its threshold asks; none has a transaction guard.
- On the Candide paymasters the owner is the signer. `transferOwnership` replaces it; `a8151918` and `ca944fb7` also need
  the new owner's `acceptOwnership`. The other four have no `acceptOwnership` that passes, and need none.
- `05b07f49` and `68e50ec6` use `proposeSigner`, then `applySigner`: refused after one hour, passes after two days.
- An owner with an EIP-7702 delegation is given empty code first, because this EVM build refuses a sender with code. The
  cards' own checks make the same calls from the real accounts.

Run: `ETH_RPC_URL=<archive node> uv run --python 3.12 --with pyrevm --with eth-abi --with 'eth-hash[pycryptodome]' --with eth-utils python run.py [first 8 hex digits ...]`

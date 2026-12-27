# The USDT confidential pool 0x29abf1a0: whose key is forgeable, and what the admin can change

Run for #5828 at block 26,720,000 (`run.py`, output in `output.txt`).

- **A user's key is a BN254 key.** `register` takes a point and a Schnorr proof of its discrete logarithm to the
  generator whose two coordinates stand in the pool's code. A real registration
  (`0x71515d55721303b339ff6e8c28ba9e467aa14f2257d444a54ad84edac3b6ee02`) checks out against that equation. A fresh test key registers; the
  same proof with one digit changed, or for another key, is refused.
- **The admin's six setters leave slots 5 and 6 alone.** Each ran on a fork as the admin `0xa4ce902d`; a stranger is
  refused. `setSuterAgency` hands over the admin role itself (slot 0).
- **No pairing.** The verifiers in slots 5 and 6, and the contract both call for their points (`0x5cd277c8`), name the
  precompiles 5, 6 and 7 and never 8. None of the three has an SSTORE or a DELEGATECALL, so none can be changed.
- **The secret is all a withdrawal needs** (`withdraw.js`, output in `withdraw-output.txt`; test user on a fork). USER
  registered a key and deposited 50,000 USDT. OTHER, which never held USER's Ethereum account, computed the burn proof
  from USER's secret and received 49,500 USDT; the 1% burn fee went to the agency. The pool refused a wrong secret, a
  proof with one digit changed, and the same proof sent by a third account. The secret also opens the balance that
  `getBalance` returns to anyone.
- **What the test does not show**: that anyone knows a real user's secret. That takes the discrete logarithm of the
  user's public BN254 key.

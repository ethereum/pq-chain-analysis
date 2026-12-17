[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Wrapped ETC bridge validator must rotate its key before moving to real code

Contract: EternalStorageProxy 0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0#code)

Why this severity: Nothing breaks unless the validator's account takes real code; the owner can add another validator first.

What happens: The bridge mints Wrapped ETC for a 104-byte message signed with ECDSA by its validator contract's validators. The sole validator is also the owner, an EOA; if it takes real code, signed transfers revert until another validator is added; an EIP-7702 delegation keeps working. The WETC supply is zero.

What the team can do: Add a new validator, then remove the old one, before the validator account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- The [bridge](https://etherscan.io/address/0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0#code) recovers 104-byte message signatures with ecrecover and checks each signer with its validator contract.
- The [validator contract](https://etherscan.io/address/0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1#code) holds one validator, the owner, an EOA; only the owner can add or remove validators.
- The bridge holds no ETH or [WETC](https://etherscan.io/address/0xAe2dc7508767a8ee157d97D81261CeB8A7FCf62a#code) and the WETC supply is zero; a test message signed by a fresh key executes once that key is a validator.

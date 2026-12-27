---
id: contract-ce8499a5-fixed-signer
format: 2
title: Voucher holders cannot redeem ETH if the deployer's signing key takes real code
status: confirmed
severity: CRITICAL
justification: Works until the deployer's account takes real code; the key is set only at deployment and voucher holders go unpaid.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xce8499a59b0a9501e278fdbe5c6918741e5a71d6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 120
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: Have outstanding vouchers redeemed and empty the contract before the deployer's account takes real code; EIP-7702 is safe.
evidence_level: bytecode
checks:
- id: sel-verify
  selector: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  fn: verify(uint128,uint128,uint8,bytes32,bytes32)
  says: the runtime code has the verify selector, the function that pays vouchers
  for:
  - what
- id: cmp
  bytecode: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  has: 6000809054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with the address in storage slot 0
  for:
  - evidence-1
  - what
- id: pay-caller
  bytecode: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  has: 1602179055503373ffffffffffffffffffffffffffffffffffffffff166108fc
  says: after storing the next nonce, verify sends the amount to the caller with a 2,300-gas transfer
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed message carries the Ethereum Signed Message prefix
  for:
  - notes
- id: slot0
  storage: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  slot: "0x0"
  is: "0x000000000000000000000000ed625c9aba1245fa8e22eb1f1825881517a9dce7"
  says: storage slot 0 holds the signer, the address that deployed the contract
  for:
  - evidence-2
  - what
- id: signer-code
  code: "0xed625c9aba1245fa8e22eb1f1825881517a9dce7"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: the signer account is an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0xed625c9aba1245fa8e22eb1f1825881517a9dce7"
  is: 53
  says: the signer's nonce is 53, so the account is in use
  for:
  - evidence-2
- id: next-nonce
  call: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  fn: nextNonce()(uint128)
  is: "1"
  says: one voucher has been redeemed
  for:
  - evidence-3
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  is: "80000000000000000"
  says: the contract holds 0.08 ETH
  for:
  - evidence-3
  - what
- id: live
  call: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  data: "0x2a5bb563000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000001b907e16f0b988e796eedc3c22e778beb6a70f95fbf9f4d11e5c1f4d5efbbfa4fe1ed11476ed68e32fadcb07b09be69e9b296686b1a103499325f67cfa26fa20e4"
  from: "0x1111111111111111111111111111111111111111"
  is: 0x
  override:
    "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  says: a voucher for nonce 1 and 0.001 ETH signed by a test key passes when slot 0 holds that key
  for:
  - notes
- id: badsig
  call: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  data: "0x2a5bb563000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000001b907e16f0b988e796eedc3c22e778beb6a70f95fbf9f4d11e5c1f4d5efbbfa4fe1ed11476ed68e32fadcb07b09be69e9b296686b1a103499325f67cfa26fa20e4"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: Data must be signed by contract owner
  says: the same voucher reverts with the stored signer
  for:
  - notes
- id: no1271
  bytecode: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
- id: born
  code: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  is: empty
  at: 9427055
  says: the contract did not exist one block before its deployment
  for:
  - evidence-2
- id: slot0-start
  storage: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  slot: "0x0"
  is: "0x000000000000000000000000ed625c9aba1245fa8e22eb1f1825881517a9dce7"
  at: 9427056
  says: the signer in slot 0 is the same from the deployment block on
  for:
  - justification
  - what
  - notes
- id: deployer-before
  nonce: "0xed625c9aba1245fa8e22eb1f1825881517a9dce7"
  is: 2
  at: 9427055
  says: the signer's next transaction before that block has nonce 2, and nonce 2 of this account creates this address
  for:
  - evidence-2
- id: store
  bytecode: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  has: 5b60018060008282829054906101000a90046fffffffffffffffffffffffffffffffff160192506101000a8154816fffffffffffffffffffffffffffffffff02191690836fffffffffffffffffffffffffffffffff1602179055
  says: the code's one storage write stores the next nonce in slot 1, not the signer in slot 0
  for:
  - what
  - justification
  - notes
- id: deposit
  tx: "0x9b582f40adb35134f4f8a6b049e169c1ddf829883203461fdce953af88e2ced4"
  to: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  ok: true
  says: 0xcc233e89, not the signer, deposited 0.1 ETH
  for:
  - whose
  - notes
- id: redeemed
  tx: "0xda306283d9fa4dd91fb7804d6fbdd8ad334e95a7305beaa5e750eb98ddc115db"
  to: "0xc798d5ed657adef1ca7bc6090c590319dffe8979"
  ok: true
  says: the one voucher redeemed, for 0.02 ETH, was sent through a contract of 0x541fb747, not by the signer
  for:
  - whose
  - notes
- id: signer-idle
  nonce: "0xed625c9aba1245fa8e22eb1f1825881517a9dce7"
  is: 3
  at: 9427467
  says: the signer sent nothing between the deployment and the redemption, so neither the deposit nor the redemption is its own
  for:
  - whose
  - notes
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-da13-7727-97af-f6a0ab72548e, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify pays the caller only for a voucher signed by the address in slot 0; the code's one SSTORE is the nonce in slot 1, and the signer is a 7702 delegation that still recovers."
  claims: "2282ac3fbc6da698f9f82e552f707cbf32ff6c59ebe350b93ac5be99c7d22176"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block: fixed signer/peers with no update, rescue, or exit path; others lose funds or have them locked, so CRITICAL under R3/R4 (the owner, 2026-12-25)."
  claims: "c559a7e5d35dd6e82923d953c12f59a02bc8fad2e1a2f87f81e0585273100687"
related: []
---

## What happens

This contract pays ETH to whoever calls verify with a voucher for the next nonce, signed by one key set at deployment. That path is open. If the key's account takes real code, vouchers fail and their holders go unpaid. They cannot make the key vouch, and nothing replaces it.

## Evidence

- [verify](https://etherscan.io/address/0xce8499a59b0a9501e278fdbe5c6918741e5a71d6#code) recovers the signer of nonce and amount, requires it to equal the address in storage slot 0, then pays the caller.
- The [signer](https://etherscan.io/address/0xed625c9ABa1245Fa8e22eb1f1825881517A9DCE7), the deployer, is an EIP-7702 delegation, which still signs.
- One voucher was redeemed, and the contract still holds [0.08 ETH](https://etherscan.io/address/0xce8499a59b0a9501e278fdbe5c6918741e5a71d6).

## Reviewer notes

### Mechanism

verify(nonce, amount, v, r, s) (selector 0x2a5bb563) requires nonce to equal nextNonce and the balance to exceed amount. It recovers the signer of the prefixed message whose 32 bytes are the packed nonce and amount (not their hash), and requires it to equal the address in slot 0. It then stores nextNonce + 1 and sends amount to msg.sender with transfer. The runtime code has one SSTORE, the nonce update in slot 1, so slot 0 is written only at deployment; there is no owner, setter, DELEGATECALL or proxy slot. The voucher names no recipient: whoever holds it and calls verify is paid. Holders send verify with vouchers they received; they lose the payout when the key does not vouch, and its holder loses nothing by that: third-party. The signer can still sign a voucher and redeem it from its own account, whose wallet then vouches in the same transaction; that takes the rest out but does not pay a voucher's holder. The same deployer made contract-0d42e238-fixed-signer at its next nonce, with the same shape and a hashed message.

### Checks

- eth_getCode at block 26,660,000: 1,641 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan: not verified
- value at block 26,660,000: 0.08 ETH + 0 priced tokens = $120
- The signer's account is delegated with EIP-7702 (to 0x63c0c19a), which EIP-8151 treats as a key that still recovers; real code would not.
- Disassembly at the block: one SSTORE (the nonce, slot 1), one value CALL (the transfer to the caller), one STATICCALL (ecrecover).
- The message format: the one redemption's signature (block 9,427,467) recovers to the signer over the prefix and the packed nonce and amount.
- The path is live: a voucher for nonce 1 signed by a test key passes when slot 0 holds the test key and reverts with "Data must be signed by contract owner" as deployed.
- Ruled out: an ERC-1271 path: no 1626ba7e in the code, and verify makes no call to the signer.
- Whose: users. 0xcc233e89 deposited 0.1 ETH; a contract of 0x541fb747 redeemed one voucher for 0.02 ETH; the signer sent nothing in between. A depositor takes its deposit back by voucher, whoever it is (the lead's reading for contract-0d42e238, #4661).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: judged for task #4673 from the disassembly, the state at the block and calls with overrides.
- 2026-12-23: #4701: the code read again. Its one storage write is the nonce in slot 1, so nothing replaces the signer. whose stays users. The count of 53 transactions is dropped: 53 is the signer's nonce, which its delegation raised too. Confirmed.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): the signer can still take the rest out itself, but nothing pays the holders of its vouchers.

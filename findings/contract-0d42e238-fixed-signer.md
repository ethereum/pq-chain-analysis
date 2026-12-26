---
id: contract-0d42e238-fixed-signer
format: 2
title: Voucher holders cannot redeem ETH if the deployer's signing key takes real code
status: confirmed
severity: CRITICAL
justification: Works until the deployer's account takes real code; the key is set only at deployment and voucher holders go unpaid.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x0d42e2386878ca1b57485eea289678ca892af118"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0d42e2386878ca1b57485eea289678ca892af118#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
  last: 2020-02-06
impact: funds-locked
unfixed: third-party
action: Have outstanding vouchers redeemed and empty the contract before the deployer's account takes real code; EIP-7702 is safe.
evidence_level: bytecode
checks:
- id: sel-verify
  selector: "0x0d42e2386878ca1b57485eea289678ca892af118"
  fn: verify(uint128,uint128,uint8,bytes32,bytes32)
  says: the runtime code has the verify selector, the function that pays vouchers
  for:
  - what
- id: cmp
  bytecode: "0x0d42e2386878ca1b57485eea289678ca892af118"
  has: 6000809054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with the address in storage slot 0
  for:
  - evidence-1
  - what
- id: pay-caller
  bytecode: "0x0d42e2386878ca1b57485eea289678ca892af118"
  has: 1602179055503373ffffffffffffffffffffffffffffffffffffffff166108fc
  says: after storing the next nonce, verify sends the amount to the caller with a 2,300-gas transfer
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: "0x0d42e2386878ca1b57485eea289678ca892af118"
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the voucher hash carries the Ethereum Signed Message prefix
  for:
  - notes
- id: slot0
  storage: "0x0d42e2386878ca1b57485eea289678ca892af118"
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
  says: the signer's account nonce is 53
  for:
  - evidence-2
- id: next-nonce
  call: "0x0d42e2386878ca1b57485eea289678ca892af118"
  fn: nextNonce()(uint128)
  is: "6"
  says: six vouchers have been redeemed
  for:
  - evidence-3
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x0d42e2386878ca1b57485eea289678ca892af118"
  is: "1500000000000000"
  says: the contract holds 0.0015 ETH
  for:
  - evidence-3
  - what
- id: live
  call: "0x0d42e2386878ca1b57485eea289678ca892af118"
  data: "0x2a5bb563000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000001bae5dc70ffac97282c977ef4f8a99ee64477620b68f36f0082cf952be9f04aaa15465591023345a5dc3bf57b31d8ee3866495a740251794dcbeac2425d5c00183"
  from: "0x1111111111111111111111111111111111111111"
  is: 0x
  override:
    "0x0d42e2386878ca1b57485eea289678ca892af118":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x000000000000000000000000e40e7c77425021d99d7b8d70832b30fc200853c1"
  says: a voucher for nonce 6 and 0.001 ETH signed by a test key passes when slot 0 holds that key
  for:
  - notes
- id: badsig
  call: "0x0d42e2386878ca1b57485eea289678ca892af118"
  data: "0x2a5bb563000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000001bae5dc70ffac97282c977ef4f8a99ee64477620b68f36f0082cf952be9f04aaa15465591023345a5dc3bf57b31d8ee3866495a740251794dcbeac2425d5c00183"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: Signature must be valid!
  says: the same voucher reverts with the stored signer
  for:
  - notes
- id: no1271
  bytecode: "0x0d42e2386878ca1b57485eea289678ca892af118"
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
  code: "0x0d42e2386878ca1b57485eea289678ca892af118"
  is: empty
  at: 9431297
  says: the contract did not exist one block before its deployment
  for:
  - evidence-2
- id: slot0-start
  storage: "0x0d42e2386878ca1b57485eea289678ca892af118"
  slot: "0x0"
  is: "0x000000000000000000000000ed625c9aba1245fa8e22eb1f1825881517a9dce7"
  at: 9431298
  says: the signer in slot 0 is the same from the deployment block on
  for:
  - justification
  - what
  - notes
- id: deployer-before
  nonce: "0xed625c9aba1245fa8e22eb1f1825881517a9dce7"
  is: 3
  at: 9431297
  says: the signer's next transaction before that block has nonce 3, and nonce 3 of this account creates this address
  for:
  - evidence-2
- id: store
  bytecode: "0x0d42e2386878ca1b57485eea289678ca892af118"
  has: 5b60018060008282829054906101000a90046fffffffffffffffffffffffffffffffff160192506101000a8154816fffffffffffffffffffffffffffffffff02191690836fffffffffffffffffffffffffffffffff1602179055
  says: the code's one storage write stores the next nonce in slot 1, not the signer in slot 0
  for:
  - what
  - justification
  - notes
- id: deposit-1
  tx: "0xd52cf80782e978e1e5889e6aee000b282318e66c1014b78761bcc2f675d8329d"
  to: "0x0d42e2386878ca1b57485eea289678ca892af118"
  ok: true
  says: 0xcc233e89, not the signer, deposited 0.01 ETH
  for:
  - whose
  - notes
- id: deposit-2
  tx: "0xe5465b88ee727a43aec9c99e159c29d6aa02edb3a4ede55c8febb3427d5d5cae"
  to: "0x0d42e2386878ca1b57485eea289678ca892af118"
  ok: true
  says: 0xcb46219b, not the signer, deposited 0.005 ETH
  for:
  - whose
  - notes
- id: depositor-redeems
  call: "0x0d42e2386878ca1b57485eea289678ca892af118"
  data: "0x2a5bb563000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000001c0dbc0ab9f803ab600673d8c50c7f97a4469234775e8ecff96f176a47582104a2786f83312360609cf8d521d813d5ba3b7a7ce3bd532fee1708e4d7d8e5c0a6ff"
  from: "0xcb46219ba114245c3a18761e4f7891f9c4bef8c0"
  at: 9432003
  is: 0x
  says: the second depositor's own voucher call passes with the stored signer, one block before it was mined
  for:
  - whose
  - what
  - notes
- id: signer-idle
  nonce: "0xed625c9aba1245fa8e22eb1f1825881517a9dce7"
  is: 4
  at: 9432300
  says: the signer sent nothing between the deployment and the last redemption, so neither deposit is its own
  for:
  - whose
  - notes
- id: earlier
  tx: "0x9b582f40adb35134f4f8a6b049e169c1ddf829883203461fdce953af88e2ced4"
  to: "0xce8499a59b0a9501e278fdbe5c6918741e5a71d6"
  ok: true
  says: 0xcc233e89 sent 0.1 ETH to the contract the same deployer made just before this one (its nonce 2)
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a29d9b-e3c6-7012-a70e-8d764642a0f5, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One storage write, the nonce; slot 0 unchanged since deployment, so no function replaces the key. Holders submit vouchers and lose, the signer does not: third-party. Open: whose the ETH is."
  claims: "7494639b9f3bed1a20baa90594e4120bc841de1d2fc7d3e7ceee63bd95255fbf"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One storage write, the nonce; no function replaces the key. Holders submit vouchers and lose, the signer does not: third-party. The ETH left is users' deposits, taken back by voucher."
  claims: "fc634ddce5efecb1a9ee720203fb798f0ed34643b935df59b78cece370210695"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unchanged but for the nonce: 53 counts the EIP-7702 delegation too. Fixed key in slot 0, no function replaces it; holders submit vouchers and lose, the signer does not: third-party."
  claims: "51040852387c1eeef687b04981f7ad86fb15f36ae1d58d02e17e38864acbcde0"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block: fixed signer/peers with no update, rescue, or exit path; others lose funds or have them locked, so CRITICAL under R3/R4 (the owner, 2026-12-25)."
  claims: "f225069f87f17239361653e06c9c9f58dea0b3cd42a4462676a804410c2357ab"
related: []
---

## What happens

This contract pays ETH to whoever calls verify with a voucher for the next nonce, signed by one key set at deployment. That path is open. If the key's account takes real code, vouchers fail and their holders go unpaid. They cannot make the key vouch, and nothing replaces it.

## Evidence

- [verify](https://etherscan.io/address/0x0d42e2386878ca1b57485eea289678ca892af118#code) recovers the signer of nonce and amount, requires it to equal the address in storage slot 0, then pays the caller.
- The [signer](https://etherscan.io/address/0xed625c9ABa1245Fa8e22eb1f1825881517A9DCE7), the deployer, has nonce 53 and is an EIP-7702 delegation, which still signs.
- Six vouchers were redeemed, and the contract still holds [0.0015 ETH](https://etherscan.io/address/0x0d42e2386878ca1b57485eea289678ca892af118).

## Reviewer notes

### Mechanism

verify(nonce, amount, v, r, s) (selector 0x2a5bb563) requires nonce to equal nextNonce and the balance to exceed amount. It hashes the prefixed packed nonce and amount, recovers the signer with ecrecover and requires it to equal the address in slot 0. It then stores nextNonce + 1 and sends amount to msg.sender with transfer. The runtime code has one SSTORE, the nonce update in slot 1, so slot 0 is written only at deployment; there is no owner, setter, DELEGATECALL or proxy slot. The only CALL with value is that transfer. The voucher names no recipient: whoever holds it and calls verify is paid. Holders send verify with vouchers they received; they lose the payout when the key does not vouch, and its holder loses nothing by that: third-party. The signer can still sign a voucher and redeem it from its own account, whose wallet then vouches in the same transaction; that takes the rest out but does not pay a voucher's holder, as in ethertipgateway-ac1b45f9.

### Checks

- Header facts: this address alone, at block 26,680,000.
- The signer's account is delegated with EIP-7702 (to 0x63c0c19a), which EIP-8151 treats as a key that still recovers; real code would not.
- Disassembly at the block: one SSTORE (offset 0x423, slot 1), one CALL (offset 0x466, the transfer), one STATICCALL (offset 0x4e1, ecrecover).
- The path is live: a voucher for nonce 6 signed by a test key passes when slot 0 holds the test key and reverts with "Signature must be valid!" as deployed.
- Ruled out: An ERC-1271 path: no 1626ba7e in the code, and verify makes no call to the signer.
- Ruled out: A fault usable today: a voucher must be signed for the current nonce, and every published one is spent.
- The payout is a 2,300-gas transfer to the caller, who chooses the account that receives it.
- Where the ETH came from: 0xcc233e89 deposited 0.01 ETH and 0xcb46219b 0.005 ETH in February 2020; neither is the signer. Six vouchers paid out 0.0135 ETH.
- Whose: users. A depositor takes its deposit back by voucher, whoever it is (the lead, #4661). 0xcc233e89 had also put 0.1 ETH into the contract the same deployer made just before (0xce8499a5), so it may be the team's own account; that does not change what a deposit here is.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: judged for task #4548 from the disassembly, the state at the block and calls with overrides.
- 2026-12-22: checked again for #4617. The fixed key and `third-party` hold; the question is narrowed to whether the first depositor is the team.
- 2026-12-22: #4661: the ETH left is users' deposits, by the lead's reading; confirmed.
- 2026-12-23: reworded: 53 is the signer's nonce, which its EIP-7702 delegation raises too, not its number of transactions.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): the signer can still take the rest out itself, but nothing pays the holders of its vouchers.

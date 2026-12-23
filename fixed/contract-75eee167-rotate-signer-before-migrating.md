---
id: contract-75eee167-rotate-signer-before-migrating
format: 2
title: Signed fee discount stops working if the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  code: bytecode
  code_url: https://etherscan.io/address/0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9797674d6ee20690cb411028f8c6a096d70db4c2'
value:
  usd: 1353
  whose: operator
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Replace the signer key with changeSigner before that key's account takes real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  has: 6001546001600160a01b03838116911614
  says: the signature check compares the recovered address with the signer kept in storage slot 1
  for:
  - evidence-1
  - justification
  - what
- id: lows
  bytecode: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the recovery is the standard ECDSA tryRecover (upper bound on s), which returns an error instead of reverting
  for:
  - evidence-1
  - what
- id: discread
  bytecode: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  has: 60015460649061049c90600160a01b900460ff16
  says: on a valid signature the price lookup reads the discount byte packed after the signer and divides by 100
  for:
  - evidence-1
  - what
- id: pricecheck
  bytecode: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  has: 7f5365727669636552656365697665723a20696e636f7272656374207072696365
  says: 'pay reverts with ''ServiceReceiver: incorrect price'' unless the ETH sent equals the looked-up price'
  for:
  - what
- id: discount0
  call: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  fn: discount()(uint8)
  is: 0
  says: the discount is 0 at the block
  for:
  - evidence-2
  - what
- id: signer
  call: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  fn: signer()(address)
  is: '0x85cfe0bc9746381e85559e1f147fbb8bb75bc9a0'
  says: the stored signer key
  for:
  - action
- id: signercode
  code: '0x85cfe0bc9746381e85559e1f147fbb8bb75bc9a0'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  fn: owner()(address)
  is: '0x9797674d6ee20690cb411028f8c6a096d70db4c2'
  says: the owner
  for:
  - evidence-3
  - justification
- id: ownercode
  code: '0x9797674d6ee20690cb411028f8c6a096d70db4c2'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0x9797674d6ee20690cb411028f8c6a096d70db4c2'
  min: 292
  says: the owner has sent at least 292 transactions, so the key is live
  for:
  - justification
- id: price-signed
  call: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  data: '0x830457c0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000382e446364b337ddd580851edc83fcec9ba5041a000000000000000000000000000000000000000000000000000000000000000d5374616e64617264455243323000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004107e773a9915e1b197209eac2246bafc02f79970a83c26461d0631456c8ea3dcf3aa4fbc9320fa54fffc4f1e26cf6eca6f599b185d31b693174d8cfb599e2e5d11b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000b1a2bc2ec50000'
  says: with a valid voucher signature, the price of StandardERC20 is 0.05 ETH
  for:
  - evidence-2
  - what
- id: price-unsigned
  call: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  data: '0x830457c0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000382e446364b337ddd580851edc83fcec9ba5041a000000000000000000000000000000000000000000000000000000000000000d5374616e646172644552433230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000b1a2bc2ec50000'
  says: with no signature, the price of StandardERC20 is the same 0.05 ETH
  for:
  - evidence-2
  - what
- id: verify-true
  call: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  data: '0x1084f9600000000000000000000000000000000000000000000000000000000000000060000000000000000000000000382e446364b337ddd580851edc83fcec9ba5041a00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004107e773a9915e1b197209eac2246bafc02f79970a83c26461d0631456c8ea3dcf3aa4fbc9320fa54fffc4f1e26cf6eca6f599b185d31b693174d8cfb599e2e5d11b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the public verify function accepts that signature for that address: it recovers the stored signer'
  for:
  - notes
- id: setdisc-owner
  call: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  data: '0xec993f3d0000000000000000000000000000000000000000000000000000000000000014'
  from: '0x9797674d6ee20690cb411028f8c6a096d70db4c2'
  is: 0x
  says: the owner can set the discount (here to 20)
  for:
  - evidence-3
  - what
- id: setdisc-other
  call: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  data: '0xec993f3d0000000000000000000000000000000000000000000000000000000000000014'
  from: '0x382e446364b337ddd580851edc83fcec9ba5041a'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - evidence-3
- id: cap
  call: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  data: '0xec993f3d0000000000000000000000000000000000000000000000000000000000000065'
  from: '0x9797674d6ee20690cb411028f8c6a096d70db4c2'
  reverts_with: discount cannot be more than 100
  says: the discount is capped at 100 percent
  for:
  - evidence-3
  - what
- id: setsigner-owner
  call: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  data: '0xaad2b7230000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9797674d6ee20690cb411028f8c6a096d70db4c2'
  is: 0x
  says: the owner can replace the signer with changeSigner
  for:
  - action
  - evidence-3
  - justification
- id: setsigner-other
  call: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  data: '0xaad2b7230000000000000000000000000000000000000000000000000000000000000001'
  from: '0x382e446364b337ddd580851edc83fcec9ba5041a'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - action
  - evidence-3
- id: withdraw-owner
  call: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9797674d6ee20690cb411028f8c6a096d70db4c2'
  is: 0x
  says: the owner can withdraw the ETH the contract holds
  for:
  - whose
- id: withdraw-other
  call: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x382e446364b337ddd580851edc83fcec9ba5041a'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  is: 750000000000000000
  says: the contract holds 0.75 ETH of collected fees
  for:
  - whose
- id: paytx
  tx: '0x01fbccf1dac251d4e498a2957d410144ff93276b29b704fbd1364c0ddc37b2fa'
  ok: true
  says: a token deployment paid 0.05 ETH through pay with a voucher signature
  for:
  - notes
- id: no1271
  selector: '0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer with code through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-75eee167, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified fee contract (token-creation fees). A voucher signature recovered with ECDSA and matched
    to the stored signer 0x85cfc9a0 (no code) takes a discount off the price. The discount is 0% at block 26,438,999.
    The live owner 0x9797 (no code, at least 292 transactions) can raise it with changeDiscount (capped at 100)
    and replace the signer with changeSigner. Under the lead''s ruling on #874, a signed path that a live owner
    can make the only way to an act is not redundant for good, so it stays a notice: re-rated LOW -> INFORMATIONAL
    PQ-17, impact liveness. The card states the 0% discount and the setter. Full price without a voucher works.
    The 0.75 ETH is collected fees the owner withdraws. Bytecode evidence, so a candidate. The refuter agreed. No
    corrections.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Checks compare, discread, discount0, price-signed/unsigned, setdisc/setsigner owner-only and signer() match the claims; no 1271 path, no other finding, full-price pay is a different act."
  claims: "527c985bfbdad1a3cbff55d08e21c9389533d78f59c80aae37d2b10c9e9ece0c"
related: []
---

## What happens

This contract takes ETH fees for named services. A payer holding a voucher signed by its stored signer key gets a discount, which is 0% at this block. If the signer's account takes real code, no voucher counts; the owner can raise the discount, making vouchers the only way to it.

## Evidence

- [Code](https://etherscan.io/address/0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34#code): the price lookup recovers the voucher with ECDSA, compares it with the stored signer and, on a match, takes the discount off.
- [discount()](https://etherscan.io/address/0x75eee167d2e5cc675f5b07f95d6a93e7088d6c34#code) is 0 at this block: a signed and an unsigned payment for the StandardERC20 service both cost 0.05 ETH.
- [The owner](https://etherscan.io/address/0x9797674d6ee20690cb411028f8c6a096d70db4c2) alone can raise the discount (up to 100%) with changeDiscount and replace the signer with changeSigner.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. pay(string,bytes,address) (0x346386e1) calls the price lookup (also public as 0x830457c0): price = prices[keccak(service)]; then verify(signature, address, empty bytes) builds an EIP-712 digest over the address and recovers it with OpenZeppelin tryRecover, which forwards all gas to the precompile and returns an error instead of reverting. If there is no error and the recovered address equals the signer in slot 1, the price is reduced by price*discount/100, the discount being the uint8 packed in slot 1 after the signer. pay then requires msg.value to equal that price and emits an event. With discount 0 at the block, signed and unsigned prices are equal. changeDiscount (0xec993f3d, owner only, at most 100) and changeSigner (0xaad2b723, owner only, nonzero) are the setters; withdraw (owner only) sends the held ETH to the owner. Under EIP-8151 a signer with real code recovers nothing, so verify returns false and the payer is charged the full price; nothing reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks-by-itself: the recovery forwards all gas (GAS before STATICCALL) and a failed recovery only removes the discount, so nothing fails under the change with nobody migrating; the signer has no code at the block.
- Ruled out: erc1271: the code has no isValidSignature selector, so a signer with real code is not asked another way.
- Ruled out: direct-path: a payment without a valid voucher works at full price (0.05 ETH for StandardERC20); what is lost is only the discount, 0% at the block but settable by the live owner, so the notice stays (lead's ruling, task #874).
- Ruled out: fault usable today: none seen; pay requires the exact price and the setters and withdraw refuse non-owners.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

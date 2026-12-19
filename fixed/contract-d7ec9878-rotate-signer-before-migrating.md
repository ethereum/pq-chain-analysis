---
id: contract-d7ec9878-rotate-signer-before-migrating
format: 2
title: Signed lot sales need the price signer kept off real code
status: candidate
severity: INFORMATIONAL
justification: Sales stop only if the stored signer moves to real code; an owner can replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  code: bytecode
  code_url: https://etherscan.io/address/0xd7ec987886c7fb192f8223a1f55925bb93682556#code
  copies: 1
value:
  usd: 2368
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the price signer with setSigner before its account moves to real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  has: 60019360a08084019493601f19830193908390039091019190865af1
  says: a call to the ecrecover precompile (address 1) that forwards all gas
  for:
  - what
- id: cmp
  bytecode: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  has: 600854600090600160a060020a031661332c8787878787611d1f565b600160a060020a031614
  says: the recovered signer is compared with the address stored in slot 8
  for:
  - evidence-1
  - justification
  - what
- id: tok-sig
  call: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  fn: bidWithToken(uint32,uint256,uint256,address,uint8,bytes32,bytes32,address)()
  args:
  - 21
  - 1
  - 2000000000
  - '0x0000000000000000000000000000000000000000'
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x0000000000000000000000000000000000000000'
  reverts_with: Signature is not valid
  says: a bid on lot 21 with a signature that is not the signer's is refused
  for:
  - what
- id: signer
  call: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  fn: signerAddress()(address)
  is: '0xce069e0ad5b8610ab17497e464e9bb49470483d4'
  says: the stored signer is 0xce06...83d4
  for:
  - what
- id: signer-slot
  storage: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  slot: 8
  is: '0x000000000000000000000000ce069e0ad5b8610ab17497e464e9bb49470483d4'
  says: slot 8 holds the signer
  for:
  - notes
- id: signer-code
  code: '0xce069e0ad5b8610ab17497e464e9bb49470483d4'
  is: empty
  says: the signer is an account without code
  for:
  - what
- id: avail
  call: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  fn: isAvailable(uint32)(bool)
  args:
  - 21
  is: true
  says: lot 21 is available
  for:
  - what
- id: paused
  call: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: setter-owner
  call: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000002'
  from: '0x00eb6d65e9ca31ab3ece56c2ea3fc4c3bf634d2c'
  is: 0x
  says: an owner's setSigner call succeeds
  for:
  - action
  - evidence-1
  - justification
- id: setter-other
  call: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Access denied
  says: setSigner from a non-owner is refused
  for:
  - action
- id: setter-code
  bytecode: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  has: 6008805473ffffffffffffffffffffffffffffffffffffffff1916600160a060020a0392909216919091179055
  says: setSigner writes the new address into slot 8
  for:
  - notes
- id: owner
  call: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  fn: isOwner(address)(bool)
  args:
  - '0x00eb6d65e9ca31ab3ece56c2ea3fc4c3bf634d2c'
  is: true
  says: 0x00eb...4d2c is an owner
  for:
  - action
  - justification
- id: owner-code
  code: '0x00eb6d65e9ca31ab3ece56c2ea3fc4c3bf634d2c'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0x00eb6d65e9ca31ab3ece56c2ea3fc4c3bf634d2c'
  is: 215
  says: the owner has sent 215 transactions
  for:
  - notes
- id: no1271
  selector: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call
  for:
  - what
- id: no1271-legacy
  selector: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 call
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  is: '1312085778859234821'
  says: the contract holds about 1.31 ETH
  for:
  - whose
- id: wd-owner
  call: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  data: '0xa0ef91df'
  from: '0x00eb6d65e9ca31ab3ece56c2ea3fc4c3bf634d2c'
  is: 0x
  says: an owner's withdrawEth call succeeds
  for:
  - whose
- id: wd-other
  call: '0xd7ec987886c7fb192f8223a1f55925bb93682556'
  data: '0xa0ef91df'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Access denied
  says: withdrawEth from anyone else is refused
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d7ec9878, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: an INFORMATIONAL migration notice, not LOW. Nothing breaks unless the
    key holder moves its own account to code.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bids compare the recovered signer with slot 8 (cmp, tok-sig); owner-only setSigner writes slot 8 and succeeds from the live owner; lot 21 open, not paused"
  claims: "a011440af00517c7f80f480a2d5b2fa2595a76b902e499c43f78794147f6bf03"
related: []
---

## What happens

This sale contract sells lots for ETH or tokens when the stored signer signs the price with ECDSA. Lots are open and the signer is an account without code at the block. If the signer's account takes real code, signed bids fail; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xd7ec987886c7fb192f8223a1f55925bb93682556#code) compares the ECDSA signer of a bid with the stored signer; an owner can replace it.

## Reviewer notes

### Mechanism

Unverified bytecode. bid, bidReferrer and bidWithToken require a lot of kind RATE_SIGN, then call an internal check (0x3310) that recovers the signer of hashArguments(price, deadline) with ecrecover, forwarding all gas (0x1d1f-0x1d77), and compares it with the address in slot 8 (signerAddress()). bid reverts without a reason on a mismatch; bidWithToken reverts 'Signature is not valid'; a deadline check ('Rate sign is expired') follows. setSigner (0x24c3) requires owners[msg.sender] (mapping at slot 0, 'Access denied' otherwise) and writes slot 8. At block 26,438,999: signerAddress is 0xce06...83d4, an account without code and nonce 0; the deployer 0x00eb...4d2c (created the contract at nonce 80, block 12,505,704) is an owner, an account without code with nonce 215; paused() is false; lots 1, 10, 21 and 22 are available, with expiry 2030. The 1.31 ETH held is sale proceeds the owner can withdraw with withdrawEth.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and the check compares ecrecover's result with slot 8 only.
- Ruled out: a fixed gas amount: the ecrecover call forwards all gas (GAS CALL), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: a closed path: paused() is false, lots are available, and the signer is set; bidWithToken on lot 21 reaches the signature comparison.
- Ruled out: a direct path for the same act: bidWithPlugin is operator-only ('Access denied' from another sender), and NATIVE-kind lots are a separate path; not cited as an alternative.
- Ruled out: the dossier's example transaction 0xacdba645... failed (deadline May 2021, gas limit 34,000) and is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: contract-b5e38715-rotate-signer-before-migrating
format: 2
title: NFT mints stop if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  label: 'Meta Forest Society: MFS Token'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb96c9e36d851a0b2055f027a1c4e5fac413237e9'
value:
  usd: 217
  whose: operator
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer key with setSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 60019060a0016020604051602081039080840390855afa158015611c7f57
  says: the recovery calls precompile 0x01 with all remaining gas (GAS, STATICCALL) and reverts only if the call
    fails
  for:
  - evidence-1
  - justification
  - what
- id: hashrec
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b83611c1556
  says: the shared hashing helper at 0x0c2d jumps into the recovery at 0x1c15
  for:
  - evidence-1
  - what
- id: ethmsg
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum signed-message prefix, an ECDSA personal signature
  for:
  - what
- id: presale-fn
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b61036c610468366004612453565b610b9c56
  says: the presale mint wrapper (selector 0x3765a93c, at 0x045a) jumps to 0x0b9c
  for:
  - evidence-1
- id: presale-load
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b600f546040516001600160a01b0390911690610c3390610c2d90610bcd90
  says: the presale mint loads storage slot 15 and sends the hash to the recovery
  for:
  - evidence-1
  - what
- id: presale-eq
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b6001600160a01b031614610c595760405162461bcd60e51b81526004016109a39061289756
  says: the presale mint reverts unless the recovered address equals slot 15
  for:
  - evidence-1
  - what
- id: noaccess
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 596f752068617665206e6f742061636365737320666f72206d696e74696e67
  says: the revert text of a wrong signer is You have not access for minting
  for:
  - notes
- id: public-fn
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b61036c6106e5366004612453565b61142d56
  says: the public mint wrapper (selector 0x95dba65f, at 0x06d7) jumps to 0x142d
  for:
  - evidence-1
- id: public-load
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b600f546040516001600160a01b039091169061145e9061
  says: the public mint loads storage slot 15 and sends the hash to the recovery
  for:
  - evidence-1
  - what
- id: public-eq
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b6001600160a01b0316146114845760405162461bcd60e51b81526004016109a39061289756
  says: the public mint reverts unless the recovered address equals slot 15
  for:
  - evidence-1
  - what
- id: claim-fn
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b3480156105d757600080fd5b5061036c6105e636600461264f565b6111fc56
  says: the claim wrapper (selector 0x75767784, at 0x05cb) jumps to 0x11fc
  for:
  - evidence-1
- id: claim-load
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b600f546040516bffffffffffffffffffffffff193360601b16
  says: the claim loads storage slot 15 and hashes the caller's address
  for:
  - evidence-1
  - what
- id: claim-eq
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 610c2d9060d501610bcd565b6001600160a01b03161461128957
  says: the claim sends the hash to the recovery and compares the recovered address with slot 15
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  slot: 15
  is: '0xc66f8c937599089513b19d50d73261cb28e074c8'
  says: storage slot 15 holds the signer key
  for:
  - evidence-1
  - what
- id: signer
  call: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  fn: signer()(address)
  is: '0xc66f8c937599089513b19d50d73261cb28e074c8'
  says: signer() returns the same key
  for:
  - what
- id: signer-code
  code: '0xc66f8c937599089513b19d50d73261cb28e074c8'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0xc66f8c937599089513b19d50d73261cb28e074c8'
  is: 0
  says: the signer key has sent no transaction; it signs off chain
  for:
  - notes
- id: setsigner-fn
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b34801561056257600080fd5b5061036c61057136600461233d565b6110c456
  says: the setSigner(address) wrapper at 0x0556 jumps to 0x10c4
  for:
  - action
  - evidence-2
  - justification
- id: setsigner-sel
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 636c19e7831461055657
  says: the dispatcher sends setSigner(address), selector 0x6c19e783, to 0x0556
  for:
  - notes
- id: setsigner-body
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b6000546001600160a01b031633146110ee5760405162461bcd60e51b81526004016109a3906127cd565b600f80546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSigner requires the caller to be the owner in slot 0 and writes the new key into slot 15
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownable-msg
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 4f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572
  says: 'the owner check reverts with Ownable: caller is not the owner'
  for:
  - notes
- id: owner
  call: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  fn: owner()(address)
  is: '0xb96c9e36d851a0b2055f027a1c4e5fac413237e9'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-slot
  storage: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  slot: 0
  is: '0xb96c9e36d851a0b2055f027a1c4e5fac413237e9'
  says: slot 0, which the owner checks read, holds the owner
  for:
  - notes
- id: owner-code
  code: '0xb96c9e36d851a0b2055f027a1c4e5fac413237e9'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xb96c9e36d851a0b2055f027a1c4e5fac413237e9'
  is: 44
  says: the owner has sent 44 transactions
  for:
  - evidence-2
  - justification
- id: cap-fn
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 636f8b44b0146105765780
  says: the dispatcher sends setMaxSupply(uint256), selector 0x6f8b44b0, to 0x0576
  for:
  - evidence-2
- id: cap-wrap
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b34801561058257600080fd5b5061036c6105913660046122de565b61111056
  says: the setMaxSupply wrapper at 0x0576 jumps to 0x1110
  for:
  - notes
- id: cap-body
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b6000546001600160a01b0316331461113a5760405162461bcd60e51b81526004016109a3906127cd565b60085556
  says: setMaxSupply requires the owner and writes slot 8, the supply cap, with no bound
  for:
  - evidence-2
  - what
- id: supply
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b60085481600b54600754611ca89190612946565b611cb29190612946565b1115611d0057
  says: the mint routine at 0x1c94 reverts unless slot 7 plus slot 11 plus the amount stays within slot 8
  for:
  - what
- id: supply-msg
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 546f6b656e7320737570706c792072656163686564206c696d6974
  says: that revert reads Tokens supply reached limit
  for:
  - what
- id: slot7
  storage: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  slot: 7
  is: 3636
  says: slot 7 holds 3,636
  for:
  - notes
- id: slot8
  storage: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  slot: 8
  is: 3636
  says: slot 8 holds 3,636
  for:
  - notes
- id: total
  call: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  fn: totalSupply()(uint256)
  is: 3636
  says: 3,636 tokens are minted
  for:
  - evidence-2
  - what
- id: cap
  call: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  fn: max_supply()(uint256)
  is: 3636
  says: the supply cap is 3,636, already reached
  for:
  - evidence-2
  - what
- id: reserved
  call: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  fn: reservedSupply()(uint256)
  is: 0
  says: no supply is reserved
  for:
  - what
- id: no1271
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: withdraw-fn
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b34801561047957600080fd5b5061036c610e1e56
  says: the withdraw() wrapper at 0x046d jumps to 0x0e1e
  for:
  - whose
- id: withdraw-body
  bytecode: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  has: 5b6000546001600160a01b03163314610e485760405162461bcd60e51b81526004016109a3906127cd565b60105460405160009147916001600160a01b039091169082908481818185875af1
  says: withdraw requires the owner and sends the whole balance with all gas to the address in slot 16
  for:
  - whose
- id: team
  call: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  fn: team()(address)
  is: '0x9b1e2a56eb57a621169bd037aea7903fac4c228f'
  says: the team address that receives withdrawals
  for:
  - whose
- id: team-slot
  storage: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  slot: 16
  is: '0x9b1e2a56eb57a621169bd037aea7903fac4c228f'
  says: slot 16 holds the team address
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  is: 120000000000000000
  says: the contract holds 0.12 ETH
  for:
  - notes
- id: mint-tx
  tx: '0xbd55288e3d4ec0a665d4b859ec5254f98c0ada7238461d353718bf35dc1e0052'
  to: '0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77'
  ok: true
  says: a call to this contract in block 13,811,255 with selector 0x3765a93c, the presale mint, succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5e38715, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Presale, claim and public mints all reach one recovery compared with the key in slot 15, which
    the owner (live, no code) can replace with setSigner. Minting is stopped at the 3,636 cap, which the owner can
    raise. INFORMATIONAL PQ-17 migration notice; candidate because judged from bytecode; refuter independently confirmed
    the three paths.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at block 26438999: three mints ecrecover and compare with slot 15 signer, no 1271 selector; live EOA owner can setSigner and setMaxSupply, so path is dormant not closed"
  claims: "1538a3c2a24d73334f1a422ca94d748babd33ea6919603418f368e29f719abb1"
related: []
---

## What happens

This NFT contract mints to buyers who hold an ECDSA signature from one stored signer key. Its supply cap is reached, so minting is paused; the owner can raise the cap. If that key's account takes real code, signed mints fail until the key is replaced. An EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xb5e38715d5cc7a48984b7f8323bfe39d6d8e1e77#code) of three mint functions recovers the signer with ecrecover and compares it with one stored key.
- Total supply equals the 3,636 cap. The [owner](https://etherscan.io/address/0xb96c9e36d851a0b2055f027a1c4e5fac413237e9), an account without code, can raise the cap and replace the key.

## Reviewer notes

### Mechanism

Unverified ERC-721 sale contract (name() reads Meta Forest Society). Three mint functions, selectors 0x3765a93c (presale, wrapper to 0x0b9c), 0x95dba65f (public sale, to 0x142d) and 0x75767784 (claim, to 0x11fc), each load storage slot 15 (the signer), hash the caller's address with the call's terms and a type byte, apply the Ethereum signed-message prefix and call the recovery at 0x1c15. That routine calls precompile 0x01 with all remaining gas and reverts only if the call itself fails. The recovered address must equal slot 15, else the call reverts with "You have not access for minting". Further guards: an expiry and a time window from the signed terms, per-wallet limits, the price, and a supply check at 0x1c94 that reverts with "Tokens supply reached limit" unless slot 7 plus slot 11 plus the amount stays within slot 8. At the block slots 7 and 8 both hold 3,636 (totalSupply and max_supply) and reservedSupply is 0, so every mint reverts today. setSigner (0x6c19e783, body 0x10c4) and setMaxSupply (0x6f8b44b0, body 0x1110) check the owner in slot 0 and write slot 15 and slot 8. The owner is an account without code that has sent 44 transactions, so it can reopen minting and rotate the key. The signer has no code and has sent no transaction; it is an off-chain signing key. withdraw() (owner only) sends the whole balance to the team address in slot 16.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the call to the precompile forwards all remaining gas, so the higher price alone breaks nothing.
- Ruled out: a path closed for good: the cap is reached, but the owner, an account without code, can raise it with setMaxSupply and reopen minting.
- Ruled out: an unset or migrated key: the stored signer is set, has no code and has sent no transaction.
- Ruled out: the ETH held: withdraw() is owner-only and sends the balance with all gas to the team address, so it does not depend on the signer.
- Ruled out: other mint paths: an owner-only function with selector 0x5d894b64 loops over a list; it was not read further and does not call the recovery, which has one call site reached by the three signed mints.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

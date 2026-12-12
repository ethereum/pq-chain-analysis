---
id: contract-441be5ef-rotate-signer-before-migrating
format: 2
title: Signed buys and withdrawals stop if the sale's signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  code: bytecode
  code_url: https://etherscan.io/address/0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27#code
  copies: 2
  family: 31ec77f85173212dc6dd13df9a2030e4
  upgradeable: 'no'
  admin: '0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate the signer with setSigner before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  is: contract
  says: the address runs contract code at the block
  for:
  - notes
- id: slot1
  storage: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  slot: '0x1'
  is: '0x00000000000000000000000068d1680ac32f7d6b4a9d7cf84da6d09bd75b20d2'
  says: the trusted signer is the address stored in slot 1
  for:
  - evidence-1
  - what
- id: signer
  call: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  fn: signer()(address)
  is: '0x68d1680ac32f7d6b4a9d7cf84da6d09bd75b20d2'
  says: signer() returns that stored key
  for:
  - what
- id: signer-code
  code: '0x68d1680ac32f7d6b4a9d7cf84da6d09bd75b20d2'
  is: empty
  says: the signer account has no code at the block, so its ECDSA signatures recover today
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x68d1680ac32f7d6b4a9d7cf84da6d09bd75b20d2'
  is: 0
  says: the signer account has never sent a transaction of its own
  for:
  - notes
- id: owner
  call: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  fn: owner()(address)
  is: '0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-live
  nonce: '0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5'
  is: 35
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: setter
  selector: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  fn: setSigner(address)
  says: a function replaces the stored signer
  for:
  - action
  - evidence-2
- id: setter-owner
  call: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  fn: setSigner(address)()
  args:
  - '0x68d1680ac32f7d6b4a9d7cf84da6d09bd75b20d2'
  from: '0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5'
  says: 'the owner can replace the signer: the call passes the owner gate and does not revert'
  is: null
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-stranger
  call: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  fn: setSigner(address)()
  args:
  - '0x68d1680ac32f7d6b4a9d7cf84da6d09bd75b20d2'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: an account that is not the owner cannot replace the signer
  for:
  - evidence-2
- id: no-1271
  selector: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check, so a signer with real code has no other way in
  for:
  - what
- id: recover
  bytecode: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  has: '0x5b5f6001878787876040515f8152602001604052604051611d0c9493929190613027565b6020604051602081039080840390855afa'
  says: recovery is the ecrecover precompile, called with all gas forwarded
  for:
  - evidence-1
  - what
- id: cmp-buy
  bytecode: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  has: '0x60015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166112068286868080601f0160208091040260200160405190810160405280939291908181526020018383808284375f81840152601f19601f820116905080830192505050505050506117eb565b73ffffffffffffffffffffffffffffffffffffffff161461125c57'
  says: the buy path loads the slot-1 signer, recovers from the given bytes and reverts on a mismatch
  for:
  - evidence-1
  - what
- id: cmp-withdraw
  bytecode: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  has: '0x60015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16610cd68287878080601f0160208091040260200160405190810160405280939291908181526020018383808284375f81840152601f19601f820116905080830192505050505050506117eb565b73ffffffffffffffffffffffffffffffffffffffff1614'
  says: the withdrawal path loads the slot-1 signer and compares it with the recovered address
  for:
  - evidence-1
  - what
- id: firma
  call: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  fn: withdraw(uint256,uint256,bytes)
  args:
  - 1
  - 2000000000
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  reverts_with: firma invalida
  says: 'a well-formed signature from another key is refused at the block: the signature gate is live and tied to
    the stored signer'
  for:
  - what
- id: paused
  call: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: reserve
  call: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  fn: saleReserve()(uint256)
  is: 0
  says: the sale reserve is empty at the block
  for:
  - what
- id: buy-closed
  call: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  fn: buy(uint256,uint256,uint256,bytes)
  args:
  - 1
  - 0
  - 2000000000
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  reverts_with: sin stock de venta
  says: a buy is refused for lack of stock at the block
  for:
  - what
- id: fundsale
  selector: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  fn: fundSale(uint256)
  says: a function refills the sale reserve
  for:
  - evidence-2
  - what
- id: fundsale-stranger
  call: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  fn: fundSale(uint256)()
  args:
  - 1
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: an account that is not the owner cannot refill the sale
  for:
  - evidence-2
  - what
- id: fundsale-owner
  call: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  fn: fundSale(uint256)()
  args:
  - 1
  from: '0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5'
  reverts_with: 'ERC20: insufficient allowance'
  says: the owner passes the owner gate of fundSale and stops only at its own token allowance
  for:
  - evidence-2
  - what
- id: claim
  selector: '0x773b647801808f519f14fb3196119bd1d1445397'
  fn: claim()
  says: the token has a claim function
  for:
  - evidence-3
  - what
- id: token-mint
  bytecode: '0x773b647801808f519f14fb3196119bd1d1445397'
  has: '0x5b5f6105293361072a565b90505f8103610564576040517f969bf72800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b8060055f3373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f8282546105b09190611529565b925050819055506105c1338261100156'
  says: claim() reads what the caller can claim, records it and mints it to the caller
  for:
  - evidence-3
  - what
- id: genesis
  call: '0x773b647801808f519f14fb3196119bd1d1445397'
  fn: genesis()(address)
  is: '0x79121e9ffa0390c617da70cad6d11610856a7d18'
  says: the token's Nonco Genesis contract
  for:
  - evidence-3
  - what
- id: claimable-owner
  call: '0x773b647801808f519f14fb3196119bd1d1445397'
  fn: claimableOf(address)(uint256)
  args:
  - '0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5'
  is: 0
  says: the owner can claim nothing at the block
  for:
  - evidence-3
  - what
- id: vault-token
  call: '0x773b647801808f519f14fb3196119bd1d1445397'
  fn: balanceOf(address)(uint256)
  args:
  - '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  is: 0
  says: the vault holds no Nonco tokens at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  is: 0
  says: the vault holds no ETH at the block
  for:
  - notes
- id: token
  call: '0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27'
  data: '0x1630ae67'
  is: '0x000000000000000000000000773b647801808f519f14fb3196119bd1d1445397'
  says: the sale token is fixed in the code and returned by the function at 0x1630ae67
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-441be5ef-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified code, so the card is a candidate on bytecode evidence: buy and withdraw compare an ecrecover
    result with the signer stored at slot 1, which the owner-only setSigner replaces, and the signer 0x68D1…20D2
    has no code and nonce 0, so nothing breaks unless that account takes real code. The path is dormant, not closed:
    saleReserve is 0 and the contract holds no NONCO, while the live owner 0xB617… can refill it with fundSale and
    the token''s claim() mints on a Nonco Genesis grant; replacing the key alone restores neither function. The
    first refuter agreed and asked for the reopen condition to be named, the author added it with fundSale and claim
    checks, and a fresh refuter agreed on the corrected card. The refuter noted that the owner has no Genesis entitlement
    at the block (claimableOf 0, totalSupply 0), so the reopen path needs the owner to acquire NONCO from a claimer,
    and that the 0 transactions in 90 days is this address''s own read while the study row''s 296 belong to another
    copy of the family. Who holds the signer key is the card''s open question. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signed functions compare an ecrecover result with the address stored at slot 1, the owner-only setSigner writes that slot, and the signer account has no code, so the notice holds as a candidate."
  claims: "48b82e946a50b758173d228290afbced2509bd1f7f7c820e8f511543c62cf833"
related: []
---

## What happens

Buys and withdrawals need a stored key's signature. The sale is out of stock; only its owner can refill it with fundSale, from claim() minting on Nonco Genesis grants. If the signer takes real code its signatures stop counting, so replacing the key alone restores neither; EIP-7702 delegations work.

## Evidence

- The [runtime code](https://etherscan.io/address/0x441be5ef8f996d6d8e79f1a9b485f4bce5d51d27#code) loads the address at slot 1 and compares it with an ecrecover result in both signed functions.
- setSigner replaces that key and only the [owner](https://etherscan.io/address/0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5) can call it; that owner alone can refill the sale with fundSale.
- The [Nonco token](https://etherscan.io/address/0x773b647801808f519f14fb3196119bd1d1445397#code) mints through claim(), for what Nonco Genesis grants; the owner can claim nothing at this block.

## Reviewer notes

### Mechanism

The dispatcher routes 0xbfc78b2d buy(uint256,uint256,uint256,bytes) and 0x744fb6ca withdraw(uint256,uint256,bytes) to code that first checks the paused byte at slot 20, a deadline in the future, a non-zero amount and (withdraw) the daily limit in slots 2-4; each then bumps a per-caller nonce (slot 5 for withdraw, slot 7 for buy), builds an EIP-712 digest (domain separator cached for chain 1) and calls the helper at 0x17eb, which runs the ecrecover precompile with all gas forwarded and reverts on a malformed signature. The recovered address is compared with the address stored at slot 1 (byte ranges 0x1182-0x1221 in buy and 0x0c52-0x0ced in withdraw); a mismatch reverts with 'firma invalida'. setSigner(address) (0x6c19e783) is onlyOwner, refuses the zero address ('signer cero') and writes slot 1; signer() returns slot 1 and owner() slot 0. The sale token is the constant 0x773b647801808f519f14fb3196119bd1d1445397: fundSale (onlyOwner) pulls it in with transferFrom and adds to slot 6 (saleReserve); buy pays out of it and decrements slot 6, withdraw pays it out under the daily limit. The token mints only through claim(), which pays what the Nonco Genesis contract at 0x79121e9ffa0390c617da70cad6d11610856a7d18 says the caller is owed; the owner's claimable amount is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds no isValidSignature selector and the only recovery is the ecrecover precompile.
- Ruled out: a fixed gas amount: the precompile call forwards all gas.
- Ruled out: a signature another party already holds: the signed message is presented in the same call that pays it out and its nonce is bumped there.
- Ruled out: the caller's own key: the recovered address is compared with the stored signer, not the caller, so a user has no direct call that does the same.
- Ruled out: closed for good: the reserve is 0 and the vault holds no Nonco at the block, but nothing is renounced: the owner is live, setSigner, setPaused and setDailyLimit are owner-callable, and fundSale passes the owner gate and stops only at its token allowance. New Nonco comes from claim() on a Nonco Genesis grant, and the owner's is 0, so the sale is dormant, not closed.
- Ruled out: an owner sweep: withdrawTeam, withdrawEth and burnFromReserve are onlyOwner and move the token or ETH without a signature.
- Ruled out: the row names 2 addresses with this code, but the dossier lists no copies and no replay, so nothing is claimed about another address or from a replay.

### Questions

- Who holds the signer key at 0x68D1680ac32F7d6b4A9d7cF84Da6D09BD75b20D2? The chain shows only that it has no code and no transactions of its own; the owner can replace it, but only its holder decides when to move that account to real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

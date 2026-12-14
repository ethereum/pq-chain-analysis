---
id: championpool-fa51d50e-rotate-signer-before-migrating
format: 2
title: Debits purchases fail if the signing key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signing account takes real code, and the owner can replace the key with
  setSigner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  name: ChampionPool
  code: bytecode
  code_url: https://etherscan.io/address/0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694#code
  copies: 1
  upgradeable: 'no'
  admin: '0x02b165144c45f30452ccbbda356de42316b89626'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 248
impact: liveness
action: Replace the signing key with setSigner before that key's account takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  fn: signer()(address)
  is: '0x5346ce58ea67c1bca4599c276442bd437ea64f52'
  says: signer() returns the one key a purchase must recover to
  for:
  - evidence-1
  - what
- id: slot4
  storage: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  slot: 4
  is: '0x0000000000000000000000005346ce58ea67c1bca4599c276442bd437ea64f52'
  says: storage slot 4 holds the same address that signer() returns
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  has: 6004546001600160a01b03908116911603610d5257
  says: the purchase path compares the recovered address with slot 4 and jumps to the BadSignature revert when they
    differ
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  has: 5b635cd5d23360e01b5f5260045ffd
  says: the revert it jumps to carries the error 0x5cd5d233, BadSignature
  for:
  - evidence-1
  - justification
  - what
- id: wrong-key
  call: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  data: '0x1f0dbf4111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x5cd5d233'
  says: a 65-byte signature from another key is refused with BadSignature at the block
  for:
  - evidence-1
  - what
- id: real-buy
  call: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  data: '0x1f0dbf41b7692f76a0896cdb5534fd3bac9710c5c1246cbd203424158c1e346be97084150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ac3b74e00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041b8d7b8129f4ac369e63bef2436a04b1a230e35f1a8d2f8b52f90a9a76efb7a2e2ba7d403288a613a9fcfeba05939671539cdef89d3ab6d49608d1106eaa809f91b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0b24dc8537340dcf4ff89f522f32ceb6395ef396'
  at: 26126758
  is: 0x
  says: the signature of a real purchase passes every check one block before it was mined
  for:
  - evidence-3
  - what
- id: swap-key
  call: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  data: '0x1f0dbf41b7692f76a0896cdb5534fd3bac9710c5c1246cbd203424158c1e346be97084150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ac3b74e00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041b8d7b8129f4ac369e63bef2436a04b1a230e35f1a8d2f8b52f90a9a76efb7a2e2ba7d403288a613a9fcfeba05939671539cdef89d3ab6d49608d1106eaa809f91b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0b24dc8537340dcf4ff89f522f32ceb6395ef396'
  at: 26126758
  override:
    '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x5cd5d233'
  says: with another address in slot 4 the same real signature is refused, so the key read is the stored one
  for:
  - evidence-1
  - what
- id: setter
  selector: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  fn: setSigner(address)
  says: setSigner(address) is in the runtime code
  for:
  - what
- id: setter-write
  bytecode: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  has: 6020817f9eaa897564d022fb8c5efaf0acdb5d9d27b440b2aad44400b6e1c702e65b9ed3926bffffffffffffffffffffffff60a01b6004541617600455
  says: setSigner emits SignerSet and writes the new address into storage slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-only
  call: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  fn: setSigner(address)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x118cdaa7'
  says: setSigner reverts with OwnableUnauthorizedAccount for every caller but the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  fn: owner()(address)
  is: '0x02b165144c45f30452ccbbda356de42316b89626'
  says: the owner account that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x02b165144c45f30452ccbbda356de42316b89626'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an EOA with an EIP-7702 delegation, not real code
  for:
  - action
- id: owner-nonce
  nonce: '0x02b165144c45f30452ccbbda356de42316b89626'
  is: 2035
  says: the owner account has sent 2,035 transactions, so its key is live
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x5346ce58ea67c1bca4599c276442bd437ea64f52'
  is: empty
  says: the signing key's account holds no code at the block
  for:
  - what
- id: domain
  call: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - ChampionPool
  - '1'
  - 1
  - '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's own EIP-712 domain names it ChampionPool, version 1, on chain 1
  for:
  - name
- id: no-1271
  selector: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'no ERC-1271: a signer contract''s own signature check is never asked for'
  for:
  - notes
- id: left
  call: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  fn: left()(uint256)
  is: 12
  says: 12 entries are left in the pool at the block
  for:
  - notes
- id: paused
  call: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  fn: paused()(bool)
  is: false
  says: the sale is not paused at the block
  for:
  - notes
- id: gas
  bytecode: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  has: 60015afa
  says: the recovery forwards all gas to the precompile, so no gas amount is fixed in the code
  for:
  - notes
- id: tx
  tx: '0xccbca18b2d6d7fce452e66a8d0961ff9da5e6645e6259efcea40f54b94fe3de9'
  to: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  ok: true
  says: a purchase of this contract went through at block 26,126,759
  for:
  - evidence-3
- id: nft
  call: '0x0a12ec2889dd4f523ce433a760e07f08ea9c64b2'
  fn: name()(string)
  is: Debits
  says: the collection this contract hands out is Debits
  for:
  - what
- id: transfer
  bytecode: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  has: 7f0000000000000000000000000a12ec2889dd4f523ce433a760e07f08ea9c64b26001600160a01b0316803b15610d3a576040516323b872dd60e01b815230600482015233602482015260448101859052905f908290606490829084905af1
  says: the purchase calls transferFrom on the Debits contract, from itself to the caller
  for:
  - what
- id: withdraw
  call: '0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694'
  fn: withdraw(address)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x118cdaa7'
  says: withdraw, which moves the pool's tokens out, reverts for every caller but the owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26263-878c-70e8-8b6a-d98aa5ee2bd0, DeepSeek"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A purchase reverts BadSignature unless the recovered address equals signer() (storage slot 4, shown by a slot-4 override accepting a fresh key), and setSigner is owner-only and the only writer."
  claims: "714534d38b5a2f029f352101140bfc3e99cad94c5af3b51719b39f2727b75ef8"
related: []
---

## What happens

ChampionPool hands out a Debits NFT for each purchase whose signature recovers to the key signer() returns. Any other key is refused with BadSignature. If that key's account takes real code, every purchase fails until the owner calls setSigner.

## Evidence

- The [contract](https://etherscan.io/address/0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694#code) reverts with BadSignature unless the address it recovers from a purchase equals the key signer() returns.
- setSigner stores that key and reverts for every caller but the [owner](https://etherscan.io/address/0x02b165144c45f30452ccbbda356de42316b89626), which has sent 2,035 transactions.
- A [purchase](https://etherscan.io/tx/0xccbca18b2d6d7fce452e66a8d0961ff9da5e6645e6259efcea40f54b94fe3de9) at block 26,126,759 went through, so the signed path is in use.

## Reviewer notes

### Mechanism

buy(bytes32,uint256,uint256,bytes) takes an id, a price, a deadline and a signature. It requires the sale open (not paused, the pool not empty), msg.value equal to the price and the price at most minPrice, the deadline not passed, and neither the id nor the caller used before. It builds an EIP-712 digest (domain ChampionPool, version 1, chain 1, this address) over a struct that includes msg.sender, recovers with OpenZeppelin's tryRecover and all gas, and compares the recovered address with the low 160 bits of storage slot 4, the value signer() returns; a mismatch reverts with BadSignature (0x5cd5d233). setSigner(address) writes slot 4, emits SignerSet, refuses the zero address and is onlyOwner. The owner is 0x02b165144c45f30452ccbbda356de42316b89626, an EOA with an EIP-7702 delegation, which EIP-8151 still recovers for, and 2,035 transactions. On success buy marks the id and the caller used, takes an entry out of the pool (left() falls by one in that block), calls transferFrom(address(this), msg.sender, id) on the Debits contract 0x0a12ec2889dd4f523ce433a760e07f08ea9c64b2, and forwards msg.value to payee.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: isValidSignature(bytes32,bytes) is absent from the runtime code, so a signer contract's own check is never asked for.
- Ruled out: no fixed gas amount: the recovery forwards all gas to the precompile (60015afa), so this is not a fixed-gas row.
- Ruled out: not a proxy or an unused implementation: the address answers directly and 248 transactions called it in the 90 days to the block, the last one a successful purchase.
- Ruled out: the key is set and not already a contract: signer() is 0x5346ce58ea67c1bca4599c276442bd437ea64f52 and that account holds no code at the block.
- Ruled out: the sale is open at the block (paused false, 12 entries left); the owner can pause it, which does not close the path for good.
- Ruled out: the recovery has one call site: tryRecover (0x10b7) is reached by one jump, from buy.
- Ruled out: the owner can act: setSigner from the owner does not revert, from any other caller it reverts with OwnableUnauthorizedAccount, and the owner's account has sent 2,035 transactions.
- Ruled out: a migration notice only: the dossier holds no replay of this contract failing under the change with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

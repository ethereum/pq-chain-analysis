---
id: contract-a7c1a434-rotate-signer-before-migrating
format: 2
title: Test pet mint refuses its system key once that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the system key's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  code: bytecode
  code_url: https://etherscan.io/address/0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252#code
  copies: 1
  upgradeable: 'no'
  admin: '0x98b18b40ceda43d82e190c05cce334c9aea0f4eb'
value:
  usd: 27
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the system key with setSystemAddress before that key's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  fn: name()(string)
  is: TEST Cool Pets
  says: the contract names itself TEST Cool Pets
  for:
  - what
- id: price
  call: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  fn: _price()(uint256)
  is: 5000000000000000
  says: a mint costs 0.005 ETH
  for:
  - what
- id: status
  call: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  fn: _publicMintStatus()(uint256)
  is: 3
  says: the sale status is 3, the value the signed public mint requires
  for:
  - what
- id: petid
  call: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  fn: _currentPetId()(uint256)
  is: 10004
  says: 10,004 pets are minted at the block, below the 19,999 cap
  for:
  - what
- id: petidafter
  call: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  fn: _currentPetId()(uint256)
  at: 14172935
  is: 10004
  says: the counter already stood at 10,004 on 9 February 2022
  for:
  - what
- id: petidbefore
  call: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  fn: _currentPetId()(uint256)
  at: 14172934
  is: 10003
  says: the last mint happened in block 14,172,935
  for:
  - what
- id: sysaddr
  call: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  fn: _systemAddress()(address)
  is: '0x772b92a6abe5129f8ef91d164cc757dd9bbd0bc7'
  says: the stored system key
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: sysaddrthen
  storage: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  slot: 9
  at: 14115069
  is: '0x000000000000000000000000772b92a6abe5129f8ef91d164cc757dd9bbd0bc7'
  says: the same system key was set when the January 2022 mint went through
  for:
  - evidence-2
- id: sigcode
  code: '0x772b92a6abe5129f8ef91d164cc757dd9bbd0bc7'
  is: empty
  says: the system key has no code at the block
  for:
  - justification
- id: packed
  bytecode: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  has: 6bffffffffffffffffffffffff19168252601482015260340190
  says: the mint packs the buyer's address and the nonce into 52 bytes before hashing
  for:
  - evidence-1
- id: prefix
  bytecode: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the hash gets the Ethereum signed-message prefix
  for:
  - evidence-1
- id: cmp
  bytecode: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  has: 5b6009549091506001600160a01b031661231182856124ea56
  says: the recovered signer is compared with the address in slot 9, the system key
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: sigstr
  bytecode: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  has: 43503a20496e76616c6964207369676e6174757265
  says: 'a failed check reverts with ''CP: Invalid signature'''
  for:
  - evidence-1
- id: no1271
  bytecode: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271legacy
  bytecode: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 selector
  for:
  - what
- id: minttx
  tx: '0xccd820e6b3a905c88b765955f35aa1cae7e13938bc1e684c12b25e72d1b6e24f'
  to: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  ok: true
  says: a signed public mint succeeded on 31 January 2022
  for:
  - evidence-2
- id: owner
  call: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  fn: owner()(address)
  is: '0x98b18b40ceda43d82e190c05cce334c9aea0f4eb'
  says: the owner
  for:
  - action
  - evidence-3
  - justification
- id: ownercode
  code: '0x98b18b40ceda43d82e190c05cce334c9aea0f4eb'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-3
  - justification
- id: setsys
  call: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  from: '0x98b18b40ceda43d82e190c05cce334c9aea0f4eb'
  data: '0x06210197000000000000000000000000000000000000000000000000000000000000beef'
  is: 0x
  says: the owner can set a new system key
  for:
  - action
  - evidence-3
  - justification
- id: nosetsys
  call: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  from: '0x000000000000000000000000000000000000beef'
  data: '0x06210197000000000000000000000000000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can set the system key
  for:
  - action
  - evidence-3
  - justification
- id: withdraw
  call: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  from: '0x98b18b40ceda43d82e190c05cce334c9aea0f4eb'
  data: '0x3ccfd60b'
  is: 0x
  says: the owner can withdraw the mint fees
  for:
  - whose
- id: nowithdraw
  call: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  from: '0x000000000000000000000000000000000000beef'
  data: '0x3ccfd60b'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can withdraw
  for:
  - whose
- id: setw
  call: '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  from: '0x98b18b40ceda43d82e190c05cce334c9aea0f4eb'
  data: '0x75796f76000000000000000000000000000000000000000000000000000000000000beef'
  is: 0x
  says: the owner can change the withdrawal wallet
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252'
  is: 15000000000000000
  says: the contract holds 0.015 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7c1a434, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: a migration notice; the owner, a plain account, can replace the stored
    system key with setSystemAddress. Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the public mint recovers against slot 9, the system key (cmp, ecdsa, sigstr), with no ERC-1271 (no1271); only the owner, a plain account, resets it (setsys, nosetsys)"
  claims: "1fa0b349baf6f94d84275e903bcf029e827bd31b698675154d20af1ab9976e9a"
related: []
---

## What happens

This test Cool Pets NFT sells public mints for 0.005 ETH on an ECDSA signature from one stored system key. The sale is open, but no pet has been sold since February 2022. It has no ERC-1271 path, so if that key's account takes real code, public mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [The public mint](https://etherscan.io/address/0xa7c1a4344e9d5d1299dc1cfb1c90865dca308252#code) recovers who signed the buyer's address and a nonce, and requires the stored system key.
- [A paid mint](https://etherscan.io/tx/0xccd820e6b3a905c88b765955f35aa1cae7e13938bc1e684c12b25e72d1b6e24f) passed this check in January 2022, with the same system key set.
- [The owner](https://etherscan.io/address/0x98b18b40ceda43d82e190c05cce334c9aea0f4eb), a plain account, can replace the system key with setSystemAddress.

## Reviewer notes

### Mechanism

Unverified code (name 'TEST Cool Pets'). The public mint (selector 0xf2274df3, arguments a nonce and a signature) requires tx.origin == msg.sender, _publicMintStatus == 3, _currentPetId below 19,999, msg.value == _price and one mint per address. It then hashes abi.encodePacked(msg.sender, nonce) (52 bytes, code offset 0x1921-0x195b), applies the Ethereum signed-message prefix (0x22a9), recovers the signer with OpenZeppelin ECDSA 4.x (revert strings for length, 's' and 'v'; the precompile is called with all remaining gas at 0x2819) and compares it with slot 9, _systemAddress (0x22f8-0x230d); a mismatch reverts 'CP: Invalid signature'. setSystemAddress (0x06210197) is owner-only and writes that slot. At the block the sale status is 3 (public), 10,004 pets are minted, the price is 0.005 ETH, the system key 0x772b92a6 has no code, and the owner 0x98b18b40 is an account with no code and nonce 19. The pet counter, which every sale and reserved mint advances (adoption claims do not), has not moved since block 14,172,935 (9 February 2022); the path is idle but open, and any buyer can use it again with a fresh system-key signature. The contract holds 0.015 ETH of mint fees, which withdraw (owner-only) sends to _w1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a system key with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the code; the check is OpenZeppelin ECDSA recover, not SignatureChecker.
- Ruled out: a fixed gas amount for the recovery: the precompile is called with GAS (all remaining gas), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: the system key being a contract already: it has empty code at the block.
- Ruled out: a direct path for the same act: the system key has no function that approves a buyer without a signature; the merkle sale (status 2) and adoptNPets are other acts, chosen by the owner, not by the key holder.
- Ruled out: funds locked by the 2,300-gas withdraw to _w1, which is the same address as the system key: the owner can point it elsewhere with setWithdrawalWallet (simulated at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

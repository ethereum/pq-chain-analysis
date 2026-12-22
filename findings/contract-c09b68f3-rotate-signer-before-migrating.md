---
id: contract-c09b68f3-rotate-signer-before-migrating
format: 2
title: Custody vault custodian keys must rotate before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a custodian moves its account to real code, and the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  code: bytecode
  code_url: https://etherscan.io/address/0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf#code
  copies: 1
  admin: '0x7808501d56feb39533c151939e69ef1b89d30026'
value:
  usd: 109
  basis: held
activity: {}
impact: liveness
action: Replace any custodian key with the owner's update call before that custodian's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  has: 5160019260a0808401939192601f1981019281900390910190855afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: hotcmp
  bytecode: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  has: 600183815481106144ef57fe5b6000918252602090912001546001600160a01b03161415
  says: each recovered signer is compared with the stored hot custodian array (slot 1)
  for:
  - evidence-1
  - what
- id: coldcmp
  bytecode: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  has: 600283815481106145ac57fe5b6000918252602090912001546001600160a01b03161415
  says: each recovered signer is compared with the stored cold custodian array (slot 2)
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the code
  for:
  - notes
- id: hotcount
  storage: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  slot: '0x1'
  is: 2
  says: the hot custodian array holds two entries at the block
  for:
  - evidence-1
  - what
- id: coldcount
  storage: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  slot: '0x2'
  is: 2
  says: the cold custodian array holds two entries at the block
  for:
  - evidence-1
  - what
- id: hot0
  call: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  fn: custodians(uint256)(address)
  args:
  - 0
  is: '0x9e38E34A409fCe152D69a15a744Af952Dbb09CFD'
  says: the first stored hot custodian is 0x9e38…9cfd
  for:
  - what
- id: hot1
  call: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  fn: custodians(uint256)(address)
  args:
  - 1
  is: '0x711a907E4f4294B4Be3b40C2778DfF788C872bD5'
  says: the second stored hot custodian is 0x711a…2bd5
  for:
  - what
- id: cold0
  call: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  fn: custodians_cold(uint256)(address)
  args:
  - 0
  is: '0xb76b802cA5818d54138E472D8b2F687f7E9D1F44'
  says: the first stored cold custodian is 0xb76b…1f44
  for:
  - what
- id: cold1
  call: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  fn: custodians_cold(uint256)(address)
  args:
  - 1
  is: '0x4387E79746eCfA8a47cF785CbaAbb23C6CB1DfE0'
  says: the second stored cold custodian is 0x4387…1dfe0
  for:
  - what
- id: owner
  call: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  fn: owner()(address)
  is: '0x7808501d56feb39533c151939e69ef1b89d30026'
  says: the contract owner is 0x7808…d30026
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x7808501d56feb39533c151939e69ef1b89d30026'
  is: empty
  says: the owner address is an EOA with no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x7808501d56feb39533c151939e69ef1b89d30026'
  min: 1
  says: the owner account has sent transactions and is live
  for:
  - evidence-2
  - what
- id: setter
  call: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  data: '0xb3415d95000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000cafe00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009e38e34a409fce152d69a15a744af952dbb09cfd'
  from: '0x7808501d56feb39533c151939e69ef1b89d30026'
  is: 0x
  says: the owner replaces one hot and cold custodian pair in one call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-rand
  call: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  data: '0xb3415d95000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000cafe00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009e38e34a409fce152d69a15a744af952dbb09cfd'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: an address that is not the owner cannot replace custodians
  for:
  - notes
- id: sweep
  call: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  data: '0x3659cfe6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7808501d56feb39533c151939e69ef1b89d30026'
  is: 0x
  says: the owner-only sweep succeeds from the owner at the block
  for:
  - notes
- id: sig-coldtohot
  call: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  data: '0x66bd1b4400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000475736474000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9e38E34A409fCe152D69a15a744Af952Dbb09CFD'
  reverts_with: signature invalid
  says: a hot custodian reaches the signature check in the cold-to-hot operation
  for:
  - what
- id: sig-withdraw
  call: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  data: '0x76778c08000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9e38E34A409fCe152D69a15a744Af952Dbb09CFD'
  reverts_with: signature invalid
  says: a hot custodian reaches the signature check in the withdraw operation
  for:
  - what
- id: caller-cold
  call: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  data: '0x66bd1b4400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000475736474000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb76b802cA5818d54138E472D8b2F687f7E9D1F44'
  reverts: true
  says: a cold custodian cannot send the operation; the caller gate requires a hot custodian
  for:
  - notes
- id: alive
  call: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  fn: alive()(bool)
  is: true
  says: the vault is alive at the block
  for:
  - notes
- id: tokencount
  call: '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  fn: tokenCount()(uint256)
  is: 1
  says: the vault has one configured token at the block
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  is: '50000000000000000'
  says: the vault holds 0.05 ETH at the block
  for:
  - evidence-2
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf'
  is: '19000000'
  says: the vault holds 19 USDT at the block
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c09b68f3, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to rotate-signer-before-migrating (PQ-17): the custody vault stores two hot and two cold custodian
    keys, and its signed operations recover ECDSA signers and compare them with those keys; the owner is a live
    EOA that can replace the keys directly, so the amended text covers it (no unfixed). Candidate at bytecode evidence.
    Author and refuter agree on the move; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the vault calls ecrecover with all gas and compares recovered signers with its stored hot and cold custodian arrays; the owner is a live EOA that can replace the custodian keys, so the amended text covers it (no unfixed); candidate at bytecode evidence; the issue is rotate-signer-before-migrating (owner replaces keys) rather than wallets-fixed-signers; no other card covers this contract."
  claims: "896379b3d360576c6dac16206e446cf4a71f8e646c9febb8aca06b6950252411"
related: []
---

## What happens

This vault stores two hot and two cold custodian keys; its signed operations recover ECDSA signers and match them to those keys. A custodian whose account takes real code stops recovering; an EIP-7702 delegation keeps working. The owner can replace keys, so operations stop only until rotation.

## Evidence

- [The code](https://etherscan.io/address/0xc09b68f33e37efe8545c6c2b5f9643d78f39eddf#code) calls ecrecover with all gas and compares each recovered signer with its stored hot and cold custodian arrays.
- The vault holds 0.05 ETH and 19 USDT at the block, and its owner is [a live EOA](https://etherscan.io/address/0x7808501d56feb39533c151939e69ef1b89d30026) that can replace the custodian keys.

## Reviewer notes

### Mechanism

Runtime code is unverified; read from its decompilation and storage. Slot 1 is the hot custodian array (length 2: 0x9e38…, 0x711a…); slot 2 is the cold custodian array (length 2: 0xb76b…, 0x4387…); custodians(uint256) and custodians_cold(uint256) read them. Five signed functions (0x66bd1b44, 0xaf19b65e, 0x76778c08, 0x1d42c57f, 0x04222f13) require a hot-custodian caller and call a shared verifier at 0x4319. It recovers each 65-byte signature with ecrecover (STATICCALL to precompile 1 with GAS), compares the recovered address with the hot array (flag 0) or cold array (flag 1), and requires 1+(2*hotCount)/3 = 2 signatures. ColdToHot (0x66bd1b44) and SplitProfit (0xaf19b65e) verify cold signatures; the other three verify hot signatures. The owner-only 0xb3415d95 replaces a custodian pair: it removes the hot and cold entries at the removed address's index and adds a new pair; it succeeds from the owner and reverts 'Ownable: caller is not the owner' from another address. owner() is 0x7808…, an EOA with nonce 182. The owner-only 0x3659cfe6 sets slot 4 alive false and sends the contract's ETH and tokens to its argument; it succeeds from the owner. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so a custodian whose account takes real code stops matching; an EIP-7702 delegation still recovers. The owner's direct setter is behind a plain caller check, so the amended text covers it; a migrated signer's code can also vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old wallets-fixed-signers root issue: the keys are stored in arrays and the owner can replace them, so the code shows rotate-signer-before-migrating.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed 3,000-gas recovery: the ecrecover call forwards GAS, not a constant.
- Ruled out: funds locked by a stopped operation: the owner-only sweep 0x3659cfe6 succeeds from the owner and sends the contract's ETH and tokens to an address it names.
- Ruled out: a proxy or upgrade path: the tool read no proxy and left upgradeable empty; selector 0x3659cfe6 is a kill/sweep, not upgradeTo (it sets slot 4 alive false and sends balances).
- Ruled out: an unused address or implementation: alive() is true, tokenCount is 1, the address holds 0.05 ETH and 19 USDT, and its functions are callable; copies is 1.
- Ruled out: a fault usable today: none found; the caller gate requires a stored hot custodian, signatures are checked with ECDSA, and the owner is a live EOA.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.

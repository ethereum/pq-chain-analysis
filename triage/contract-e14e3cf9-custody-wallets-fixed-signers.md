---
id: contract-e14e3cf9-custody-wallets-fixed-signers
format: 2
title: "Customers' money locks if five of a custodian's seven keys take real code"
status: candidate
severity: CRITICAL
justification: "If five of seven keys take real code, customers' money locks for good: nothing replaces a key or upgrades the wallet."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  code: bytecode
  code_url: https://etherscan.io/address/0xe14e3cf9813dc3cf74e35b13d487312a396880bd#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 81
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Before the keys' accounts take real code, move the money to a wallet whose signers can be replaced."
evidence_level: bytecode
checks:
- id: customers
  ref: https://github.com/ethereum/pq-chain-analysis/blob/9f5c8c4c88d4911a9d3d1bef83825e594ed87901/custody-wallets/README.md
  says: "the wallet's money comes from or goes to an account that takes many customers' deposits and pays them back"
  for: [evidence-3, what, justification, whose, notes]
- id: flow-in
  tx: "0xee9d6cc9e9f50c17ca93f577627c969c249e402ecc5d0f89e0257aeb706fe770"
  to: "0xc011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f"
  ok: true
  says: "the custodian's payout account sent the wallet 1,969,796 SNX"
  for: [evidence-3, what, justification, whose, notes]
- id: customer-in
  tx: "0x8f0693f1cb46ae256e78203c76074053213d63ccfac1b4c2e98769304318a272"
  to: "0x18e24850fdeceee577da1e08c63b260cff69b962"
  ok: true
  says: "a customer, 0xa79252dd, paid 255 ETH in to the payout account"
  for: [whose, what, justification, notes]
- id: customer-back
  tx: "0xd6d7d1806eaa5fe21ae1d1738377b63ed8bfcc92a247d54f7ab755b59b81f75c"
  to: "0xa79252dd18f218fb0ca9c646e2504da0e405d017"
  ok: true
  says: "the payout account later paid that customer 262 ETH"
  for: [whose, what, justification, notes]
- id: customer-in-2
  tx: "0xa5fc40f2e9271e4b5b04c8207a80d636d034939dce137757c698428ad4b80351"
  to: "0x18e24850fdeceee577da1e08c63b260cff69b962"
  ok: true
  says: "a second customer, 0x5d6196a8, paid 92 ETH in"
  for: [whose, what, justification, notes]
- id: customer-back-2
  tx: "0xd0bd6a019fac8a6a07ef6fc25ff1008ed045987f190368bef5078678c891548c"
  to: "0x5d6196a8df072082e3fdb0de80e4f2aab3e7023b"
  ok: true
  says: "and was later paid 100 ETH"
  for: [whose, what, justification, notes]
- id: payout-account
  nonce: "0x18e24850fdeceee577da1e08c63b260cff69b962"
  min: 11000
  says: "the payout account has sent more than 11,000 transactions"
  for: [whose, notes]
- id: dispatch
  bytecode: '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors; none replaces an owner
  for:
  - evidence-1
  - what
- id: loop
  bytecode: '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: the recovered address must be a marked owner, else revert; the recovery gets all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes only nonce + 1 to slot 0
  for:
  - action
  - evidence-1
  - what
- id: threshold
  call: '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners
  call: '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  fn: getOwners()(address[])
  is:
  - '0x12eF268Ed1ca7814e19cA700169E69cEA429B787'
  - '0x35fFBFedF3d9d492c3a25cE4EAD370Cb999FF428'
  - '0x53A0E934790E97AFf09f5cCa44cF93945905C0BB'
  - '0x809643E882EfEC3Dc692C14157AC24282BECCf7A'
  - '0x981C8A377BE2e6E75e66e8536E9b4e81A68e292e'
  - '0xb3550562fA88aD8585F5486a820F5c15778a6892'
  - '0xC3B6f7973c321EdE5377fcE6770E7D894D0DCe85'
  says: the wallet has seven owners
  for:
  - evidence-2
  - justification
  - what
- id: no1271a
  selector: '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call to owners
  for:
  - what
- id: no1271b
  selector: '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: nonce-now
  storage: '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the nonce is 1, one execution so far
  for:
  - what
- id: nonce-before
  storage: '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  slot: '0x0'
  at: 24000000
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the nonce was 0 at block 24,000,000
  for:
  - what
- id: o1
  code: '0x12ef268ed1ca7814e19ca700169e69cea429b787'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: o2
  code: '0x35ffbfedf3d9d492c3a25ce4ead370cb999ff428'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: o3
  code: '0x53a0e934790e97aff09f5cca44cf93945905c0bb'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: o4
  code: '0x809643e882efec3dc692c14157ac24282beccf7a'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: o5
  code: '0x981c8a377be2e6e75e66e8536e9b4e81a68e292e'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: o6
  code: '0xb3550562fa88ad8585f5486a820f5c15778a6892'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
- id: o7
  code: '0xc3b6f7973c321ede5377fce6770e7d894d0dce85'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
related: [contract-e14e3cf9-wallet-owner-keys]
---

## What happens

This custody wallet pays out only when three of its seven fixed signers sign with ECDSA. A custodian runs the keys, and the money is its customers'. If five of those accounts take real code, the money locks for good. Customers can't sign or vouch, and nothing replaces a key.

## Evidence

- The wallet's [code](https://etherscan.io/address/0xe14e3cf9813dc3cf74e35b13d487312a396880bd#code) recovers each signature with ECDSA, accepts only listed owners and cannot change them.
- [The wallet](https://etherscan.io/address/0xe14e3cf9813dc3cf74e35b13d487312a396880bd) needs three signatures from seven owners; none of the seven owner accounts has code today.
- [A transfer of 1,969,796 SNX](https://etherscan.io/tx/0xee9d6cc9e9f50c17ca93f577627c969c249e402ecc5d0f89e0257aeb706fe770) from the custodian's payout account. That account has paid back 220 accounts that had paid ETH in.

## Reviewer notes

### Mechanism

Same code as contract-40f9f920 (code hash de6740cf...06a16 read in the dossier). execute checks exactly threshold (slot 1) ECDSA signatures; each recovered address must exceed the previous one and be marked in the owner mapping (slot 2), else revert. The only storage write is nonce + 1; there is no delegatecall and no owner-changing selector. Owners with real code would fail the recovery check under EIP-8151.

Whose money (#6123): the custodian's customers'. The wallet took 1,969,796 SNX from it: 0x18e24850, an account that got ETH from 1,239 accounts and paid 569, 220 of which had paid in before. One account, 0xb5177838, sends every call to this wallet and its sisters, so one party runs them. The census's rule (#6123): a wallet whose keys are all the custodian's, holding customers' money, is `unfixed: third-party`, and CRITICAL where only those same signatures could replace a key. Here no function replaces one and nothing upgrades the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace owners or upgrade: eleven selectors, only the nonce is written.
- Ruled out: breaks by itself: the recovery gets all gas.
- Ruled out: other copies: 621 more addresses run this code; this card is about this address only, whose owners, balance and nonce were read here.
- Ruled out: its one priced token holding ($81 in the dossier) is not named by any check here, so the card makes no claim about it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6123: the money is customers' and the keys are the custodian's; re-rated from INFORMATIONAL to CRITICAL and moved to triage/ as a candidate, without its old reviews.

---
id: contract-e14e3cf9-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its assets if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; three owners can first move the assets out.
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
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the assets to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000c011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000003b2c6cbabb6c19fe90e0c598f20a022b2245b6f146bb8f3849188eddfa36acdb43457e87f14d19d0596b89add18e1c697ad219cb3faca9e18ec26ae092c17beb8ea59a85ca5e3f0b1f201266480e506df2a746d6d1688919dc6824a0b4a8246f400000000000000000000000000000000000000000000000000000000000000032ef274a730f611e0262c09b37f457de1777a9fa74eac0a6e077a76a134fec51d5973e134cccca5b3a2aff3b9d985f4d5fc0aeb4aa4b7f06a4b181c8406fbb6302fa2c23c29499a54964f9c2071daab09637b40fab0ad8a2b91e6603f61d617ad0000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000051dac207a00000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 25042488
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0xe14e3cf9813dc3cf74e35b13d487312a396880bd'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000c011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000003b2c6cbabb6c19fe90e0c598f20a022b2245b6f146bb8f3849188eddfa36acdb43457e87f14d19d0596b89add18e1c697ad219cb3faca9e18ec26ae092c17beb8ea59a85ca5e3f0b1f201266480e506df2a746d6d1688919dc6824a0b4a8246f400000000000000000000000000000000000000000000000000000000000000032ef274a730f611e0262c09b37f457de1777a9fa74eac0a6e077a76a134fec51d5973e134cccca5b3a2aff3b9d985f4d5fc0aeb4aa4b7f06a4b181c8406fbb6302fa2c23c29499a54964f9c2071daab09637b40fab0ad8a2b91e6603f61d617ad0000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000051dac207a00000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 25042488
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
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
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; execute takes an executor argument that must be the caller or zero, so the owners name their own submitter (or none), who sends the transaction, calls the migrated owners' wallets first to vouch, then calls execute; it pays the signed destination with the signed value and data."
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show a fixed 3-of-7 ECDSA owner set, no owner-changing selector, no ERC-1271 path, and owners without code: a PQ-17 migration notice; the PQ-12 card is a different issue."
  claims: "3f9b8abb2dcae9fcef30135b29c8ea43393ce302ab00648db3410779e1ca4b5a"
related: [contract-e14e3cf9-wallet-owner-keys]
---

## What happens

This wallet moves assets only when three of its seven owners sign with ECDSA. Its owner list is fixed: no function changes it. An owner whose account takes real code stops counting; if five do, the wallet is locked. An EIP-7702 delegation keeps working. It holds no ETH and has executed once.

## Evidence

- The wallet's [code](https://etherscan.io/address/0xe14e3cf9813dc3cf74e35b13d487312a396880bd#code) recovers each signature with ECDSA, accepts only listed owners and cannot change them.
- [The wallet](https://etherscan.io/address/0xe14e3cf9813dc3cf74e35b13d487312a396880bd) needs three signatures from seven owners; none of the seven owner accounts has code today.

## Reviewer notes

### Mechanism

Same code as contract-40f9f920 (code hash de6740cf...06a16 read in the dossier). execute checks exactly threshold (slot 1) ECDSA signatures; each recovered address must exceed the previous one and be marked in the owner mapping (slot 2), else revert. The only storage write is nonce + 1; there is no delegatecall and no owner-changing selector. Owners with real code would fail the recovery check under EIP-8151.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. The one payment this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace owners or upgrade: eleven selectors, only the nonce is written.
- Ruled out: breaks by itself: the recovery gets all gas.
- Ruled out: other copies: 621 more addresses run this code; this card is about this address only, whose owners, balance and nonce were read here.
- Ruled out: its one priced token holding ($81 in the dossier) is not named by any check here, so the card makes no claim about it.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? It exchanges real sums with 0x18e24850, which has paid 220 accounts back that had paid ETH in (#6123). Is that enough to show customers' money?
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).

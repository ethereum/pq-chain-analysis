---
id: contract-7e2c4f33-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its ETH if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; three owners can first move the ETH to a
  new wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  code: bytecode
  code_url: https://etherscan.io/address/0x7e2c4f33171684242d84734c9f4673801a0b7869#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 270684
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000051dac207a0000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000038fc015ecac328c98bef582c418184d364a29e75b38d8713d31c4d3b6d455ba1b3bbc521bf482ecfc1ce9d0f1205022809d00e641fb0a8908b0165f7fe3395467aeacf0a9e28c87234917cd45897aec31c430d0635ea8634c9bac777a5bdf798200000000000000000000000000000000000000000000000000000000000000032ecfb9c111e50ad91636096250cdd001b58c644eed6c9081e485b8b6bb20c3f3119ab8c0f7b33775d68c3a372abbe5961f365111a714774c3443d5bf4a916a2d636b5b752f77ec6ad1be6d601953ef9d993f33c14a9afbf0acb29e2149dbbb0f0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 24934768
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000051dac207a0000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000038fc015ecac328c98bef582c418184d364a29e75b38d8713d31c4d3b6d455ba1b3bbc521bf482ecfc1ce9d0f1205022809d00e641fb0a8908b0165f7fe3395467aeacf0a9e28c87234917cd45897aec31c430d0635ea8634c9bac777a5bdf798200000000000000000000000000000000000000000000000000000000000000032ecfb9c111e50ad91636096250cdd001b58c644eed6c9081e485b8b6bb20c3f3119ab8c0f7b33775d68c3a372abbe5961f365111a714774c3443d5bf4a916a2d636b5b752f77ec6ad1be6d601953ef9d993f33c14a9afbf0acb29e2149dbbb0f0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 24934768
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: dispatch
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - action
  - what
- id: fallback
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: lencheck
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - notes
- id: loop
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: ecrecover gets all gas; the recovered address must exceed the previous one and be marked in the owner mapping
    at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0
  for:
  - action
  - what
- id: callseg
  bytecode: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - justification
- id: selnonce
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: nonce()
  says: one of the eleven selectors is the nonce getter
  for:
  - notes
- id: selthreshold
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - notes
- id: selisowner
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - notes
- id: selgetowners
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - notes
- id: seldomain
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: domainSeparator()
  says: one of the eleven selectors is the domain separator getter
  for:
  - notes
- id: selname
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: NAME_HASH()
  says: one of the eleven selectors is a constant getter
  for:
  - notes
- id: selversion
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: VERSION_HASH()
  says: one of the eleven selectors is a constant getter
  for:
  - notes
- id: seltxtype
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: TXTYPE_HASH()
  says: one of the eleven selectors is a constant getter
  for:
  - notes
- id: selsalt
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: SALT()
  says: one of the eleven selectors is a constant getter
  for:
  - notes
- id: domaintype
  call: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  data: '0x33330fe0'
  is: '0xd87cd6ef79d4e2b95e15ce8abf732db51ec771f1ca2edccf22a46c729ac56472'
  says: the eleventh selector returns the EIP-712 domain type hash, a constant
  for:
  - notes
- id: no1271a
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: getOwners()(address[])
  is:
  - '0x30b0c63754bfc083b118b1e025b6aaf562e20438'
  - '0x43025be0c636be17c05258fa9a0228b22c61bc1e'
  - '0x847563a90b472cd8860bd097674a94874ae25618'
  - '0x97b04258a66b85d11ca4677147140c228174baa4'
  - '0xa28732aa11890480d6a8fd92579d6b32a9d03a3b'
  - '0xc13b2492a610b43a9daa08134976b1b52252f603'
  - '0xd65c89423741a7496ee503d5dbc4c234fb08ac5a'
  says: the wallet lists seven owners
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  is: '149999765900000002048'
  says: the wallet holds about 150 ETH
  for:
  - what
- id: balance-old
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  at: 25000000
  is: '149999765900000002048'
  says: the same balance at block 25,000,000
  for:
  - what
- id: nonce
  call: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: nonce()(uint256)
  is: 1
  says: the wallet's signed-call counter is 1
  for:
  - what
- id: nonce-old
  call: '0x7e2c4f33171684242d84734c9f4673801a0b7869'
  fn: nonce()(uint256)
  at: 25000000
  is: 1
  says: the counter was 1 at block 25,000,000 too
  for:
  - what
- id: o1
  code: '0x30b0c63754bfc083b118b1e025b6aaf562e20438'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: o2
  code: '0x43025be0c636be17c05258fa9a0228b22c61bc1e'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: o3
  code: '0x847563a90b472cd8860bd097674a94874ae25618'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: o4
  code: '0x97b04258a66b85d11ca4677147140c228174baa4'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: o5
  code: '0xa28732aa11890480d6a8fd92579d6b32a9d03a3b'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: o6
  code: '0xc13b2492a610b43a9daa08134976b1b52252f603'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
- id: o7
  code: '0xd65c89423741a7496ee503d5dbc4c234fb08ac5a'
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
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks loop, recover, threshold(3) and owners(7, no code) show a fixed ECDSA owner set with no ERC-1271 or setter, so it fits PQ-17; PQ-12 card covers a different issue."
  claims: "199ab5fb7fdc36d4949062b2b42bdce3807c91c6ff0e05db7cd494c4577acbf0"
related: [contract-7e2c4f33-wallet-owner-keys]
---

## What happens

This wallet holds about 150 ETH and moves funds only when three of its seven owners sign with ECDSA. Its owners are fixed: no function changes them. If five owners take real code, the ETH is locked; an EIP-7702 delegation keeps working. Idle: nonce and balance are unchanged since block 25,000,000.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x7e2c4f33171684242d84734c9f4673801a0b7869#code) recovers each signature with ECDSA, accepts only listed owners and needs three.
- None of the [wallet's seven owner accounts](https://etherscan.io/address/0x30b0c63754bfc083b118b1e025b6aaf562e20438) has real code at the block.

## Reviewer notes

### Mechanism

execute requires exactly threshold signatures (slot 1), hashes the call under the stored domain separator and the nonce, and for each signature calls the ecrecover precompile with all gas, requiring the recovered address to be above the previous one and marked in the owner mapping (slot 2). It then writes nonce+1 and calls the signed destination. Bytecode snippets match the family's reviewed card (checked here); no owner-changing or upgrade function exists in the eleven selectors, and the only storage write is the nonce.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. The one payment this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: owner replacement or upgrade: eleven selectors, ten getters; no delegatecall.
- Ruled out: three forged owner keys (PQ-12): not this card's claim.
- Ruled out: other copies: not read here.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).

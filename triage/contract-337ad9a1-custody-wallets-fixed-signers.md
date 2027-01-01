---
id: contract-337ad9a1-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its UNI if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; three owners can first move the tokens to
  a new wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  code: bytecode
  code_url: https://etherscan.io/address/0x337ad9a11a89b7177a231e8a1e352d181c3d69d4#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 57315
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the tokens to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  data: '0xa0ab96530000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f98400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000327419bf9609b47ea4ad46aec7af42b14c58596d791174147847bce60f7825ea1a7231aa41ed50236642b4c7ad62e56d838c85f420ed232e84edead73fee1f104d85ed69087cc01b210d0a99c260d03f7b35e516d22155de340bab459b4c2fbc100000000000000000000000000000000000000000000000000000000000000032b243baffc49ee92b8cf85c01046ef382d2a855d96eb99410c5ff39a0eb314fd12ef19e36037680effcde6c22625a9a527a491cd035302f6149ba74414a2bbdf0004014bfc5f19e8d0bcc2c74a2064d24ec9e8a1d31bafde918f5f8bfcaec8bf0000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000051dac207a00000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 25042528
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  data: '0xa0ab96530000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f98400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000327419bf9609b47ea4ad46aec7af42b14c58596d791174147847bce60f7825ea1a7231aa41ed50236642b4c7ad62e56d838c85f420ed232e84edead73fee1f104d85ed69087cc01b210d0a99c260d03f7b35e516d22155de340bab459b4c2fbc100000000000000000000000000000000000000000000000000000000000000032b243baffc49ee92b8cf85c01046ef382d2a855d96eb99410c5ff39a0eb314fd12ef19e36037680effcde6c22625a9a527a491cd035302f6149ba74414a2bbdf0004014bfc5f19e8d0bcc2c74a2064d24ec9e8a1d31bafde918f5f8bfcaec8bf0000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000051dac207a00000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 25042528
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: loop
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each recovered address must be marked in the owner mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1; no other write
  for:
  - action
  - what
- id: callseg
  bytecode: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - justification
- id: no1271a
  selector: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call path
  for:
  - justification
  - what
- id: no1271b
  selector: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy one
  for:
  - justification
  - what
- id: threshold
  call: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: getOwners()(address[])
  is:
  - '0x4f257cd1777c9dfac79e27d4714a623b10d5ce4b'
  - '0x6886e66f7dd8b9653338333a3c2c11a2d719ae8b'
  - '0x6abcea08bdd47ffc5d28472dafab24dbaa3e9958'
  - '0x77ba5c01df277466c6eea21d3f02e06245d70778'
  - '0x9a25725993adfb17a451cfd19b40e65036417a2b'
  - '0xd6c69f5b323a0019150869e71026d4125279477b'
  - '0xf1cd6e87d491cb5d30fdea206468e07028ddcc49'
  says: the wallet has seven fixed owners
  for:
  - evidence-1
  - justification
  - what
- id: nonce-now
  call: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - what
- id: nonce-before
  call: '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  fn: nonce()(uint256)
  is: 0
  at: 25000000
  says: none had run at block 25,000,000
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x337ad9a11a89b7177a231e8a1e352d181c3d69d4'
  is: '11010000000000000000000'
  says: it holds 11,010 UNI
  for:
  - what
- id: o1
  code: '0x4f257cd1777c9dfac79e27d4714a623b10d5ce4b'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: o2
  code: '0x6886e66f7dd8b9653338333a3c2c11a2d719ae8b'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: o3
  code: '0x6abcea08bdd47ffc5d28472dafab24dbaa3e9958'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: o4
  code: '0x77ba5c01df277466c6eea21d3f02e06245d70778'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: o5
  code: '0x9a25725993adfb17a451cfd19b40e65036417a2b'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: o6
  code: '0xd6c69f5b323a0019150869e71026d4125279477b'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
- id: o7
  code: '0xf1cd6e87d491cb5d30fdea206468e07028ddcc49'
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
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show execute recovers each signature by ecrecover against fixed owners (3 of 7, no code), no ERC-1271, nonce-only write; fits PQ-17 wallet owners; PQ-12 card is a different issue."
  claims: "514572d937bdf0bccb9a7c069e6b89edc89f65106b999346ea4ad42a21390d0f"
related: [contract-337ad9a1-wallet-owner-keys]
---

## What happens

This wallet moves funds only when three of its seven owners sign with ECDSA. The owners are fixed and asked by ECDSA only; the wallet holds 11,010 UNI and no ETH. If five owners take real code, the UNI is locked; an EIP-7702 delegation keeps working. It ran one signed payout.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x337ad9a11a89b7177a231e8a1e352d181c3d69d4#code) recovers each signature with ECDSA and accepts only listed owners, three of seven.
- [The first owner](https://etherscan.io/address/0x4f257cd1777c9dfac79e27d4714a623b10d5ce4b) and the six others have no code at the block.

## Reviewer notes

### Mechanism

Same bytecode as the filed wallet 0x40f9f920 (same code hash). execute needs threshold signatures (slot 1), recovers each with ecrecover, requires the address be marked in the owner mapping (slot 2) and above the previous one, then writes nonce+1 and calls the signed destination. The only storage write is the nonce, so owners cannot change; no ERC-1271 selector.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. The one payment this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: a way to replace owners or upgrade: the code writes only the nonce (same code as the filed wallet).
- Ruled out: an ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: owners already with code: all seven are empty at the block.
- Ruled out: a separate PQ-12 owner-key card for this address is not repeated here.

### Questions

- whose money the 11,010 UNI is: no check shows it.
- Whose money does this wallet hold, the custodian's own or its customers'? It exchanges real sums with 0x18e24850, which has paid 220 accounts back that had paid ETH in (#6123). Is that enough to show customers' money?
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).

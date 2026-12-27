---
id: batchcallandsponsor-81803038-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x81803038bdbc933171d2589dacc1a612e6a83dd8'
  name: BatchCallAndSponsor
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x5de38723ab5b9d4cb06fb74ab86d60884f9f563d#code
  proxy_of: null
  copies: 16
  family: '0x4238b06515316cfd3a5e815d2e53e30fbb86568060cf948eb94581bc79bb2714'
  upgradeable: null
  admin: null
value:
  usd: 202
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code hash equals the confirmed twin's; signed batch needs recovery == address(this), unsigned a self-call; stand-in run passes for its own key only; delegation and holdings re-read: PQ-20."
  claims: "1a1c38a25fa57d990f65e62787177f35eb9b26e1b4cb17b12c6a9adbd3c9539f"
related:
- batchcallandsponsor-015a7fac-7702-own-key-only
checks:
- id: name
  source: '0xad9cca330a131cd3bf3886db21d734ec60ab3076'
  file: BatchCallAndSponsor.sol
  has: contract BatchCallAndSponsor {
  says: the verified source of the same code names the contract BatchCallAndSponsor
  for:
  - name
  - what
  line: 23
- id: rec
  source: '0xad9cca330a131cd3bf3886db21d734ec60ab3076'
  file: BatchCallAndSponsor.sol
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
  line: 63
- id: own
  source: '0xad9cca330a131cd3bf3886db21d734ec60ab3076'
  file: BatchCallAndSponsor.sol
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 64
- id: self
  source: '0xad9cca330a131cd3bf3886db21d734ec60ab3076'
  file: BatchCallAndSponsor.sol
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch is closed to callers other than the account
  for:
  - evidence-2
  - what
  line: 76
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: deleg
  code: '0x81803038bdbc933171d2589dacc1a612e6a83dd8'
  is: delegation
  target: '0x5de38723ab5b9d4cb06fb74ab86d60884f9f563d'
  says: the account's code is an EIP-7702 delegation to the BatchCallAndSponsor logic
  for:
  - what
  - justification
  - action
  - evidence-3
  - whose
- id: nonce
  nonce: '0x81803038bdbc933171d2589dacc1a612e6a83dd8'
  is: 1
  says: the account's transaction nonce is 1
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x81803038bdbc933171d2589dacc1a612e6a83dd8'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-3
- id: tok-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x81803038bdbc933171d2589dacc1a612e6a83dd8'
  is: 202000000
  says: the account holds 202 USDC
  for:
  - evidence-3
  - notes
- id: dcode
  code: '0x5de38723ab5b9d4cb06fb74ab86d60884f9f563d'
  is: contract
  bytes: 1954
  says: the delegate holds 1,954 bytes of runtime code
  for: [notes]
- id: hash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args: ['0x5de38723ab5b9d4cb06fb74ab86d60884f9f563d']
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0xf3462ea6acaf3e31c41dfca2bca4404412ccdf1251a030b134122ae0d439dcb3'
  says: keccak256 of the delegate's runtime code, read by EXTCODEHASH in a probe the call places at an unused address
  for: [notes, what]
- id: twinhash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args: ['0xad9cca330a131cd3bf3886db21d734ec60ab3076']
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0xf3462ea6acaf3e31c41dfca2bca4404412ccdf1251a030b134122ae0d439dcb3'
  says: the same probe gives the same hash for the related card's delegate, so both run the same code
  for: [notes, what]
- id: own-key-passes
  call: '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706'
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041105a211f659fdd24e05c12c83126f0748e04eb549173f78bad86e26763bd54535200db91b39a873dc0800b598994781c13581af31b3720f7c776700a056b22371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef01005de38723ab5b9d4cb06fb74ab86d60884f9f563d'
  is: '0x'
  says: on a stand-in account with this delegation, the signed batch runs on the stand-in's own signature
  for: [what, notes]
- id: other-key-fails
  call: '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706'
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041026392ed8c8436f3a700b1f03983eb3476f08b0ce5ccb7c42ad14487af88de8d37bd087b5ce9d116fe597983b11293df093ca2010ca10b0c2c9f54c324d4d90b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef01005de38723ab5b9d4cb06fb74ab86d60884f9f563d'
  reverts_with: 'Invalid signature'
  says: the same call signed by another key is refused
  for: [what, notes]
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified source](https://etherscan.io/address/0xad9cca330a131cd3bf3886db21d734ec60ab3076#code) of the same code runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0xad9cca330a131cd3bf3886db21d734ec60ab3076#code) runs only when the account calls itself; no owner or stored key stands beside the own key.
- The [account](https://etherscan.io/address/0x81803038bdbc933171d2589dacc1a612e6a83dd8) delegates to this logic, has nonce 1 and holds no ETH and 202 USDC.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to BatchCallAndSponsor. execute(calls, signature) recovers the signer with ECDSA and requires it to equal address(this); execute(calls) requires msg.sender == address(this). The logic keeps no stored key, owner or ERC-1271 reply. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither path can run.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0x5de38723ab5b9d4cb06fb74ab86d60884f9f563d; the delegate's runtime code is 1,954 bytes and its hash (checks hash, twinhash) equals that of the related card's delegate 0xad9cca330a131cd3bf3886db21d734ec60ab3076. The account holds no ETH and 202 USDC and has nonce 1.
- The code reading is the carded twin's (batchcallandsponsor-015a7fac-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (batchcallandsponsor-015a7fac-7702-own-key-only).
- 2026-12-26: confirmed by a reader who is not the finder: every check re-run at the block, and the signed batch run on a stand-in account. The delegate's own address has no exact source match, so the card names the verified source of the same code.

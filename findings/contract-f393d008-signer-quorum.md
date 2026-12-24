---
id: contract-f393d008-signer-quorum
format: 2
title: "ETH bridge vault pays withdrawals on two of three forgeable oracle keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys withdraw the vault's ETH; an upgrade signed by its large oracle can change the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf393d008077c97f2632fa04a910969ac58f88e3c"
  name:
  project:
  label:
  code: "decompiled"
  code_url: "code/0x34fa5845d4c3a3555e014f7c3c9c9cb8890ac6cff2ea10ae338520b0d9eaec5b.sol"
  proxy_of: "0x6191d13860d792487bbd89e63e4c877dbb56d397"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3435359df1d8c126ea1b68bb51e958fdf43f8272"
value:
  usd: 208212
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault to check post-quantum oracle signatures on withdrawals and on upgrades."
evidence_level: executed
checks:
- id: "tx"
  tx: "0xbf1acd042db24beb517c25f06e19611195a609a905ce6bad83477f58257763b3"
  to: "0xf393d008077c97f2632fa04a910969ac58f88e3c"
  ok: true
  says: "the withdrawal was sent to this vault and succeeded"
  for:
  - evidence-2
- id: "rec"
  bytecode: "0x6191d13860d792487bbd89e63e4c877dbb56d397"
  has: "5b60006001878787876040516000815260200160405260405161209f949392919061315b565b6020604051602081039080840390855afa"
  says: "the signature routine is a STATICCALL to address 1 given all remaining gas"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "size"
  call: "0xf393d008077c97f2632fa04a910969ac58f88e3c"
  fn: "getOracleSize()(uint256)"
  is: 3
  says: "the vault stores three oracle keys"
  for:
  - what
  - evidence-1
- id: "or0"
  call: "0xf393d008077c97f2632fa04a910969ac58f88e3c"
  fn: "oracles(uint256)(address)"
  args: [0]
  is: "0xE3Be9De4f2e10c0bc863A4A44977226Ed6fFB2A8"
  says: "oracle 0 is 0xe3be9de4f2e10c0bc863a4a44977226ed6ffb2a8"
  for:
  - what
- id: "or1"
  call: "0xf393d008077c97f2632fa04a910969ac58f88e3c"
  fn: "oracles(uint256)(address)"
  args: [1]
  is: "0xEbB5eD123c4C2fB273c4c6dD222091847c136815"
  says: "oracle 1 is 0xebb5ed123c4c2fb273c4c6dd222091847c136815"
  for:
  - what
- id: "or2"
  call: "0xf393d008077c97f2632fa04a910969ac58f88e3c"
  fn: "oracles(uint256)(address)"
  args: [2]
  is: "0x4A5e3CD9098A050a140248d789d8F0e3Ce06b5E4"
  says: "oracle 2 is 0x4a5e3cd9098a050a140248d789d8f0e3ce06b5e4"
  for:
  - what
- id: "two-01"
  call: "0xf393d008077c97f2632fa04a910969ac58f88e3c"
  data: "0x465c4d15000000000000000000000000000000000000000000000000000000000000005000000000000000000000000008fdcc28728ec79353919f7b8c4182b0d1acf7e0000000000000000000000000000000000000000000000000012a21284af8c000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000082cdb4397edca107de87f3c472f6f30429114985318accc8323c4c83daa3ae9f2e39acba8ef2edd3f20a5506c074630c2ecc1ba4c218401ddf6d037e72b48f74c11cd4b8b69762e0a6fee9ec4941d2da9e2d5987026ad32b481e70485adf1d206d1a670a64996ea48af9efe04ddb7713094c658c8a95c7611bf661123b39890bcc201c000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000002"
  reverts_with: "Withdrawal already processed"
  says: "withdrawal 80 re-sent with only oracles 0 and 1 signing passes the signature checks and stops only as already processed"
  for:
  - what
  - evidence-1
  - justification
- id: "two-12"
  call: "0xf393d008077c97f2632fa04a910969ac58f88e3c"
  data: "0x465c4d15000000000000000000000000000000000000000000000000000000000000005000000000000000000000000008fdcc28728ec79353919f7b8c4182b0d1acf7e0000000000000000000000000000000000000000000000000012a21284af8c000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000082d4b8b69762e0a6fee9ec4941d2da9e2d5987026ad32b481e70485adf1d206d1a670a64996ea48af9efe04ddb7713094c658c8a95c7611bf661123b39890bcc201c6e4cad41e06bf21e3755261da025a3f7a93f7dfe5e308d8e7968bdcc5b68b8502ed54e8790e3a1eb7a6af685091557d4f1522dee7fc38b28e026540fce6a69981b000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000002"
  reverts_with: "Withdrawal already processed"
  says: "the same with only oracles 1 and 2 signing"
  for:
  - what
  - evidence-1
  - justification
- id: "one-0"
  call: "0xf393d008077c97f2632fa04a910969ac58f88e3c"
  data: "0x465c4d15000000000000000000000000000000000000000000000000000000000000005000000000000000000000000008fdcc28728ec79353919f7b8c4182b0d1acf7e0000000000000000000000000000000000000000000000000012a21284af8c000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041cdb4397edca107de87f3c472f6f30429114985318accc8323c4c83daa3ae9f2e39acba8ef2edd3f20a5506c074630c2ecc1ba4c218401ddf6d037e72b48f74c11c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000002"
  reverts_with: "Not enough signatures"
  says: "with oracle 0's signature alone it reverts 'Not enough signatures'"
  for:
  - what
  - evidence-1
- id: "one-2"
  call: "0xf393d008077c97f2632fa04a910969ac58f88e3c"
  data: "0x465c4d15000000000000000000000000000000000000000000000000000000000000005000000000000000000000000008fdcc28728ec79353919f7b8c4182b0d1acf7e0000000000000000000000000000000000000000000000000012a21284af8c000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000416e4cad41e06bf21e3755261da025a3f7a93f7dfe5e308d8e7968bdcc5b68b8502ed54e8790e3a1eb7a6af685091557d4f1522dee7fc38b28e026540fce6a69981b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000002"
  reverts_with: "Not enough signatures"
  says: "with oracle 2's signature alone it reverts 'Not enough signatures'"
  for:
  - what
  - evidence-1
- id: "quorum"
  bytecode: "0x6191d13860d792487bbd89e63e4c877dbb56d397"
  has: "5b60016002600580549050610d4491906137da565b610d4e9190613746565b841015610d9057"
  says: "the count of valid signatures is compared with the oracle array's length divided by two, plus one"
  for:
  - what
  - evidence-1
- id: "slot-match"
  bytecode: "0x6191d13860d792487bbd89e63e4c877dbb56d397"
  has: "5b73ffffffffffffffffffffffffffffffffffffffff1660058563ffffffff1681548110610c6a57610c69613bbc565b5b9060005260206000200160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614610ceb57"
  says: "each recovered address must equal the oracle at its bitmask position"
  for:
  - evidence-1
- id: "lo"
  call: "0xf393d008077c97f2632fa04a910969ac58f88e3c"
  fn: "largeOracle()(address)"
  is: "0x3435359Df1D8C126ea1b68BB51E958fdf43F8272"
  says: "the large oracle is 0x3435359df1d8c126ea1b68bb51e958fdf43f8272"
  for:
  - justification
  - admin
- id: "lo-verify"
  bytecode: "0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d"
  has: "5b73ffffffffffffffffffffffffffffffffffffffff16600360008767ffffffffffffffff1667ffffffffffffffff16815260200190815260200160002060020160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff161490"
  says: "the large oracle's update check compares the recovered address with the key stored for the given nonce (slot 3 map, field 2)"
  for:
  - justification
  - notes
- id: "lo-key"
  call: "0x3435359df1d8c126ea1b68bb51e958fdf43f8272"
  data: "0xd4eec37f0000000000000000000000000000000000000000000000000000000000000025"
  is: "0x0000000000000000000000000000000000000000000000000000000000000025ea07c6162e278d7ceb342b15212dc4f38bd8612bc28bab30e3881e90244d9b9e000000000000000000000000cb444a1892721d9aa7a075c92a67051134033ccd"
  says: "the large oracle's record for nonce 37 holds key 0xcb444a1892721d9aa7a075c92a67051134033ccd"
  for:
  - notes
- id: "up-sel"
  selector: "0x6191d13860d792487bbd89e63e4c877dbb56d397"
  fn: "upgradeTo(bytes,address)"
  says: "the code has upgradeTo(bytes,address)"
  for:
  - upgradeable
  - justification
  - action
- id: "up-lo"
  bytecode: "0x6191d13860d792487bbd89e63e4c877dbb56d397"
  has: "611420611a2d565b73ffffffffffffffffffffffffffffffffffffffff1663a7c5b111"
  says: "the upgrade path asks the large oracle through 0xa7c5b111"
  for:
  - upgradeable
  - justification
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xf393d008077c97f2632fa04a910969ac58f88e3c"]
  is: "133524417499510539928"
  says: "the vault holds 133.52 ETH"
  for:
  - what
  - evidence-3
  - whose
- id: "dep-sel"
  selector: "0x6191d13860d792487bbd89e63e4c877dbb56d397"
  fn: "deposit(bytes21)"
  says: "the code has deposit(bytes21)"
  for:
  - what
  - whose
- id: "impl-slot"
  storage: "0xf393d008077c97f2632fa04a910969ac58f88e3c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000006191d13860d792487bbd89e63e4c877dbb56d397"
  says: "the vault's EIP-1967 slot holds 0x6191d13860d792487bbd89e63e4c877dbb56d397"
  for:
  - proxy_of
  - upgradeable
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: two of three oracle signatures pass and one is refused on a re-sent real withdrawal, and upgradeTo(bytes,address) asks the large oracle's ECDSA key"
  claims: "c2d6e3c09372554359afdcaa7807906650607e458461890584c3ef7f6dc6ddd8"
related:
- contract-f393d008-rotate-signer-before-migrating
---

## What happens

This vault holds ETH users deposited for another chain. A withdrawal pays once two of its three stored oracle keys sign it with ECDSA. A quantum attacker who derives two of those keys can sign withdrawals of the ETH to any address.

## Evidence

- [The code](https://etherscan.io/address/0x6191d13860d792487bbd89e63e4c877dbb56d397#code) recovers each signature and compares it with the oracle at that position; one signature alone is refused, two pass.
- [A withdrawal](https://etherscan.io/tx/0xbf1acd042db24beb517c25f06e19611195a609a905ce6bad83477f58257763b3) on oracle signatures succeeded.
- The vault holds [133.52 ETH](https://etherscan.io/address/0xf393d008077c97f2632fa04a910969ac58f88e3c).

## Reviewer notes

### Mechanism

Unverified UUPS proxy, read from bytecode. withdraw (0x465c4d15) checks its limits, hashes the withdrawal, recovers the signatures in its bitmask and needs oracles.length / 2 + 1 (two of three). The oracles are set with 0x2333ad8b and the code with upgradeTo(bytes,address), both on a signature the large oracle 0x3435359d checks, also ECDSA (one key). Past epochs pay by proof. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,115 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x6191d13860d792487bbd89e63e4c877dbb56d397
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0xf393d008077c97f2632fa04a910969ac58f88e3c: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0x6191d13860d792487bbd89e63e4c877dbb56d397: not verified
- value at block 26,700,000: 133.52 ETH + 1 priced token = $208,212
- Ruled out: a third signature being needed: re-sent with two of three, a real withdrawal passes the signature checks.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: an upgrade on the large oracle's signature).

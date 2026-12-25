---
id: contract-bba3c74a-signer-quorum
format: 2
title: "Bridge vault releases ETH and tokens on two of three forgeable custodian keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys release the vault's holdings; its multisig and custodians can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  name:
  project:
  label:
  code: "decompiled"
  code_url: "code/0xfc0d3b94ac5a78e25520bf24ee18d5276535cbc656ce034bc3196630c777ab13.sol"
  proxy_of: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 147138
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault to check post-quantum custodian signatures on releases."
evidence_level: executed
checks:
- id: "rec"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "60018682858560405160008152602001604052604051611f359493929190612fd9565b6020604051602081039080840390855afa15"
  says: "each signature is recovered by a STATICCALL to address 1 given all remaining gas"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "sig65"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "5b60008151604114611ef357600080fd"
  says: "each signature must be 65 bytes"
  for:
  - evidence-1
- id: "hot"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "600060058281548110611ad257fe5b60009182526020822001546001600160a01b0316"
  says: "the verifier reads the custodians array in slot 5"
  for:
  - what
  - evidence-1
- id: "eq"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "6001600160a01b0316826001600160a01b03161415611b2957836001019350"
  says: "a custodian counts when a recovered address equals it"
  for:
  - what
  - evidence-1
- id: "thr"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "5b60055460028102600381066119f357600390046119fb565b60039004600101"
  says: "the threshold is two thirds of the custodian count (rounded up past it when not exact)"
  for:
  - what
  - evidence-1
  - justification
- id: "relverify"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "208260006119db56"
  says: "the release hash is checked against the hot custodian set (flag 0)"
  for:
  - what
  - evidence-1
- id: "upverify"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "208260016119db56"
  says: "the upgrade hash is checked against the cold custodian set (flag 1)"
  for:
  - notes
- id: "up"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "5b6110ac611992565b6110b46119b756"
  says: "upgradeImpl first requires a WhitelistAdmin caller and a paused contract"
  for:
  - upgradeable
  - justification
  - action
- id: "impl-slot"
  storage: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000008913361f10a407b71cc8d0658aca7a65e355ab83"
  says: "the proxy runs 0x8913361f"
  for:
  - proxy_of
  - upgradeable
- id: "cust0"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  fn: "custodians(uint256)(address)"
  args: ["0"]
  is: "0x2b8b7e490b5316be27cc3326546d2487dc0d668c"
  says: "custodian 0"
  for:
  - what
- id: "cust1"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  fn: "custodians(uint256)(address)"
  args: ["1"]
  is: "0xbfda208020f44091c5a45892088994079c2ae89b"
  says: "custodian 1"
  for:
  - what
- id: "cust2"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  fn: "custodians(uint256)(address)"
  args: ["2"]
  is: "0x0964b0ad7f28773d3c55dc8bef023148d92da6c0"
  says: "custodian 2"
  for:
  - what
- id: "cust3"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  fn: "custodians(uint256)(address)"
  args: ["3"]
  reverts: true
  says: "there are 3 custodians"
  for:
  - what
- id: "admin-ms"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  fn: "isWhitelistAdmin(address)(bool)"
  args: ["0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02"]
  is: "true"
  says: "the multisig 0xbd41b709 holds the WhitelistAdmin role"
  for:
  - evidence-3
  - justification
- id: "ms-owners"
  call: "0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02"
  fn: "getOwners()(address[])"
  is: ["0xaed159dbd34f054d923beb57c936e1e62831542b", "0xa9a98a59c0e2693e889aed4790a250ade65eab28", "0x019e507097fa56ec2e32a30805053f1fa295025e"]
  says: "the multisig has three owners"
  for:
  - evidence-3
- id: "ms-required"
  call: "0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02"
  fn: "required()(uint256)"
  is: "2"
  says: "two of them must confirm"
  for:
  - evidence-3
  - justification
- id: "cm-ok"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  data: "0x0c660be4000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000030000000000000000000000002b8b7e490b5316be27cc3326546d2487dc0d668c000000000000000000000000bfda208020f44091c5a45892088994079c2ae89b0000000000000000000000000964b0ad7f28773d3c55dc8bef023148d92da6c0000000000000000000000000000000000000000000000000000000000000000300000000000000000000000094ecf11807e6286b12c518440a9e26751a5093e900000000000000000000000070234b0a950472b199b1326d7f04071dbd37f150000000000000000000000000a6cecc5cc10cb56dc1ac2b77c995025dc5c89d19"
  from: "0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02"
  is: "0x"
  says: "changeMember succeeds from the WhitelistAdmin multisig"
  for:
  - evidence-3
- id: "cm-other"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  data: "0x0c660be4000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000030000000000000000000000002b8b7e490b5316be27cc3326546d2487dc0d668c000000000000000000000000bfda208020f44091c5a45892088994079c2ae89b0000000000000000000000000964b0ad7f28773d3c55dc8bef023148d92da6c0000000000000000000000000000000000000000000000000000000000000000300000000000000000000000094ecf11807e6286b12c518440a9e26751a5093e900000000000000000000000070234b0a950472b199b1326d7f04071dbd37f150000000000000000000000000a6cecc5cc10cb56dc1ac2b77c995025dc5c89d19"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "caller does not have the WhitelistAdmin role"
  says: "changeMember reverts from another account"
  for:
  - evidence-3
- id: "tx-release"
  tx: "0xa5a63019287f842926fcf814d7163dee49f1894afe11e640b9079e7c7a14bc37"
  to: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  ok: true
  says: "a real release sent to this vault succeeded"
  for:
  - evidence-2
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xbba3c74a006f199193645e35a936b75b605cb2bc"]
  is: "3012000000000000000"
  says: "the vault holds 3.012 ETH"
  for:
  - what
  - notes
- id: "not-paused"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  fn: "paused()(bool)"
  is: false
  says: "the vault is not paused at the block, so releases run"
  for:
  - notes
- id: "cold-count"
  storage: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000006"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: "the cold custodian set that signs upgrades has three members"
  for:
  - notes
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the release verifier recovers 65-byte signatures at address 1 against slot 5's custodians with a two-of-three threshold, a real release passed, and the multisig gates changeMember"
  claims: "97ebc402e6845842ad8510222436a29bd83616632e100efa9a06198b72057c3f"
related:
- contract-bba3c74a-rotate-signer-before-migrating
---

## What happens

This bridge vault holds ETH and tokens. It releases them when two of its three stored custodian keys sign with ECDSA. A quantum attacker who derives two of those keys can sign releases of everything the vault holds to any address.

## Evidence

- [The code](https://etherscan.io/address/0x8913361f10a407b71cc8d0658aca7a65e355ab83#code) recovers each signature with ecrecover and needs matches with two thirds of the stored custodians.
- [A real release](https://etherscan.io/tx/0xa5a63019287f842926fcf814d7163dee49f1894afe11e640b9079e7c7a14bc37) succeeded on custodian signatures.
- The custodians can be replaced by a [2-of-3 multisig](https://etherscan.io/address/0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02), but still sign with ECDSA.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. The release function (0x11eaf601) requires not paused (it is not, at the block) and an unused id, hashes the release and calls the verifier, which wants 65-byte signatures, recovers each by STATICCALL to address 1 and counts those equal to a custodian in slot 5; the threshold for three custodians is two. changeMember rewrites the custodians and upgradeImpl the code; both need the WhitelistAdmin, a 2-of-3 multisig, and upgradeImpl a paused contract and the cold custodians' signatures (three are set). Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 4,215 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x8913361f10a407b71cc8d0658aca7a65e355ab83
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify and Etherscan for 0xbba3c74a006f199193645e35a936b75b605cb2bc: not verified
- Sourcify and Etherscan for 0x8913361f10a407b71cc8d0658aca7a65e355ab83: not verified
- value at block 26,700,000: 3.01 ETH + 13 priced tokens = $147,138
- Ruled out: a contract signer: no isValidSignature selector.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: an upgrade, or new custodians that release the funds to a new vault).

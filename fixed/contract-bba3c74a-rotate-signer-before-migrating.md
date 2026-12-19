---
id: contract-bba3c74a-rotate-signer-before-migrating
format: 2
title: Custodian keys of this bridge vault must be replaced before they take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if custodians' accounts take real code; the WhitelistAdmin multisig can replace the custodian
  set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbba3c74a006f199193645e35a936b75b605cb2bc'
  code: decompiled
  code_url: code/0xfc0d3b94ac5a78e25520bf24ee18d5276535cbc656ce034bc3196630c777ab13.sol
  proxy_of: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  copies: 2
  family: d81eb18d2628842bf1ab672228674b7e
  upgradeable: 'yes'
value:
  usd: 184911
  whose: users
  basis: held
activity:
  txs_90d: 118
impact: liveness
action: Replace a custodian with changeMember from the WhitelistAdmin multisig before that custodian's account moves
  to real code.
evidence_level: executed
checks:
- id: rec
  bytecode: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  has: 60018682858560405160008152602001604052604051611f359493929190612fd9565b6020604051602081039080840390855afa15
  says: each signature is recovered by a STATICCALL to address 1 given all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: sig65
  bytecode: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  has: 5b60008151604114611ef357600080fd
  says: each signature must be 65 bytes
  for:
  - evidence-1
  - what
- id: hot
  bytecode: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  has: 600060058281548110611ad257fe5b60009182526020822001546001600160a01b0316
  says: the verifier reads the custodians array in slot 5
  for:
  - evidence-1
  - what
- id: eq
  bytecode: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  has: 6001600160a01b0316826001600160a01b03161415611b2957836001019350
  says: a custodian counts when a recovered address equals it
  for:
  - evidence-1
  - justification
  - what
- id: thr
  bytecode: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  has: 5b60055460028102600381066119f357600390046119fb565b60039004600101
  says: the threshold is two thirds of the custodian count (rounded up past it when not exact)
  for:
  - what
- id: insuf
  bytecode: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  has: 5b83811015611be65760405162461bcd60e51b81526004016107b39061315856
  says: fewer matches than the threshold revert
  for:
  - what
- id: relverify
  bytecode: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  has: 208260006119db56
  says: the release hash is checked against the hot custodian set (flag 0)
  for:
  - what
- id: upverify
  bytecode: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  has: 208260016119db56
  says: the upgrade hash is checked against the cold custodian set (flag 1)
  for:
  - upgradeable
- id: up
  bytecode: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  has: 5b6110ac611992565b6110b46119b756
  says: upgradeImpl first requires a WhitelistAdmin caller and a paused contract
  for:
  - upgradeable
- id: cm
  bytecode: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  has: 5b610ae6611992565b8151610af990600590602085019061202c565b508051610b0d90600690602084019061202c565b50505056
  says: changeMember requires a WhitelistAdmin caller and rewrites slots 5 and 6 with the given arrays
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: impl-slot
  storage: '0xbba3c74a006f199193645e35a936b75b605cb2bc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008913361f10a407b71cc8d0658aca7a65e355ab83'
  says: the proxy runs 0x8913361f
  for:
  - upgradeable
- id: cust0
  call: '0xbba3c74a006f199193645e35a936b75b605cb2bc'
  fn: custodians(uint256)(address)
  args:
  - '0'
  is: '0x2b8b7e490b5316be27cc3326546d2487dc0d668c'
  says: custodian 0
  for:
  - what
- id: cust1
  call: '0xbba3c74a006f199193645e35a936b75b605cb2bc'
  fn: custodians(uint256)(address)
  args:
  - '1'
  is: '0xbfda208020f44091c5a45892088994079c2ae89b'
  says: custodian 1
  for:
  - what
- id: cust2
  call: '0xbba3c74a006f199193645e35a936b75b605cb2bc'
  fn: custodians(uint256)(address)
  args:
  - '2'
  is: '0x0964b0ad7f28773d3c55dc8bef023148d92da6c0'
  says: custodian 2
  for:
  - what
- id: cust3
  call: '0xbba3c74a006f199193645e35a936b75b605cb2bc'
  fn: custodians(uint256)(address)
  args:
  - '3'
  reverts: true
  says: there are 3 custodians
  for:
  - what
- id: admin-ms
  call: '0xbba3c74a006f199193645e35a936b75b605cb2bc'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  is: 'true'
  says: the multisig 0xbd41b709 holds the WhitelistAdmin role
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
  - what
- id: ms-owners
  call: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  fn: getOwners()(address[])
  is:
  - '0xaed159dbd34f054d923beb57c936e1e62831542b'
  - '0xa9a98a59c0e2693e889aed4790a250ade65eab28'
  - '0x019e507097fa56ec2e32a30805053f1fa295025e'
  says: the multisig has three owners
  for:
  - action
  - evidence-3
- id: ms-required
  call: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  fn: required()(uint256)
  is: '2'
  says: two of them must confirm
  for:
  - action
  - evidence-3
- id: cm-ok
  call: '0xbba3c74a006f199193645e35a936b75b605cb2bc'
  data: '0x0c660be4000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000030000000000000000000000002b8b7e490b5316be27cc3326546d2487dc0d668c000000000000000000000000bfda208020f44091c5a45892088994079c2ae89b0000000000000000000000000964b0ad7f28773d3c55dc8bef023148d92da6c0000000000000000000000000000000000000000000000000000000000000000300000000000000000000000094ecf11807e6286b12c518440a9e26751a5093e900000000000000000000000070234b0a950472b199b1326d7f04071dbd37f150000000000000000000000000a6cecc5cc10cb56dc1ac2b77c995025dc5c89d19'
  from: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  is: 0x
  says: changeMember succeeds from the WhitelistAdmin multisig
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cm-other
  call: '0xbba3c74a006f199193645e35a936b75b605cb2bc'
  data: '0x0c660be4000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000030000000000000000000000002b8b7e490b5316be27cc3326546d2487dc0d668c000000000000000000000000bfda208020f44091c5a45892088994079c2ae89b0000000000000000000000000964b0ad7f28773d3c55dc8bef023148d92da6c0000000000000000000000000000000000000000000000000000000000000000300000000000000000000000094ecf11807e6286b12c518440a9e26751a5093e900000000000000000000000070234b0a950472b199b1326d7f04071dbd37f150000000000000000000000000a6cecc5cc10cb56dc1ac2b77c995025dc5c89d19'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: caller does not have the WhitelistAdmin role
  says: changeMember reverts from another account
  for:
  - action
  - evidence-3
- id: replay-8151
  replay: '0xa5a63019287f842926fcf814d7163dee49f1894afe11e640b9079e7c7a14bc37'
  run: eip8151
  ok: true
  says: the release succeeds under EIP-8151 with no account changed
  for:
  - evidence-2
  - justification
  - what
- id: replay-code
  replay: '0xa5a63019287f842926fcf814d7163dee49f1894afe11e640b9079e7c7a14bc37'
  run: eip8151_signer_code
  ok: false
  says: the release reverts with real code at custodian 0x2b8b7e49
  for:
  - evidence-2
  - justification
  - what
- id: replay-deleg
  replay: '0xa5a63019287f842926fcf814d7163dee49f1894afe11e640b9079e7c7a14bc37'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that custodian it still succeeds
  for:
  - evidence-2
  - what
- id: tx-release
  tx: '0xa5a63019287f842926fcf814d7163dee49f1894afe11e640b9079e7c7a14bc37'
  to: '0xbba3c74a006f199193645e35a936b75b605cb2bc'
  ok: true
  says: a real release sent to this vault succeeded
  for:
  - evidence-2
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbba3c74a006f199193645e35a936b75b605cb2bc'
  is: '10000000000000000000'
  says: the vault holds 10 ETH
  for:
  - whose
- id: impl-cust
  storage: '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the implementation itself has no custodians
  for:
  - notes
- id: impl-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8913361f10a407b71cc8d0658aca7a65e355ab83'
  is: '0'
  says: the implementation holds no ETH
  for:
  - notes
- id: sib-slot
  storage: '0x56b0b3ccef059a6f19ee8ae2ba5a1575ea5efd6a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f47a86dd0b1f68d4765bf0e144c1fa3946aa8238'
  says: the sibling proxy runs another implementation
  for:
  - notes
- id: sib-code
  code: '0xf47a86dd0b1f68d4765bf0e144c1fa3946aa8238'
  bytes: 7626
  says: that implementation is 7,626 bytes, not this 13,091-byte code
  is: contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bba3c74a, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bridge vault proxy (impl 0x8913...ab83; replay-backed). Releases (0x11eaf601) need
    ecrecover signatures from 2 of the 3 hot custodians in slot 5 (no code); no ERC-1271. The replay passes under
    EIP-8151, reverts with code at custodian 0x2b8b...668c, passes with a 7702 delegation. changeMember (WhitelistAdmin:
    live 2-of-3 MultiSigWallet 0xbd41...8f02, simulated) rewrites the custodians; pending releases can be re-signed
    without migrating, so a PQ-17 notice per the bridge ruling, not PQ-15. Re-rated LOW -> INFORMATIONAL PQ-17,
    liveness; holds 10 ETH and 3,145.38 COMP of bridge users. The family''s other address is the unused implementation.
    Refuter agreed; noted the cold set (slot 6) also signs upgrades by ECDSA, which the card omits.'
related: []
---

## What happens

This bridge vault releases ETH and tokens when 2 of its 3 stored custodian keys sign the release with ECDSA. A custodian whose account takes real code stops counting, so its pending releases need re-signing; the WhitelistAdmin multisig can replace the custodians.

## Evidence

- [Runtime code](https://etherscan.io/address/0x8913361f10a407b71cc8d0658aca7a65e355ab83#code) recovers each 65-byte signature by ecrecover and counts matches with the stored custodians; no ERC-1271.
- [A real release](https://etherscan.io/tx/0xa5a63019287f842926fcf814d7163dee49f1894afe11e640b9079e7c7a14bc37) passes replayed under EIP-8151 and reverts with real code at a custodian that signed it.
- [The WhitelistAdmin](https://etherscan.io/address/0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02) is a 2-of-3 multisig; changeMember succeeds from it and reverts from other accounts.

## Reviewer notes

### Mechanism

Unverified; read from bytecode (proxy 0xbba3c74a, EIP-1967 slot pointing at 0x8913361f), decompiler as a lead. 0x11eaf601(token, to, amount, ..., txid string, bytes[] sigs) is non-reentrant, requires not paused and an unused txid ('finished burn operation'), hashes the release with address(this) and chainid, then calls the verifier with flag 0 (pc 0x86f). The verifier (0x19db) sets the threshold from custodians.length in slot 5 (2n/3, plus 1 if 2n is not a multiple of 3: 2 for 3 custodians), requires 65-byte signatures (0x1ee3), recovers each by STATICCALL to address 1 with all gas (0x1f46), counts each custodian matched by a recovered address and reverts 'insufficient signatures' below the threshold. No caller check stands before it. changeMember(address[],address[]) (0xade) is onlyWhitelistAdmin and rewrites custodians (slot 5) and custodians_cold (slot 6) with no signature. upgradeImpl(bytes[]) needs a WhitelistAdmin caller, the contract paused, and the cold set's signatures (flag 1, slot 6) over impl_proposal and admin_nonce. WhitelistAdmin today: the 2-of-3 multisig 0xbd41b709 (added at block 23,945,660; earlier holders 0x7808501d, 0x6f66cd26 and 0xaed159db renounced and read false). The replay of a release with code at custodian 0x2b8b7e49 reverts; with a delegation it passes.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 route: neither the implementation nor the proxy holds 0x1626ba7e or 0x20c13b0b.
- Ruled out: A rated signature-rechecked finding: releases are signed after a burn on the other chain, and the custodians or the WhitelistAdmin multisig can re-sign or replace signers without migrating, so a migration notice applies.
- Ruled out: A signed shortcut: the release needs custodian signatures whoever sends it; no direct release by a custodian exists (0x0ad3aa19, custodian-only, moves funds to the cold wallet, not to users).
- Ruled out: A dead admin: isWhitelistAdmin is true for the multisig 0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02, a 2-of-3 wallet with verified source; changeMember from it succeeds in a call.
- Ruled out: A fixed gas amount: the recovery STATICCALL forwards all gas; the replay under EIP-8151 alone succeeds.
- Ruled out: The old LOW rating: a custodian must move its own account to real code first, so this is a migration notice.
- Ruled out: The family's second address: the dossier names none; the implementation 0x8913361f10a407b71cc8d0658aca7a65e355ab83 runs this code itself with no custodians (slot 5 is 0) and 0 ETH, so it is not in use alone. The other Conflux-deployed proxy 0x56b0b3ccef059a6f19ee8ae2ba5a1575ea5efd6a runs different code (0xf47a86dd...8238), not this family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

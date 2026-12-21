---
id: smartwalletprod-dc9d3ea3-rotate-signer-before-migrating
format: 2
title: Smart wallet's signed orders stop if its admin's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the admin moves its account to real code, and it can add a new admin key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc9d3ea3fd4fe35490bd4025f135efffadb53279'
  name: SmartWalletProd
  code: verified
  code_url: https://etherscan.io/address/0x21efdb76bdef229daa1cce208c6dce25a349f01c#code
  proxy_of: '0x21efdb76bdef229daa1cce208c6dce25a349f01c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf7f787e72167f6b69a95e5d9627b788166fcae26'
value:
  usd: 26
  basis: held
activity: {}
impact: liveness
action: Add a new admin key with addWhitelistAdmin before the admin account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x21efdb76bdef229daa1cce208c6dce25a349f01c'
  file: SmartWalletProd.sol
  line: 170
  has: return ecrecover(hash, v, r, s);
  says: the recovery library ends in a plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x21efdb76bdef229daa1cce208c6dce25a349f01c'
  file: SmartWalletProd.sol
  line: 376
  has: return OpenZeppelinUpgradesECDSA.recover(msgHash, _signature);
  says: the signed admin functions recover their signer with the ECDSA library
  for:
  - evidence-1
  - what
- id: admincheck
  source: '0x21efdb76bdef229daa1cce208c6dce25a349f01c'
  file: SmartWalletProd.sol
  lines:
  - 359
  - 364
  has: require(isWhitelistAdmin(signer), "signer is not an admin");
  says: addSignedWhitelistAdmin requires the recovered signer to be an admin
  for:
  - evidence-1
  - justification
  - what
- id: issue
  source: '0x21efdb76bdef229daa1cce208c6dce25a349f01c'
  file: SmartWalletProd.sol
  line: 4532
  has: return OpenZeppelinUpgradesECDSA.recover(msgHash, _signature);
  says: the issue order's signer is recovered with the ECDSA library
  for:
  - what
- id: issuecheck
  source: '0x21efdb76bdef229daa1cce208c6dce25a349f01c'
  file: SmartWalletProd.sol
  lines:
  - 4538
  - 4556
  has: require(isWhitelistAdmin(signer), "signer is not an admin");
  says: issueRebalancingSetFromERC20 runs only on an admin's signature
  for:
  - evidence-1
  - what
- id: redeem
  source: '0x21efdb76bdef229daa1cce208c6dce25a349f01c'
  file: SmartWalletProd.sol
  line: 4645
  has: return OpenZeppelinUpgradesECDSA.recover(msgHash, _signature);
  says: the redeem order's signer is recovered with the ECDSA library
  for:
  - what
- id: redeemcheck
  source: '0x21efdb76bdef229daa1cce208c6dce25a349f01c'
  file: SmartWalletProd.sol
  lines:
  - 4648
  - 4667
  has: require(isWhitelistAdmin(signer), "signer is not an admin");
  says: redeemRebalancingSetIntoERC20 runs only on an admin's signature
  for:
  - evidence-1
  - what
- id: addadmin
  source: '0x21efdb76bdef229daa1cce208c6dce25a349f01c'
  file: SmartWalletProd.sol
  line: 289
  has: function addWhitelistAdmin(address account) public onlyWhitelistAdmin {
  says: an admin adds another admin key by a direct call
  for:
  - action
  - justification
  - what
- id: withdraw
  source: '0x21efdb76bdef229daa1cce208c6dce25a349f01c'
  file: SmartWalletProd.sol
  lines:
  - 4506
  - 4510
  has: onlyWhitelistAdmin
  says: withdrawAll is a direct call open to an admin
  for:
  - what
- id: withdrawto
  source: '0x21efdb76bdef229daa1cce208c6dce25a349f01c'
  file: SmartWalletProd.sol
  lines:
  - 4511
  - 4516
  has: msg.sender,
  says: withdrawAll sends each token balance to the calling admin
  for:
  - what
- id: isadmin
  call: '0xdc9d3ea3fd4fe35490bd4025f135efffadb53279'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0xcc9151e6004fed31e35c8c9ef4e1571ef07eff26'
  is: true
  says: 0xcc9151e6 is an admin of this wallet at the block
  for:
  - action
  - evidence-2
  - justification
- id: admincode
  code: '0xcc9151e6004fed31e35c8c9ef4e1571ef07eff26'
  is: empty
  says: the admin account has no code
  for:
  - evidence-2
- id: adminnonce
  nonce: '0xcc9151e6004fed31e35c8c9ef4e1571ef07eff26'
  is: 0
  says: the admin account has sent no transaction
  for:
  - evidence-2
- id: init
  storage: '0xdc9d3ea3fd4fe35490bd4025f135efffadb53279'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
- id: initlog
  logs: '0xdc9d3ea3fd4fe35490bd4025f135efffadb53279'
  topic: '0x22380c05984257a1cb900161c713dd71d39e74820f1aea43bd3f1bdd20961299'
  from: 10162587
  to: 10164586
  topics:
  - '0x000000000000000000000000cc9151e6004fed31e35c8c9ef4e1571ef07eff26'
  count: 1
  says: 0xcc9151e6 was added as admin at initialization
  for:
  - notes
- id: module1
  call: '0xf55186cc537e7067ea616f2aae007b4427a120c8'
  fn: validModules(address)(bool)
  args:
  - '0xd4240987d6f92b06c8b5068b1e4006a97c47392b'
  is: true
  says: the exchange issuance module the wallet calls is still registered in Set Core
  for:
  - notes
- id: module2
  call: '0xf55186cc537e7067ea616f2aae007b4427a120c8'
  fn: validModules(address)(bool)
  args:
  - '0xceda8318522d348f1d1aca48b24629b8fbf09020'
  is: true
  says: the issuance module the wallet calls is still registered in Set Core
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdc9d3ea3fd4fe35490bd4025f135efffadb53279'
  is: 26076667
  says: the wallet holds 26.08 USDC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-dc9d3ea3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SmartWalletProd proxy (copy of removed implementation 0x21efdb76): signed issue, redeem and admin
    adds recover with zos-lib OpenZeppelin 2.x ECDSA and require a wallet admin, no ERC-1271; an admin can add a
    new key with addWhitelistAdmin and withdraw directly. LOW to INFORMATIONAL migration notice (PQ-17); live. Refuter
    agrees; verify_card accepted. Not established: admins added after initialization.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: issue, redeem and signed admin adds recover with ecrecover and require a wallet admin, no ERC-1271 (ecdsa, recover, admincheck); addWhitelistAdmin and withdrawAll stay direct (addadmin, withdraw)"
  claims: "a9e4a01bb0c28d3317dae4ad3c87a2b55465709f7c67ddc50243cccc45d4c5d6"
related: []
---

## What happens

This smart wallet issues and redeems Set tokens, and adds admins, on an ECDSA signature from one of its admins. If that admin's account takes real code, these signed calls stop; the admin can still add a new key and withdraw tokens by direct calls.

## Evidence

- The [verified source](https://etherscan.io/address/0x21efdb76bdef229daa1cce208c6dce25a349f01c#code) recovers each signature with ecrecover and requires the signer to be a wallet admin.
- The [admin](https://etherscan.io/address/0xcc9151e6004fed31e35c8c9ef4e1571ef07eff26) holds the role at this block, has no code and has sent no transaction.

## Reviewer notes

### Mechanism

The proxy delegates to SmartWalletProd. addSignedWhitelisted, addSignedWhitelistAdmin (lines 352-377), issueRebalancingSetFromERC20 (4538-4556) and redeemRebalancingSetIntoERC20 (4648-4667) hash their arguments with the wallet's address, recover the signer with OpenZeppelinUpgradesECDSA.recover (a copy of OpenZeppelin 2.x ECDSA, line 170: plain ecrecover) and require isWhitelistAdmin(signer). There is no ERC-1271 or code-size branch. The admin set is a Roles mapping; addWhitelistAdmin (line 289, onlyWhitelistAdmin, msg.sender) adds a key by direct call, and withdrawAll (4506-4518, onlyWhitelistAdmin) sends whole token balances to the calling admin. Issue and redeem have no direct-call version. Admin 0xcc9151e6 was added at initialization (tx 0x2a7e28a9, block 10,162,587) and is still an admin at block 26,438,999; it is an EOA with nonce 0, presumed live. The Set modules the wallet calls are still registered in Core 0xf55186cc (validModules true), and nothing pauses the signed functions, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-first check: none; the recovery library is the zos-lib copy of OpenZeppelin 2.x ECDSA (ecrecover only), and the source has no isValidSignature (lines 132-171).
- Ruled out: PQ-19 (direct call beside the signed path): adding admins and withdrawing have direct onlyWhitelistAdmin versions, but issue and redeem do not, so the admin loses signed acts it cannot do directly; the comparison is with a stored role set that addWhitelistAdmin can extend, so PQ-17.
- Ruled out: Unused implementation: this is the proxy, initialized (slot 0 is 1) with its own admin and 26.08 USDC.
- Ruled out: Funds locked: withdrawAll by a direct call from an admin still moves the tokens, so the impact is liveness only.
- Ruled out: Other admins: only the initialization log was read (blocks 10,162,587 to 10,164,586); later admins added by addWhitelistAdmin would need a wider log read. The ProxyAdmin's owner 0x259f872a, the deployer 0x3c7d4151 and the factory 0x7e08a7b0 are not admins.
- Ruled out: Other proxy on this code, 0xeab5841a446da15f8314ded80cf91eb154b23b5e: its own row, not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

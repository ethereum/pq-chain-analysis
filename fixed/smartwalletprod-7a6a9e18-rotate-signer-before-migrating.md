---
id: smartwalletprod-7a6a9e18-rotate-signer-before-migrating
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
  address: '0x7a6a9e182342f544278301024238653f8e3c05fc'
  name: SmartWalletProd
  code: verified
  code_url: https://etherscan.io/address/0x4afb647def390eb3accd600cc91149711b51f5a0#code
  proxy_of: '0x4afb647def390eb3accd600cc91149711b51f5a0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf7f787e72167f6b69a95e5d9627b788166fcae26'
value:
  usd: 22
  whose: users
  basis: held
activity: {}
impact: liveness
action: Add a new admin key with addWhitelistAdmin before the admin account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4afb647def390eb3accd600cc91149711b51f5a0'
  file: SmartWalletProd.sol
  line: 170
  has: return ecrecover(hash, v, r, s);
  says: the recovery library ends in a plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x4afb647def390eb3accd600cc91149711b51f5a0'
  file: SmartWalletProd.sol
  line: 376
  has: return OpenZeppelinUpgradesECDSA.recover(msgHash, _signature);
  says: the signed admin functions recover their signer with the ECDSA library
  for:
  - evidence-1
  - what
- id: admincheck
  source: '0x4afb647def390eb3accd600cc91149711b51f5a0'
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
  source: '0x4afb647def390eb3accd600cc91149711b51f5a0'
  file: SmartWalletProd.sol
  line: 4626
  has: return OpenZeppelinUpgradesECDSA.recover(msgHash, _signature);
  says: the issue order's signer is recovered with the ECDSA library
  for:
  - what
- id: issuecheck
  source: '0x4afb647def390eb3accd600cc91149711b51f5a0'
  file: SmartWalletProd.sol
  lines:
  - 4632
  - 4649
  has: require(isWhitelistAdmin(signer), "signer is not an admin");
  says: issueRebalancingSetFromERC20 runs only on an admin's signature
  for:
  - evidence-1
  - what
- id: redeem
  source: '0x4afb647def390eb3accd600cc91149711b51f5a0'
  file: SmartWalletProd.sol
  line: 4748
  has: return OpenZeppelinUpgradesECDSA.recover(msgHash, _signature);
  says: the redeem order's signer is recovered with the ECDSA library
  for:
  - what
- id: redeemcheck
  source: '0x4afb647def390eb3accd600cc91149711b51f5a0'
  file: SmartWalletProd.sol
  lines:
  - 4751
  - 4769
  has: require(isWhitelistAdmin(signer), "signer is not an admin");
  says: redeemRebalancingSetIntoERC20 runs only on an admin's signature
  for:
  - evidence-1
  - what
- id: addadmin
  source: '0x4afb647def390eb3accd600cc91149711b51f5a0'
  file: SmartWalletProd.sol
  line: 289
  has: function addWhitelistAdmin(address account) public onlyWhitelistAdmin {
  says: an admin adds another admin key by a direct call
  for:
  - action
  - justification
  - what
- id: withdraw
  source: '0x4afb647def390eb3accd600cc91149711b51f5a0'
  file: SmartWalletProd.sol
  lines:
  - 4600
  - 4604
  has: onlyWhitelistAdmin
  says: withdrawAllAdmin is a direct call open to an admin
  for:
  - what
- id: withdrawto
  source: '0x4afb647def390eb3accd600cc91149711b51f5a0'
  file: SmartWalletProd.sol
  lines:
  - 4605
  - 4612
  has: msg.sender,
  says: withdrawAllAdmin sends each token balance to the calling admin
  for:
  - what
  - whose
- id: owner
  source: '0x4afb647def390eb3accd600cc91149711b51f5a0'
  file: SmartWalletProd.sol
  lines:
  - 4593
  - 4595
  has: function initialize(address _owner) public initializer {
  says: the wallet is initialized with its owner as the first admin
  for:
  - whose
- id: isadmin
  call: '0x7a6a9e182342f544278301024238653f8e3c05fc'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0xa919a9278e1d46f363fb301f1dec7fa2334f4ab1'
  is: true
  says: 0xa919a927 is an admin of this wallet at the block
  for:
  - action
  - evidence-2
  - justification
- id: admincode
  code: '0xa919a9278e1d46f363fb301f1dec7fa2334f4ab1'
  is: empty
  says: the admin account has no code
  for:
  - evidence-2
- id: adminnonce
  nonce: '0xa919a9278e1d46f363fb301f1dec7fa2334f4ab1'
  is: 0
  says: the admin account has a nonce of 0
  for:
  - evidence-2
- id: init
  storage: '0x7a6a9e182342f544278301024238653f8e3c05fc'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
- id: initlog
  logs: '0x7a6a9e182342f544278301024238653f8e3c05fc'
  topic: '0x22380c05984257a1cb900161c713dd71d39e74820f1aea43bd3f1bdd20961299'
  from: 10189865
  to: 10191864
  topics:
  - '0x000000000000000000000000a919a9278e1d46f363fb301f1dec7fa2334f4ab1'
  count: 1
  says: 0xa919a927 was added as admin when the wallet was created
  for:
  - whose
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
  - '0xda6786379ff88729264d31d472fa917f5e561443'
  is: true
  says: the issuance module the wallet calls is still registered in Set Core
  for:
  - notes
- id: no1271
  selector: '0x4afb647def390eb3accd600cc91149711b51f5a0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a6a9e182342f544278301024238653f8e3c05fc'
  is: 21867594
  says: the wallet holds 21.87 USDC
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
- who: r-7a6a9e18, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SmartWalletProd proxy (copy of removed implementation 0x4afb647d): signed issue, redeem and admin
    adds recover with zos-lib OpenZeppelin 2.x ECDSA and require a wallet admin, no ERC-1271; the admin can add
    a new key with addWhitelistAdmin and withdraw directly. INFORMATIONAL migration notice (PQ-17); live. Refuter
    agrees; verify_card accepted. Admins added after creation not established.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: issue, redeem and signed admin adds recover with ecrecover and require a wallet admin (ecdsa, recover, admincheck); addWhitelistAdmin and withdrawals stay direct (addadmin, withdrawto)"
  claims: "eb702f2e5f79ec0783dcf0bbcc9ffd90e7cd91bc5afedf58ab1c8ed37d7126cf"
related: []
---

## What happens

This smart wallet issues and redeems Set tokens, and adds admins, on an ECDSA signature from one of its admins. If that admin's account takes real code, these signed calls stop; the admin can still add a new key and withdraw tokens by direct calls.

## Evidence

- The [verified source](https://etherscan.io/address/0x4afb647def390eb3accd600cc91149711b51f5a0#code) recovers each signature with ecrecover and requires the signer to be a wallet admin.
- The [admin](https://etherscan.io/address/0xa919a9278e1d46f363fb301f1dec7fa2334f4ab1) holds the role at this block, has no code and has a nonce of 0.

## Reviewer notes

### Mechanism

The proxy delegates to SmartWalletProd 0x4afb647d (it was created on 0x21efdb76 and later upgraded). addSignedWhitelisted and addSignedWhitelistAdmin (lines 352-377), issueRebalancingSetFromERC20 (4632-4649) and redeemRebalancingSetIntoERC20 (4751-4769) hash their arguments with the wallet's address, recover the signer with OpenZeppelinUpgradesECDSA.recover (the zos-lib copy of OpenZeppelin 2.x ECDSA at commit 79dd498b, line 170: plain ecrecover, no ERC-1271) and require isWhitelistAdmin(signer). The admin set is a Roles mapping; addWhitelistAdmin (line 289, onlyWhitelistAdmin) adds a key by direct call, and withdrawAllAdmin (4600-4613, onlyWhitelistAdmin) sends whole token balances to the calling admin. Issue and redeem have no direct-call version. Admin 0xa919a927 was added at creation (tx 0x2596ea9a, block 10,189,865, factory 0x7e08a7b0 called with initialize(0xa919a927)) and is still an admin at block 26,438,999; it is an EOA with a nonce of 0, presumed live. Both Set modules the wallet calls (0xd4240987, 0xda678637) are still registered in Core 0xf55186cc, the proxy is initialized, and nothing pauses the signed functions, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-first check: the recovery library is the zos-lib copy of OpenZeppelin 2.x ECDSA (ecrecover only, lines 132-171), and neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: A direct call beside the signed path: adding admins and withdrawing have direct onlyWhitelistAdmin versions, but issue and redeem do not, so the admin loses signed acts it cannot do directly; the recovered signer is compared with a stored role set that addWhitelistAdmin can extend, so this is a rotate-signer notice.
- Ruled out: Unused implementation: this is the proxy, initialized (slot 0 is 1), with its own admin and 21.87 USDC.
- Ruled out: Funds locked: withdrawAllAdmin by a direct call from an admin still moves the tokens, so the impact is liveness only.
- Ruled out: Other admins: only the creation window's log was read (blocks 10,189,865 to 10,191,864); admins added later would need a wider log read. The ProxyAdmin's owner 0x259f872a, the creation sender 0x22689933, the factory 0x7e08a7b0 and the sibling wallet's admin 0xcc9151e6 are not admins here.
- Ruled out: Sibling proxy 0xdc9d3ea3 on the earlier implementation 0x21efdb76 has its own card; not part of this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

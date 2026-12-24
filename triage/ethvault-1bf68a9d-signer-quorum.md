---
id: ethvault-1bf68a9d-signer-quorum
format: 2
title: "Bridge vault rests on six of nine validators' forgeable keys"
status: candidate
severity: MEDIUM
justification: "Six forged keys take what it holds; the validators' wallet can replace the code."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  name: "EthVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a#code
  proxy_of: "0xc3430bc8c2c05fc6b42114bf7f82a3e2f3ee9454"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace the vault's code with one that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "impl"
  call: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  fn: "implementation()(address)"
  is: "0xC3430BC8C2C05FC6b42114BF7F82a3e2f3Ee9454"
  says: "the address forwards to implementation 0xc3430bc8"
  for: [evidence-1, proxy_of]
- id: "fallback"
  source: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  file: "EthVault.sol"
  line: 42
  has: "delegatecall(gas, impl, ptr, calldatasize, 0, 0)"
  says: "unknown calls run the stored implementation's code by delegatecall"
  for: [evidence-1, proxy_of]
- id: "setimpl"
  source: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  file: "EthVault.sol"
  line: 30
  has: "function _setImplementation(address payable _newImp) public onlyWallet"
  says: "the wallet itself can replace the implementation"
  for: [evidence-2, justification, action, upgradeable]
- id: "onlywallet"
  source: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  file: "MultiSigWallet.sol"
  line: 34
  has: "if (msg.sender != address(this))"
  says: "onlyWallet functions run only as a transaction the owners executed through the wallet"
  for: [evidence-2, justification, upgradeable]
- id: "recover"
  bytecode: "0xc3430bc8c2c05fc6b42114bf7f82a3e2f3ee9454"
  has: "fa158015614d95573d6000803e3d6000fd5b505060408051601f190151600160a060020a038116600090815260026020529190912054"
  says: "the implementation calls the recovery and looks the recovered address up in the owner mapping (slot 2)"
  for: [what, evidence-1, justification, action]
- id: "precompile"
  bytecode: "0xc3430bc8c2c05fc6b42114bf7f82a3e2f3ee9454"
  has: "600060018a8a"
  says: "the routine sets up the call to precompile address 1, ecrecover"
  for: [what, evidence-1]
- id: "threshold"
  bytecode: "0xc3430bc8c2c05fc6b42114bf7f82a3e2f3ee9454"
  has: "614cae565b60045490915081101561262b57600080fd"
  says: "after the recovery routine, the count is compared with required (slot 4) and the call reverts below it"
  for: [what, evidence-1]
- id: "required"
  call: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  fn: "required()(uint256)"
  is: "6"
  says: "6 validators must sign or confirm"
  for: [what, evidence-1, evidence-2, justification]
- id: "owners"
  call: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  fn: "getOwners()(address[])"
  is: ["0x35f720fd3042ec8b05b7c8c8c0b33e45d71ad5ba", "0x98a86eb9ff3b473e61b7b7a82dd2c328323a66d0", "0x86cec292d5d5db6ba16722f0b01291426c4b61e2", "0x501a0f1436555e124c14ad9c1e48742f734b5179", "0x8257e89eabafb01589351e431eb328e0ddc51fcd", "0x8c7aa8bf53f881703e7a9672c863eb6147e43214", "0xdf91c9bf46dd6f214aab47f7ac9d64c22596d930", "0xe1a22d823bdb4a9ed2bdd1743628533fa0c7f704", "0x1e3b165817b0f2935e1599ed5449a28f67d399ec"]
  says: "the vault has 9 validators"
  for: [what, evidence-2]
- id: "inactive"
  call: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  fn: "isActivated()(bool)"
  is: "false"
  says: "the vault is switched off at the block"
  for: [what]
- id: "replace"
  source: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  file: "MultiSigWallet.sol"
  lines: [154, 169]
  has: "function replaceOwner(address owner, address newOwner)"
  says: "replaceOwner swaps one owner for another, called by the wallet itself"
  for: [notes]
- id: "confirm"
  source: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  file: "MultiSigWallet.sol"
  lines: [197, 206]
  has: "ownerExists(msg.sender)"
  says: "owners confirm a wallet transaction by calling directly, checked by msg.sender"
  for: [evidence-2, what]
- id: "isconfirmed"
  source: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  file: "MultiSigWallet.sol"
  line: 251
  has: "if (count == required)"
  says: "a wallet transaction executes once required owners confirm"
  for: [evidence-2, what, justification]
- id: "policyadmin"
  call: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  fn: "policyAdmin()(address)"
  is: "0x09f3320e8d2dbd8913659bab28940bb4f041ead8"
  says: "the policy admin read through the proxy"
  for: [notes]
- id: "act-admin"
  call: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  data: "0x35fbff3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x09f3320e8d2dbd8913659bab28940bb4f041ead8"
  is: "0x"
  says: "changeActivate(true) succeeds when the policy admin calls it"
  for: [notes]
- id: "setadmin-wallet"
  call: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  data: "0xab7d30fd000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a"
  is: "0x"
  says: "setPolicyAdmin succeeds when the validators' wallet calls it"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- ethvault-1bf68a9d-rotate-signer-before-migrating
---

## What happens

This bridge vault pays withdrawals when six of its nine validators sign with ECDSA, and six can also run any call through its wallet. Withdrawals are off at this block. A quantum attacker who derives six keys can take everything the vault holds.

## Evidence

- [The withdrawal code](https://etherscan.io/address/0xc3430bc8c2c05fc6b42114bf7f82a3e2f3ee9454#code) recovers each signature with ecrecover and counts listed validators up to the number required.
- [Six of nine](https://etherscan.io/address/0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a#code) validators can execute any wallet call, a new implementation among them.

## Reviewer notes

### Mechanism

The address keeps a MultiSigWallet and forwards unknown calls to its implementation. There, a shared routine recovers each signature with the precompile, looks it up in isOwner and needs required (6). isActivated is false, so signed withdrawals revert until the policy admin switches them on; the wallet appoints that admin. submitTransaction and confirmTransaction, by six validators' accounts, run any call as the wallet, so six derived keys need no switch. _setImplementation is the wallet's. Rated MEDIUM (exposure rubric, step 3): the validators replace the code.

### Checks

- eth_getCode at block 26,700,000: 7,978 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a: verified, name EthVault
- value at block 26,700,000: 0.00 ETH + 1 priced token = $4
- Ruled out: the off switch protecting the funds: the wallet can appoint the admin who lifts it.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

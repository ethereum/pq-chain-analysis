---
id: ethvault-1bf68a9d-rotate-signer-before-migrating
format: 2
title: Vault withdrawals stop if its validators move their accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless validators move to real code, and the validators can replace a key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  name: EthVault
  code: verified
  code_url: https://etherscan.io/address/0xc3430bc8c2c05fc6b42114bf7f82a3e2f3ee9454#code
  proxy_of: '0xc3430bc8c2c05fc6b42114bf7f82a3e2f3ee9454'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 5
  basis: held
activity: {}
impact: liveness
action: Replace any validator key with replaceOwner before moving that validator's account to real code.
evidence_level: bytecode
checks:
- id: impl
  call: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  fn: implementation()(address)
  is: '0xC3430BC8C2C05FC6b42114BF7F82a3e2f3Ee9454'
  says: the address forwards to implementation 0xc3430bc8
  for:
  - proxy_of
- id: fallback
  source: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  file: EthVault.sol
  line: 42
  has: delegatecall(gas, impl, ptr, calldatasize, 0, 0)
  says: unknown calls run the stored implementation's code by delegatecall
  for:
  - proxy_of
- id: setimpl
  source: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  file: EthVault.sol
  line: 30
  has: function _setImplementation(address payable _newImp) public onlyWallet
  says: the wallet itself can replace the implementation
  for:
  - upgradeable
- id: onlywallet
  source: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  file: MultiSigWallet.sol
  line: 34
  has: if (msg.sender != address(this))
  says: onlyWallet functions run only as a transaction the owners executed through the wallet
  for:
  - upgradeable
- id: recover
  bytecode: '0xc3430bc8c2c05fc6b42114bf7f82a3e2f3ee9454'
  has: fa158015614d95573d6000803e3d6000fd5b505060408051601f190151600160a060020a038116600090815260026020529190912054
  says: the implementation calls the recovery and looks the recovered address up in the owner mapping (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  bytecode: '0xc3430bc8c2c05fc6b42114bf7f82a3e2f3ee9454'
  has: 600060018a8a
  says: the routine sets up the call to precompile address 1, ecrecover
  for:
  - evidence-1
  - what
- id: threshold
  bytecode: '0xc3430bc8c2c05fc6b42114bf7f82a3e2f3ee9454'
  has: 614cae565b60045490915081101561262b57600080fd
  says: after the recovery routine, the count is compared with required (slot 4) and the call reverts below it
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xc3430bc8c2c05fc6b42114bf7f82a3e2f3ee9454'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271legacy
  bytecode: '0xc3430bc8c2c05fc6b42114bf7f82a3e2f3ee9454'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: required
  call: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  fn: required()(uint256)
  is: '6'
  says: 6 validators must sign or confirm
  for:
  - evidence-1
  - evidence-2
  - what
- id: owners
  call: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  fn: getOwners()(address[])
  is:
  - '0x35f720fd3042ec8b05b7c8c8c0b33e45d71ad5ba'
  - '0x98a86eb9ff3b473e61b7b7a82dd2c328323a66d0'
  - '0x86cec292d5d5db6ba16722f0b01291426c4b61e2'
  - '0x501a0f1436555e124c14ad9c1e48742f734b5179'
  - '0x8257e89eabafb01589351e431eb328e0ddc51fcd'
  - '0x8c7aa8bf53f881703e7a9672c863eb6147e43214'
  - '0xdf91c9bf46dd6f214aab47f7ac9d64c22596d930'
  - '0xe1a22d823bdb4a9ed2bdd1743628533fa0c7f704'
  - '0x1e3b165817b0f2935e1599ed5449a28f67d399ec'
  says: the vault has 9 validators
  for:
  - what
- id: inactive
  call: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  fn: isActivated()(bool)
  is: 'false'
  says: the vault is switched off at the block
  for:
  - what
- id: replace
  source: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  file: MultiSigWallet.sol
  lines:
  - 154
  - 169
  has: function replaceOwner(address owner, address newOwner)
  says: replaceOwner swaps one owner for another, called by the wallet itself
  for:
  - action
  - evidence-2
  - justification
- id: confirm
  source: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  file: MultiSigWallet.sol
  lines:
  - 197
  - 206
  has: ownerExists(msg.sender)
  says: owners confirm a wallet transaction by calling directly, checked by msg.sender
  for:
  - action
  - evidence-2
  - justification
- id: isconfirmed
  source: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  file: MultiSigWallet.sol
  line: 251
  has: if (count == required)
  says: a wallet transaction executes once required owners confirm
  for:
  - evidence-2
- id: policyadmin
  call: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  fn: policyAdmin()(address)
  is: '0x09f3320e8d2dbd8913659bab28940bb4f041ead8'
  says: the policy admin read through the proxy
  for:
  - what
- id: act-admin
  call: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  data: '0x35fbff3c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x09f3320e8d2dbd8913659bab28940bb4f041ead8'
  is: 0x
  says: changeActivate(true) succeeds when the policy admin calls it
  for:
  - what
- id: act-wallet
  call: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  data: '0x35fbff3c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  reverts: true
  says: changeActivate(true) reverts when the validators' wallet itself calls it
  for:
  - what
- id: setadmin-wallet
  call: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  data: '0xab7d30fd000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  is: 0x
  says: setPolicyAdmin succeeds when the validators' wallet calls it
  for:
  - what
- id: setadmin-admin
  call: '0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a'
  data: '0xab7d30fd000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x09f3320e8d2dbd8913659bab28940bb4f041ead8'
  reverts: true
  says: setPolicyAdmin reverts when the policy admin calls it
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
- who: r-1bf68a9d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17, a candidate: Orbit Bridge EthVault withdrawals need ECDSA signatures from
    6 of 9 validators (no ERC-1271); the validators'' multisig can replace any of them with replaceOwner by direct
    calls. Code cited from bytecode.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw/withdrawNFT (EthVaultImpl.sol:474-565) need _validate's ecrecover count >= required (6), no ERC-1271; replaceOwner via direct confirmTransaction; isActivated false read"
  claims: "a61e6b3839d2a182fa69be794f39a747c1550e1be4b67fc0b98e6024964fecba"
related: []
---

## What happens

This bridge vault pays out withdrawals when 6 of its 9 validators sign with ECDSA. Withdrawals are off at this block; a policy admin can switch them on, and the validators' wallet appoints that admin. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [vault code](https://etherscan.io/address/0xc3430bc8c2c05fc6b42114bf7f82a3e2f3ee9454#code) recovers each signature with ecrecover, counts listed validators and needs the threshold, which reads 6.
- [replaceOwner](https://etherscan.io/address/0x1bf68a9d1eaee7826b3593c20a0ca93293cb489a#code) swaps a validator once 6 validators confirm by direct calls, with no signature.

## Reviewer notes

### Mechanism

The address keeps a MultiSigWallet (9 owners, required 6) and forwards unknown calls by delegatecall to the implementation it stores (0xc3430bc8). In the implementation's bytecode, a shared routine calls the ecrecover precompile (address 1) for each (v, r, s), looks the result up in isOwner (slot 2), rejects a repeated validator and counts the rest; its callers then revert unless the count reaches required (slot 4). The implementation's code holds neither ERC-1271 selector. Owners are managed in the address's own code: replaceOwner, addOwner, removeOwner and changeRequirement are onlyWallet, reached through submitTransaction and confirmTransaction, which owners call directly; a transaction executes once required owners confirm. isActivated reads false, so the signed withdrawals revert at this block. In the running implementation changeActivate succeeds from the policy admin (0x09f3320e, read through the proxy) and reverts from the wallet itself; setPolicyAdmin succeeds from the wallet and reverts from the policy admin, so the validators' wallet appoints the admin that can switch withdrawals back on. _setImplementation (onlyWallet) replaces the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: the implementation's code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: rotation needing a signature: confirmTransaction checks msg.sender against isOwner (MultiSigWallet.sol lines 197-206), so a validator with real code still confirms by a direct call.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile passes GAS, all remaining gas.
- Ruled out: changeActivate from the validators' wallet: it reverts at the block; only the policy admin's call succeeds.

### Questions

- The implementation 0xc3430bc8 reports version EthVault20230511A; the verified files bundled with this address hold an older implementation (version 1028). Is the implementation's own source verified, so the recovery can be cited by line instead of bytecode?
- Which asset makes up the $5 the address holds, and whose is it (users' bridged deposits)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

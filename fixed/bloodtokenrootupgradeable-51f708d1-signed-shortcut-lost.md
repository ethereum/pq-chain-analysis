---
id: bloodtokenrootupgradeable-51f708d1-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A relayed call needs ecrecover to return userAddress; the user can call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51f708d12188feaff20bdfedc4fd6bbbc28086bc'
  name: BloodTokenRootUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d#code
  proxy_of: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  copies: 2
  family: 888854e863a31c17d11494e7852ad519
  upgradeable: 'yes'
  admin: '0x6dd9f0b1e9dc750dbd540e5dd13a936c72208eaa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  file: contracts/collections-upgradeable/root/BloodTokenRootUpgradeable.sol
  says: the implementation source declares this contract name
  has: contract BloodTokenRootUpgradeable is
  line: 14
  for:
  - name
- id: impl
  storage: '0x51f708d12188feaff20bdfedc4fd6bbbc28086bc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
- id: admin
  storage: '0x51f708d12188feaff20bdfedc4fd6bbbc28086bc'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000006dd9f0b1e9dc750dbd540e5dd13a936c72208eaa'
  says: the EIP-1967 admin slot holds the admin address
  for:
  - admin
- id: meta-hdr
  source: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  says: header of executeMetaTransaction
  has: public payable returns (bytes memory) {
  lines:
  - 31
  - 37
  for:
  - notes
- id: meta-name
  source: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  says: executeMetaTransaction is declared
  has: function executeMetaTransaction(
  line: 31
  for:
  - what
- id: meta-verify
  source: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  says: the whole executeMetaTransaction body requires verify to hold
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  lines:
  - 31
  - 65
  for:
  - what
- id: meta-call
  source: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  says: executeMetaTransaction calls this contract with userAddress appended
  has: address(this).call(
  lines:
  - 59
  - 61
  for:
  - what
- id: verify-hdr
  source: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  says: header of verify
  has: function verify(
  line: 87
  for:
  - notes
- id: verify-body
  source: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  says: the whole verify body recovers with ecrecover
  has: ecrecover(
  lines:
  - 87
  - 103
  for:
  - evidence-1
  - justification
  - what
- id: verify-cmp
  source: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  says: verify compares the given signer with the ecrecover result
  has: signer ==
  lines:
  - 95
  - 102
  for:
  - evidence-1
  - justification
  - what
- id: ctx
  source: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  file: contracts/collections-upgradeable/shared/ContextMixinUpgradeable.sol
  says: msgSender reads the appended address when the caller is this contract
  has: if (msg.sender == address(this)) {
  lines:
  - 9
  - 10
  for:
  - what
- id: ctx-use
  source: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  file: contracts/collections-upgradeable/root/BloodTokenRootUpgradeable.sol
  says: _msgSender returns msgSender
  has: return ContextMixinUpgradeable.msgSender();
  lines:
  - 88
  - 90
  for:
  - what
- id: approve-hdr
  source: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  file: contracts/collections-upgradeable/shared/ERC20Upgradeable.sol
  says: header of approve
  has: function approve(address spender, uint256 amount)
  line: 140
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  file: contracts/collections-upgradeable/shared/ERC20Upgradeable.sol
  says: approve calls _approve with _msgSender()
  has: _approve(_msgSender(), spender, amount);
  line: 141
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d'
  has: 1626ba7e
  absent: true
  says: selector 1626ba7e is absent from the implementation runtime code
  for:
  - justification
  - what
- id: paused
  call: '0x51f708d12188feaff20bdfedc4fd6bbbc28086bc'
  fn: paused()(bool)
  is: 'false'
  says: paused() reads false
  for:
  - what
- id: run-ok
  call: '0x51f708d12188feaff20bdfedc4fd6bbbc28086bc'
  data: '0x0c53c51c000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000a03876f7fca4843b1a1298a39f5510e115fbae0001a1062d36ef534a1583fcdbc23f7e75cfe77790c9d188606fb43e63b37b0fe115cabcf610c09fa5407a72c3d0000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044095ea7b300000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001'
  says: executeMetaTransaction with a valid signature of a throwaway key returns the approve call's true
  for:
  - what
- id: run-bad
  call: '0x51f708d12188feaff20bdfedc4fd6bbbc28086bc'
  data: '0x0c53c51c000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000a03876f7fda4843b1a1298a39f5510e115fbae0001a1062d36ef534a1583fcdbc23f7e75cfe77790c9d188606fb43e63b37b0fe115cabcf610c09fa5407a72c3d0000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044095ea7b300000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000001c'
  reverts_with: Signer and signature do not match
  says: the same call with the signature r changed by one byte reverts with the verify message
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x51f708d1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A relayed call needs ecrecover to return userAddress; the user can call
    approve directly.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: verify's ecrecover compare, executeMetaTransaction requiring it, the appended-address _msgSender path, the direct approve twin (no override of approve in the token, Pausable or Burnable sources), ERC-1271 selector absent, paused() false, run-ok/run-bad pass."
  claims: "9ca9ca9e8766ceb5b9b74ebef0414695ac23d4f2ed14d77d4ac1670ba01de301"
related: []
---

## What happens

executeMetaTransaction requires userAddress to equal the ecrecover result, then calls this contract with userAddress appended. Selector 1626ba7e is absent. approve is declared and calls _approve with _msgSender(). paused() reads false; a valid signature returns true.

## Evidence

- [verify](https://etherscan.io/address/0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d#code) compares the given signer with the ecrecover result.
- [approve](https://etherscan.io/address/0xa21fbb19c786fc1300c9b141ca89c0e22a0a902d#code) calls _approve with _msgSender().

## Reviewer notes

### Mechanism

verify-body and verify-cmp show the recovery and comparison; meta-verify shows executeMetaTransaction requires it; meta-call and ctx show the call runs with userAddress as _msgSender; approve-hdr and approve-act show the direct twin; no1271 shows the selector absent; run-ok and run-bad show the path runs.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: no1271 reads selector 1626ba7e absent from the implementation code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

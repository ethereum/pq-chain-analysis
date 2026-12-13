---
id: emporiumupgradeable-18e769c2-signed-shortcut-lost
format: 2
title: Signed Hinkal wallet operations stop once the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Dormant: Hinkal''s wallet trusts another emporium. If used, it fails once the user''s account takes
  real code.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18e769c2823ad22235d3c80484850298c8a8986e'
  name: EmporiumUpgradeable
  project: hinkal
  code: verified
  code_url: https://etherscan.io/address/0x1f32036d0e0402d803dedb814a841caebb94730c#code
  proxy_of: '0x1f32036d0e0402d803dedb814a841caebb94730c'
  copies: 4
  family: fe8fe9efc0e4bfb9cb952c6e507926dd
  upgradeable: 'yes'
  admin: '0x729a813606f1f85849768a8d26e02707aaa26ea5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before reusing this emporium, accept ERC-1271 from signers whose code answers with a post-quantum scheme,
  not Hinkal's ECDSA wallet check.
evidence_level: source
checks:
- id: recover
  source: '0x1f32036d0e0402d803dedb814a841caebb94730c'
  file: contracts/external-actions/emporium/upgradeable/EmporiumUpgradeable.sol
  lines:
  - 330
  - 340
  has: recoveredAddress == stack.signerAddress;
  says: verifyWallet recovers the signature with ECDSA and reverts unless it equals the named wallet
  for:
  - evidence-1
  - justification
  - what
- id: skip
  source: '0x1f32036d0e0402d803dedb814a841caebb94730c'
  file: contracts/external-actions/emporium/upgradeable/EmporiumUpgradeable.sol
  lines:
  - 314
  - 316
  has: if (stack.signerAddress == address(0)) {
  says: operations that name no wallet skip the signature check
  for:
  - notes
- id: wallet-call
  source: '0x1f32036d0e0402d803dedb814a841caebb94730c'
  file: contracts/external-actions/emporium/upgradeable/EmporiumUpgradeable.sol
  lines:
  - 98
  - 100
  has: IHinkalWallet(stack.signerAddress)
  says: wallet operations act through the signer's own Hinkal wallet
  for:
  - what
  - whose
- id: allowed-guard
  source: '0x1f32036d0e0402d803dedb814a841caebb94730c'
  file: contracts/external-actions/ExternalActionBaseUpgradeable.sol
  line: 42
  has: $._isAllowedRecipient[msg.sender],
  says: only allowed recipients may call runAction
  for:
  - what
- id: allowed
  storage: '0x18e769c2823ad22235d3c80484850298c8a8986e'
  slot: '0x8a122ec3fdeeb1296d1ff95db9d6ca68fee439e7bc644f115d8d5bbc649746c7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the Hinkal pool 0x7cb6...cfa4 is an allowed recipient of this proxy
  for:
  - what
- id: no-1271
  bytecode: '0x1f32036d0e0402d803dedb814a841caebb94730c'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1f32036d0e0402d803dedb814a841caebb94730c'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: wallet-1271
  source: '0x1f32036d0e0402d803dedb814a841caebb94730c'
  file: contracts/types/IHinkalWallet.sol
  line: 17
  has: function isValidSignature(
  says: Hinkal's wallet interface declares ERC-1271 isValidSignature
  for:
  - action
- id: delegated-user
  code: '0x5772eafc2fc1c4d6ea74bbff0fdc1c3f2b2d104c'
  is: delegation
  target: '0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6'
  says: a recent wallet signer is an EOA with an EIP-7702 delegation, which still recovers
  for:
  - what
- id: team
  source: '0x1f32036d0e0402d803dedb814a841caebb94730c'
  file: contracts/external-actions/emporium/upgradeable/EmporiumStorage.sol
  line: 7
  has: hinkal.storage.Emporium
  says: the verified source names Hinkal as the team
  for:
  - project
- id: wallet-emporium
  call: '0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6'
  fn: emporium()(address)
  is: '0x795884e56c58D4fF1B26Eb1494F39FcfB38917a1'
  says: the HinkalWallet logic trusts emporium 0x795884e5, not this address
  for:
  - justification
  - what
- id: wallet-not-this
  bytecode: '0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6'
  has: 18e769c2823ad22235d3c80484850298c8a8986e
  absent: true
  says: this emporium's address is nowhere in the HinkalWallet logic
  for:
  - justification
- id: owner-tx
  tx: '0xdc65476b48bd12bfe61889174afe4bfbac06d44adda2b0feca93a57435f84d93'
  to: '0x18e769c2823ad22235d3c80484850298c8a8986e'
  ok: true
  says: the one transaction to it in 90 days, a transferOwnership
  for:
  - justification
- id: pending-owner
  call: '0x18e769c2823ad22235d3c80484850298c8a8986e'
  fn: pendingOwner()(address)
  is: '0xBdc77a0c69f13207aCB70a6981Cad60B4c1D1942'
  says: an ownership transfer is pending
  for:
  - notes
- id: wallet-1271-ecdsa
  source: '0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6'
  file: HinkalWallet.sol
  line: 55
  has: addr == address(this);
  says: the wallet's ERC-1271 answer accepts only an ECDSA recovery equal to its own address
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18e769c2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification/path-closed: the current HinkalWallet logic 0xb24043eb obeys only emporium 0x795884e5,
    so wallet operations through this address already fail and it had no operation in 90 days; the card must state
    this dormancy; action: Hinkal''s wallet''s isValidSignature is itself an ECDSA recovery equal to address(this),
    so it fails too for real code; the action should say to accept ERC-1271 from account code that answers with
    another scheme (the card was edited after this answer)'
- who: reader-61, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Hinkal EmporiumUpgradeable checks wallet operations with an ECDSA signature from the named wallet
    account and has no ERC-1271 path; unsigned operations stay open. INFORMATIONAL PQ-19, candidate while it is
    open whether Hinkal still routes here. Refuter objected twice, both resolved by the reader: the justification
    now says the emporium is dormant, since the current HinkalWallet logic 0xb24043eb trusts emporium 0x795884e5
    and the only tx in 90 days is a transferOwnership (checks wallet-emporium, wallet-not-this, owner-tx added);
    the action now asks for ERC-1271 from code answering with a post-quantum scheme, since Hinkal''s own isValidSignature
    still recovers ECDSA against address(this) (check wallet-1271-ecdsa).'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyWallet (EmporiumUpgradeable.sol:330-340) needs ECDSA recovery equal to signerAddress, no 1271 selector; pool 0x7cb6 is an allowed recipient (slot re-derived); wallet logic trusts 0x7958"
  claims: "78eb0246c86bf7bc34617897be32fa0172cb5486f3e9e12e26d842b2081ee7ff"
related: []
---

## What happens

Hinkal's pool may run private operations here, though its current wallet obeys another emporium; an operation using a user's wallet needs that account's ECDSA signature. If the account takes real code, the signature stops recovering and those operations revert; an EIP-7702 delegation keeps working.

## Evidence

- [verifyWallet](https://etherscan.io/address/0x1f32036d0e0402d803dedb814a841caebb94730c#code) requires the recovered ECDSA signer to equal the wallet named in the operation, with no ERC-1271 check.

## Reviewer notes

### Mechanism

runAction (EmporiumUpgradeable.sol, lines 76-160) is callable only by allowed recipients (ExternalActionBaseUpgradeable.sol, line 42); the Hinkal pool 0x7cb6...cfa4 is one at the block. It calls verifyWallet (lines 302-349): when stack.signerAddress is zero no signature is checked (lines 314-316); otherwise it builds an EIP-712 hash of the message, the ops, maxFee and deadline, recovers it with ECDSA.tryRecover and reverts InvalidSignature unless the recovered address equals signerAddress (lines 330-340). Ops with invokeWallet then call callHinkalWallet on signerAddress (lines 98-100), and relay fees are taken from that wallet (lines 186-199). The signer is therefore an account that both signs with ECDSA and runs Hinkal's wallet code: the signer of a recent wallet-mode transaction (0x5772...104c) is an EOA with an EIP-7702 delegation to 0xb240...82f6, which still recovers under the change. An account that moves to real code no longer recovers, so its wallet-mode operations revert; operations without a wallet are unaffected. The code holds no ERC-1271 selector, although Hinkal's wallet interface declares isValidSignature. The proxy is upgradeable through its ProxyAdmin.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: the implementation's bytecode holds neither isValidSignature selector, and verifyWallet has none (lines 330-340).
- Ruled out: citing the family's replay 0x7449...6f5c: that transaction's external action is 0x7958...17a1, a different Emporium proxy whose implementation is 0x5310...b100, not this address or its code; it is not evidence here.
- Ruled out: cancelEmporiumMessage (lines 353-367) also recovers with ECDSA, compared with msg.sender; it only burns a message the signer has not used, so losing it removes no action the user needs.
- Ruled out: a rated issue: the signature is checked when the user's own operation runs, not later against a party that relied on it, and the recovery forwards all gas (OpenZeppelin ECDSA through the precompile, no fixed gas).

### Questions

- Does Hinkal still route operations through this Emporium? Its only call in the 90 days before the block is an ownership transfer (owner 0xb176...fd5b, pending owner 0xbdc7...1942), and the latest wallet-mode transaction in the study data used the other Emporium 0x7958...17a1. If this address is retired, the reader should settle it as not in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

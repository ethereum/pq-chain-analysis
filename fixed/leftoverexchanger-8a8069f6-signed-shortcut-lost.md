---
id: leftoverexchanger-8a8069f6-signed-shortcut-lost
format: 2
title: 1inch leftover exchanger loses signed approvals once its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's ECDSA signature counts for the contract; the owner keeps acting by direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a8069f69c97068163b0a4743adb6d1ebf2ef2ce'
  name: LeftoverExchanger
  project: 1inch
  code: verified
  code_url: https://etherscan.io/address/0x6ea77f83ec8693666866ece250411c974ab962a8#code
  proxy_of: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x36739c4fef6297569f55af3b8ac8c2a0446ee39d'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Act through the owner-only direct calls once the owner key's account takes real code, or upgrade the code
  to accept its new signer.
evidence_level: source
checks:
- id: sig
  source: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  file: contracts/LeftoverExchanger.sol
  line: 74
  has: if (ECDSA.recover(hash, signature) == _OWNER) magicValue = this.isValidSignature.selector;
  says: a signature counts only when it recovers the owner
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  file: contracts/LeftoverExchanger.sol
  lines:
  - 19
  - 26
  has: address private immutable _OWNER;
  says: the owner is immutable, set in the constructor
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: direct
  source: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  file: contracts/BalanceManager.sol
  line: 45
  has: function arbitraryCalls(address[] calldata targets, bytes[] calldata arguments, uint256[] calldata values)
    public payable onlyOwner {
  says: the owner makes arbitrary calls directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rescue
  source: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  file: contracts/BalanceManager.sol
  line: 203
  has: function rescueEther() external onlyOwner {
  says: the owner takes the contract's ether out directly
  for:
  - whose
- id: lib
  source: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  file: contracts/LeftoverExchanger.sol
  line: 6
  has: import { ECDSA } from "@1inch/solidity-utils/contracts/libraries/ECDSA.sol";
  says: the code is built on 1inch's own libraries
  for:
  - project
- id: upgrade
  storage: '0x8a8069f69c97068163b0a4743adb6d1ebf2ef2ce'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000036739c4fef6297569f55af3b8ac8c2a0446ee39d'
  says: the proxy's admin is the ProxyAdmin 0x36739c4f
  for:
  - action
- id: padmin
  call: '0x36739c4fef6297569f55af3b8ac8c2a0446ee39d'
  fn: owner()(address)
  is: '0x9F8102b1bB05785BaD2874f2C7B1aaea4c6D976a'
  says: the ProxyAdmin, which can upgrade the code, is owned by 0x9f8102b1
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8a8069f6, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LeftoverExchanger proxy (implementation 0x6ea77f83, verified): isValidSignature accepts only the
    immutable _OWNER (0xa98f85f5, plain, 12,906 sent), recovered with all gas; the owner keeps acting directly through
    arbitraryCalls, makeCalls, transfer and rescueEther (onlyOwner), and only an upgrade changes the signer (ProxyAdmin
    0x36739c4f owned by a 3-signature Safe). Moved from signer-upgrade-only MEDIUM to signed-shortcut-lost, INFORMATIONAL
    PQ-19; holds $0. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (LeftoverExchanger.sol:74) accepts only the immutable _OWNER's ECDSA key; onlyOwner (line 30) keeps arbitraryCalls and rescueEther open to the owner directly"
  claims: "75494da05300555a328d55c1b90557fd981c473e9e34c294de8ddc091ef68a4e"
related: []
---

## What happens

This exchanger answers signature checks for itself (ERC-1271) by recovering an ECDSA signature and accepting it only from its owner key, fixed in the code. Once that key's account takes real code, the signed path stops; an EIP-7702 delegation keeps working, and the owner still acts by direct calls.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x6ea77f83ec8693666866ece250411c974ab962a8#code) accepts a signature only when it recovers the owner fixed at deployment.
- [arbitraryCalls](https://etherscan.io/address/0x6ea77f83ec8693666866ece250411c974ab962a8#code) lets the owner make any call directly, with no signature.

## Reviewer notes

### Mechanism

LeftoverExchanger.isValidSignature (line 74) recovers the signature with the 1inch ECDSA library, which gives the precompile all gas, and returns the ERC-1271 magic value only when the result equals the immutable _OWNER (lines 19, 26). No setter changes _OWNER; only an upgrade of the proxy does: its ProxyAdmin 0x36739c4f is owned by 0x9f8102b1 (a contract) through upgradeAndCall (onlyOwner). The owner itself acts directly through arbitraryCalls, makeCalls, transfer and rescueEther (onlyOwner on msg.sender, line 30), so nothing is locked when its key's account takes real code; only signed approvals relying on ERC-1271 stop.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the ECDSA library calls the precompile with gas() (ECDSA.sol line 49).
- Ruled out: funds at stake: the proxy holds no ETH and no priced token at the block.
- Ruled out: PQ-17 (signer only by upgrade): the owner can do the same acts by direct call, so the signed path is a shortcut.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

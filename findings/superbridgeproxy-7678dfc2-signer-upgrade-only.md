---
id: superbridgeproxy-7678dfc2-signer-upgrade-only
format: 2
title: Superbridge proxy stops if its fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, bridge users lose the bridge call and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7678dfc2406ac2d60f174813e8a79f2b69861455'
  name: SuperbridgeProxy
  code: verified
  code_url: https://etherscan.io/address/0xb4fd48038f0ad22155497f182052c94ab851c596#code
  proxy_of: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2ce80c468927a3274db3c31025ec1ac14be013b8'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 65
impact: liveness
unfixed: third-party
action: Keep signer key 0xD410…ca3d free of real code until the proxy admin's owner upgrades the contract to trust
  a new key.
evidence_level: source
checks:
- id: name
  source: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  file: SuperbridgeProxy.sol
  line: 1743
  has: contract SuperbridgeProxy is OwnableUpgradeable, ReentrancyGuardUpgradeable {
  says: the verified implementation names itself SuperbridgeProxy
  for:
  - what
- id: sig
  source: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  file: SuperbridgeProxy.sol
  lines:
  - 1841
  - 1850
  has: == 0xD410910E6CDEc5975Fa8D46e575Af3c3Ebb0ca3d,
  says: the recovered signer must equal one address fixed in the code, with no other check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc20-sig
  source: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  file: SuperbridgeProxy.sol
  lines:
  - 1783
  - 1793
  has: _validateSignature(
  says: callErc20 validates the signature first
  for:
  - evidence-1
  - what
- id: eth-sig
  source: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  file: SuperbridgeProxy.sol
  line: 1830
  has: _validateSignature(abi.encode(address(this), block.chainid, params, call), signature);
  says: callEth validates the signature first
  for:
  - evidence-1
  - what
- id: fee
  source: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  file: SuperbridgeProxy.sol
  line: 1800
  has: tokenParams.total - tokenParams.amount,
  says: the difference between total and amount is the fee
  for:
  - whose
- id: pull
  source: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  file: SuperbridgeProxy.sol
  line: 1806
  has: msg.sender, address(this), tokenParams.total
  says: the contract pulls the total from the user
  for:
  - whose
- id: approve
  source: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  file: SuperbridgeProxy.sol
  line: 1814
  has: _setApprovals(tokenParams.token, tokenParams.bridge, tokenParams.amount);
  says: only the amount is approved to the bridge, so the fee stays here
  for:
  - whose
- id: withdraw
  source: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  file: SuperbridgeProxy.sol
  lines:
  - 1762
  - 1764
  has: address(0x518ACAF4658Ec61Abe35B5566CFf18C6F19CAb9d),
  says: the owner sweeps held tokens to the operator's fixed address
  for:
  - whose
- id: signer-code
  code: '0xd410910e6cdec5975fa8d46e575af3c3ebb0ca3d'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - action
- id: admin-slot
  storage: '0x7678dfc2406ac2d60f174813e8a79f2b69861455'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000002ce80c468927a3274db3c31025ec1ac14be013b8'
  says: the proxy's admin is the ProxyAdmin contract 0x2ce8…13b8
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgrade-sel
  selector: '0x2ce80c468927a3274db3c31025ec1ac14be013b8'
  fn: upgrade(address,address)
  says: the proxy admin has an upgrade function
  for:
  - action
  - evidence-3
  - justification
  - what
- id: padmin-owner
  call: '0x2ce80c468927a3274db3c31025ec1ac14be013b8'
  fn: owner()(address)
  is: '0xfB8f058bA0B707F20134863dc0C7FA0C2C821129'
  says: the account that can upgrade the proxy
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0xfb8f058ba0b707f20134863dc0c7fa0c2c821129'
  is: 80
  says: the admin's owner has sent 80 transactions, so it is live
  for:
  - action
  - evidence-3
  - justification
- id: tx-use
  tx: '0x73b238a0cbb1eb7f471b43421a34becf3cc5c60ed6a85432d536e0d62bb79c4d'
  to: '0x7678dfc2406ac2d60f174813e8a79f2b69861455'
  ok: true
  says: a callErc20 call straight to this proxy succeeded
  for:
  - evidence-2
- id: "who-sends"
  source: "0xb4fd48038f0ad22155497f182052c94ab851c596"
  file: "SuperbridgeProxy.sol"
  line: 1806
  has: "msg.sender, address(this), tokenParams.total"
  says: "callErc20 acts for its sender: bridge users send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7678dfc2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SuperbridgeProxy (verified) behind a TransparentUpgradeableProxy: callErc20 and callEth require
    plain ecrecover to return 0xD410...ca3d, fixed in the implementation, no ERC-1271; the ProxyAdmin''s owner (live,
    nonce 80) can upgrade. Moved from fixed-signer to signer-upgrade-only, PQ-17, re-rated LOW to INFORMATIONAL;
    the signed path is in use. Reader''s correction before refutation: dropped project superbridge, which cited
    only the contract''s name (#797). Refuter agreed.'
- who: "reader-22"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SuperbridgeProxy (verified) behind a TransparentUpgradeableProxy: callErc20 and callEth require plain ecrecover to return 0xD410...ca3d, fixed in the implementation, no ERC-1271; the ProxyAdmin's o..."
  claims: "b9c18a45473f263b2a695a9b6fb55bfeec19ed2152d48460d44f352f1d6e3033"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; callErc20 and callEth pull and forward the user's tokens in one call, only the fee stays with the operator; an upgrade replaces the fixed key; third-party holds."
  claims: "571f1e9f758cc43cbfdf6c53ea35477d80d4618a2e70fe991c35fcbee1ba205e"
related: []
---

## What happens

Superbridge's proxy runs a user's bridge call only with a signature from one key fixed in its code. If that key's account takes real code, every call fails until the admin's owner upgrades the proxy. Bridge users cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xb4fd48038f0ad22155497f182052c94ab851c596#code) requires the signature of callErc20 and callEth to recover to 0xD410910E6CDEc5975Fa8D46e575Af3c3Ebb0ca3d.
- [A callErc20 call](https://etherscan.io/tx/0x73b238a0cbb1eb7f471b43421a34becf3cc5c60ed6a85432d536e0d62bb79c4d) to this proxy succeeded, so the signed path is in use.
- [The proxy admin](https://etherscan.io/address/0x2ce80c468927a3274db3c31025ec1ac14be013b8) has an upgrade function; its owner 0xfB8f…1129 has sent 80 transactions.

## Reviewer notes

### Mechanism

callErc20 (lines 1783-1822) and callEth (lines 1824-1839) both call _validateSignature (lines 1841-1850) before anything else moves. It recovers the signer with OpenZeppelin ECDSA.recover over the eth-signed hash of (this address, chain id, params, call) and requires it to equal the constant 0xD410910E6CDEc5975Fa8D46e575Af3c3Ebb0ca3d. The key is a constant in the implementation 0xb4fd…c596, so only an upgrade changes it. The proxy is a TransparentUpgradeableProxy whose EIP-1967 admin slot holds the ProxyAdmin 0x2ce8…13b8 (getProxyAdmin confirms), which has upgrade (0x99a88ec4); its owner() is the account 0xfb8f…1129 (no code, nonce 80). The signer 0xd410 has no code and nonce 0 at the block: it signs off chain only. Fees (total minus amount) stay in the contract and the owner sweeps them to a fixed address 0x518A…ab9d. Amended text: bridge users need the key's signature and lose the bridge call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _validateSignature compares only the ECDSA result with the constant (lines 1841-1850).
- Ruled out: a direct path without a signature: callErc20 and callEth both require it; the other external functions are owner-only withdrawals to a fixed address.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover through OpenZeppelin ECDSA, which forwards all gas; no replay is listed for this code.
- Ruled out: an unused address: this is the proxy users call, initialized (slot 0 is 1), with a direct successful callErc20 in the traced transactions.
- Ruled out: the old note's description (a presale with deposit and claim) does not match this code: it is a bridge-call router with callErc20 and callEth.
- Ruled out: who holds the signer key: the chain does not show it (no code, nonce 0); the action is addressed to its holder for that reason.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).

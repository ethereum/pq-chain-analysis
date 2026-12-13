---
id: originaltokenbridge-1f8e735f-dvn-escrow
format: 2
title: Token bridge releases its locked funds on forgeable DVN signatures
status: candidate
severity: MEDIUM
justification: Forged verifier signatures release what it holds; its owner can switch verifiers once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  name: OriginalTokenBridge
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x1f8e735f424b7a49a885571a2fa104e8c13c26c7#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xc22d21612462d01e4a855973609ee9ac6183b195'
value:
  usd: 11117357
  whose: mixed
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move the app to LayerZero verifiers that check post-quantum signatures, once such verifiers exist.
evidence_level: onchain
checks:
- id: receive-lib
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: getReceiveLibraryAddress(address)(address)
  args:
  - '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  is: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  says: the endpoint takes this app's messages from ReceiveUln301
  for:
  - what
  - notes
- id: held-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  is: 11041664791563
  says: the contract holds 11,041,665 USDC
  for:
  - evidence-1
  - whose
- id: held-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  is: 56852947464
  says: the contract holds 56,853 USDT
  for:
  - evidence-1
- id: held-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  is: 9811340
  says: the contract holds 0.10 WBTC
  for:
  - evidence-1
- id: dvns
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x43ea4fa90000000000000000000000001f8e735f424b7a49a885571a2fa104e8c13c26c70000000000000000000000000000000000000000000000000000000000000124'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: 'getUlnConfig for chain 292: 2 required DVNs'
  for:
  - what
  - evidence-2
  - justification
- id: commit
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/uln301/ReceiveUln301.sol
  line: 58
  has: _verifyAndReclaimStorage(config, keccak256(header), _packet.payloadHash());
  says: ReceiveUln301 commits a packet only once its DVN config is met
  for:
  - what
  - notes
- id: threshold
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/ReceiveUlnBase.sol
  line: 110
  has: uint8 threshold = _config.optionalDVNThreshold;
  says: verification needs every required DVN and the optional threshold
  for:
  - what
  - notes
- id: ecdsa-589dedbd
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: ecdsa-a59ba433
  source: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: peer
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: trustedRemoteLookup(uint16)(bytes)
  args:
  - 292
  is: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c71f8e735f424b7a49a885571a2fa104e8c13c26c7'
  says: the app trusts a sender on chain 292, so the pathway is live
  for:
  - what
  - notes
- id: credit
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: contracts/OriginalTokenBridge.sol
  line: 141
  has: IERC20(token).safeTransfer(to, withdrawalAmountLD);
  says: a delivered message pays out of the contract's own balance
  for:
  - what
  - evidence-2
  - notes
- id: deposit
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: contracts/OriginalTokenBridge.sol
  line: 109
  has: totalValueLockedSD[token] += amountSD;
  says: the balance comes from users locking funds to send them out
  for:
  - whose
- id: endpoint-gate
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 33
  has: require(_msgSender() == address(lzEndpoint)
  says: lzReceive accepts only the endpoint
  for:
  - what
- id: owner
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: owner()(address)
  is: '0xc22d21612462d01e4a855973609ee9ac6183b195'
  says: the owner, who sets the app's LayerZero config
  for:
  - justification
  - action
- id: set-config
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 71
  has: function setConfig(
  says: setConfig is owner-only (LzApp)
  for:
  - justification
  - action
- id: tvl-usdc
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: totalValueLockedSD(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 11041664586607
  says: the USDC it records as locked, which caps a USDC release
  for:
  - notes
  - whose
- id: remote
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: remoteChainId()(uint16)
  is: 292
  says: the one source chain it accepts
  for:
  - notes
- id: supported
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: supportedTokens(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: USDC is a supported token
  for:
  - notes
- id: cap-line
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: contracts/OriginalTokenBridge.sol
  line: 132
  has: totalValueLockedSD[token] -= totalAmountSD;
  says: each release lowers the locked total, which reverts below zero
  for:
  - notes
- id: fee-line
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: contracts/OriginalTokenBridge.sol
  line: 64
  has: return IERC20(token).balanceOf(address(this)) - _amountSDtoLD(token, totalValueLockedSD[token]);
  says: the balance above the locked total is fees the owner withdraws
  for:
  - whose
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews: []
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero v1 token bridge holds 11,041,665 USDC, 56,853 USDT and 0.10 WBTC on Ethereum and releases it when a transfer from chain 292 is delivered. Delivery requires 2 DVNs, each checking ECDSA signer keys, which a quantum computer could forge to release the funds.

## Evidence

- The [contract](https://etherscan.io/address/0x1f8e735f424b7a49a885571a2fa104e8c13c26c7#readContract) holds 11,041,665 USDC, 56,853 USDT and 0.10 WBTC.
- [ReceiveUln301](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) `getUlnConfig` requires 2 DVNs for chain 292.

## Reviewer notes

### Mechanism

lzReceive accepts only the endpoint and the trusted sender for chain 292. A message is delivered when ReceiveUln301 0x245b6e8f has committed it, which needs every required DVN (0x589dedbd, 0xa59ba433); each DVN has a card showing an ECDSA signer quorum. The release pays from the contract's balance (the credit line). The owner 0xc22d2161 can move the app to other verifiers (setConfig); the fix needs post-quantum verifiers to exist first: several parties, MEDIUM. Releases need srcChainId 292 and a supported token, and lower totalValueLockedSD; the balance above it is fees the owner withdraws (withdrawFee).

### Checks

- eth_getCode at block 26,590,000: 15,241 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0xc22d21612462d01e4a855973609ee9ac6183b195
- Sourcify/Blockscout/Routescan for 0x1f8e735f424b7a49a885571a2fa104e8c13c26c7: verified, name OriginalTokenBridge
- value at block 26,590,000: 0.00 ETH + 7 priced tokens = $11,117,357
- Config read for chain 292 only, the pathway with a trusted sender; other pathways are outside this claim.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.

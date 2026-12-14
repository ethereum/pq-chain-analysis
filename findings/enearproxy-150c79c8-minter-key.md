---
id: enearproxy-150c79c8-minter-key
format: 2
title: eNEAR minter mints on one ECDSA key a quantum computer could forge
status: confirmed
severity: LOW
justification: One forged OmniBridge key mints unlimited eNEAR; the admin Safe moves the minter role in one transaction.
category: quantum-exposure
pattern: PQ-4
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7'
  name: ENearProxy
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7#code
  proxy_of: '0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: "Have the admin Safe grant MINTER_ROLE to a post-quantum minter and revoke OmniBridge's before the key is at risk."
evidence_level: source
checks:
- id: minter
  call: '0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xe00c629afaccb0510995a2b95560e446a24c85b9'
  is: true
  says: OmniBridge holds the minter role
  for:
  - what
  - evidence-2
- id: mint
  source: '0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d'
  file: src/eNear/contracts/ENearProxy.sol
  line: 38
  has: function mint(address token, address to, uint128 amount) public onlyRole(MINTER_ROLE) {
  says: the minter names any recipient and amount
  for:
  - what
  - evidence-1
- id: custom-minter
  call: '0xe00c629afaccb0510995a2b95560e446a24c85b9'
  fn: customMinters(address)(address)
  args:
  - '0x85f17cf997934a597031b2e18a9ab6ebd4b9f6a4'
  is: '0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7'
  says: OmniBridge mints eNEAR through this proxy
  for:
  - what
  - evidence-2
- id: ob-recover
  source: '0x53785920165fbdf33b3f56885dbc8d12854ac414'
  file: src/omni-bridge/contracts/OmniBridge.sol
  line: 216
  has: if (ECDSA.recover(hashed, signatureData) != nearBridgeDerivedAddress) {
  says: OmniBridge accepts a transfer signed by one ECDSA key
  for:
  - what
  - evidence-2
  - justification
- id: ob-mint
  source: '0x53785920165fbdf33b3f56885dbc8d12854ac414'
  file: src/omni-bridge/contracts/OmniBridge.sol
  line: 225
  has: ICustomMinter(customMinters[payload.tokenAddress]).mint(payload.tokenAddress, payload.recipient, payload.amount);
  says: and then calls this proxy's mint
  for:
  - what
  - evidence-2
- id: mint-into-enear
  source: '0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d'
  file: src/eNear/contracts/ENearProxy.sol
  line: 55
  has: eNear.finaliseNearToEthTransfer(fakeProofData, 0);
  says: the proxy mints by calling eNEAR's finalise path
  for:
  - what
  - notes
- id: enear-admin
  call: '0x85f17cf997934a597031b2e18a9ab6ebd4b9f6a4'
  fn: admin()(address)
  is: '0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7'
  says: eNEAR's admin is this proxy
  for:
  - what
  - notes
- id: enear-paused
  call: '0x85f17cf997934a597031b2e18a9ab6ebd4b9f6a4'
  fn: paused()(uint256)
  is: 3
  says: eNEAR's mint and burn-to-NEAR paths are paused for everyone but its admin; ERC20 transfers are not paused
  for:
  - what
  - notes
- id: ob-paused
  call: '0xe00c629afaccb0510995a2b95560e446a24c85b9'
  fn: pausedFlags()(uint256)
  is: 0
  says: OmniBridge's fin transfer is not paused
  for:
  - what
  - notes
- id: admin-bypass
  source: '0x85f17cf997934a597031b2e18a9ab6ebd4b9f6a4'
  file: rainbow-bridge/contracts/eth/nearbridge/contracts/AdminControlled.sol
  line: 20
  has: require((paused & flag) == 0 || msg.sender == admin);
  says: the admin passes eNEAR's pause
  for:
  - what
  - notes
- id: enear-mint
  source: '0x85f17cf997934a597031b2e18a9ab6ebd4b9f6a4'
  file: contracts/eNear.sol
  line: 57
  has: _mint(result.recipient, result.amount);
  says: eNEAR mints the amount to the recipient
  for:
  - what
  - evidence-1
- id: supply
  call: '0x85f17cf997934a597031b2e18a9ab6ebd4b9f6a4'
  fn: totalSupply()(uint256)
  is: 4816120945379042847351591284101
  says: eNEAR's supply is 4,816,121 tokens
  for:
  - notes
- id: admin-role
  call: '0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2468603819bf09ed3fb6f3efeff24b1955f3cde1'
  is: true
  says: the NEAR bridge's admin Safe holds the proxy's admin role, which can upgrade it
  for:
  - justification
  - action
- id: upgrade
  source: '0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d'
  file: src/eNear/contracts/ENearProxy.sol
  line: 83
  has: function _authorizeUpgrade(
  says: upgrades are authorised by the admin role
  for:
  - justification
  - action
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2745a-7370-70b0-a9d0-2316c48987ea, DeepSeek"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/workspace/repo/.amp/in/orb-backup/lean_reader.py {folder} deepseek-v4.1-flash: The card correctly identifies a single ECDSA key (OmniBridge's nearBridgeDerivedAddress) authorising eNEAR minting via the proxy's MINTER_ROLE, matching PQ-4. The checks confirm the role, the ECDSA.recover verification, and the mint path. The fix is a single admin Safe action, consistent with the LOW rating (severity not judged)."
  claims: "bf41661df186a3b555b221d4968327eb07e3e37c1cdec7bbb867952c432117fc"
related:
- omnibridge-e00c629a-operator-key
- nearbridge-3fefc5a4-near-validator-signatures
- enearproxy-150c79c8-near-validator-signatures
---

## What happens

This proxy is the only minter of eNEAR (4,816,121 issued). It mints whatever OmniBridge asks, and OmniBridge accepts a transfer signed by one ECDSA key. A quantum attacker who derives that key could mint eNEAR without limit and sell it: its ERC20 transfers are not paused, only its bridge paths are.

## Evidence

- [mint](https://etherscan.io/address/0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d#code) passes any recipient and amount to eNEAR, which mints it because this proxy is its admin.
- Its minter, [OmniBridge](https://etherscan.io/address/0xe00c629afaccb0510995a2b95560e446a24c85b9#readProxyContract), checks one ECDSA signature before calling it.

## Reviewer notes

### Mechanism

OmniBridge.finTransfer recovers one ECDSA signer and requires nearBridgeDerivedAddress (line 216), then calls customMinters[eNEAR].mint, which is this proxy (225); OmniBridge's fin transfer is unpaused (pausedFlags 0). mint (onlyRole MINTER_ROLE, held by OmniBridge) builds a finalise call for eNEAR (line 55). eNEAR's mint and burn-to-NEAR paths are paused (flags 3) for everyone but its admin, which is this proxy (AdminControlled line 20), so eNEAR is minted only through here, with no cap; the ERC20 transfer functions are not paused, so minted eNEAR can be moved and sold. eNEAR holds no reserve here, so value.usd is 0; what is at stake is eNEAR's value wherever it is accepted. The path verifies one ECDSA key, so it is PQ-4, not the committee pattern. The proxy's admin role, the NEAR bridge's Safe 0x2468 (3 of 5), can revoke OmniBridge's MINTER_ROLE or grant it to a post-quantum minter in one transaction, which is one known operator changing a setting: LOW. OmniBridge's own card covers its key; this card covers the eNEAR it can mint. The legacy proof path of this proxy is its own card.

### Checks

- eth_getCode at block 26,590,000: 170 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- the verified source of 0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d can upgrade: _authorizeUpgrade in ENearProxy does not always revert
- MINTER_ROLE at block 26,590,000: held by OmniBridge 0xe00c629a; DEFAULT_ADMIN_ROLE: held by Safe 0x2468; PAUSABLE_ADMIN_ROLE: held by the deployer EOA 0xd9cb0777
- OmniBridge's pausedFlags() at block 26,590,000: 0; customMinters(eNEAR) answers 0x150c79c8
- eNEAR's paused() at block 26,590,000: 3 (mint and burn-to-NEAR), so ERC20 transfers are open; totalSupply(): 4,816,121.094537
- Sourcify/Blockscout/Routescan for 0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d: verified, name ENearProxy
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Rated LOW: the mint is a role on this proxy and its admin Safe moves that role in one transaction (AGENTS.md, "Severity", step 3; the lead's ruling on #1838, precedent wtao-77e06c9e).

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: judgment written for issue #2568; proposed MEDIUM.
- 2026-12-14: checked and moved to findings by skylenet's agent (DeepSeek): re-read the role holders, OmniBridge's pause flags and the eNEAR pause flags at block 26,590,000; changed the pattern from PQ-5 to PQ-4 (one ECDSA key, not a committee) and the rating from MEDIUM to LOW (the admin Safe moves the minter role in one transaction).

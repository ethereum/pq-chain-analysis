---
id: contract-8618be45-fixed-signer
format: 2
title: Hashrate reward claims stop once two keeper keys take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until two of three fixed keepers' accounts take real code; claimants cannot make them vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8618be4590142a236689b25f784e4ff9279ae058"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8618be4590142a236689b25f784e4ff9279ae058#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Deploy a distributor whose keepers a function can replace, before two of the keepers' accounts take real code.
evidence_level: bytecode
checks:
- id: keepers-in-code
  bytecode: "0x8618be4590142a236689b25f784e4ff9279ae058"
  has: 6001600160a01b039081167f0000000000000000000000000d158f8ee87575c3bff3d82fb21ae5d426b405df82168114918215612b4a575b8215612b2257505090565b7f0000000000000000000000009d18991eb145b3babb9a6962c1caa08248ef74281614919050565b7f000000000000000000000000424c8768a142f470c805da0f145618365cee31fe811682149250612b17565b
  says: the keeper check compares an address with keeper constants written into the runtime code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: keeper0
  call: "0x8618be4590142a236689b25f784e4ff9279ae058"
  fn: keeper0()(address)
  is: "0x0d158f8ee87575c3bff3d82fb21ae5d426b405df"
  says: the first keeper
  for:
  - evidence-2
- id: keeper0-code
  code: "0x0d158f8ee87575c3bff3d82fb21ae5d426b405df"
  is: empty
  says: the first keeper has no code
  for:
  - evidence-2
- id: keeper1-code
  code: "0x424c8768a142f470c805da0f145618365cee31fe"
  is: empty
  says: the second keeper has no code
  for:
  - evidence-2
- id: keeper2-code
  code: "0x9d18991eb145b3babb9a6962c1caa08248ef7428"
  is: empty
  says: the third keeper has no code
  for:
  - evidence-2
- id: root
  storage: "0x8618be4590142a236689b25f784e4ff9279ae058"
  slot: "0x11"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the fallback Merkle root is empty, so no claim passes without a keeper voucher
  for:
  - what
  - evidence-1
  - notes
- id: mode
  call: "0x8618be4590142a236689b25f784e4ff9279ae058"
  fn: fallbackMode()(uint8)
  is: "2"
  says: the last keeper heartbeat is more than 90 days old
  for:
  - notes
- id: vault
  call: "0x8618be4590142a236689b25f784e4ff9279ae058"
  fn: vault()(address)
  is: "0xfb35fc8b7dce15465ba87ab33902f2742b3acad0"
  says: the reward vault
  for:
  - evidence-3
- id: vault-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: balanceOf(address)(uint256)
  args:
  - "0xfb35fc8b7dce15465ba87ab33902f2742b3acad0"
  is: "0"
  says: the reward vault holds no WBTC
  for:
  - evidence-3
- id: vault-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0xfb35fc8b7dce15465ba87ab33902f2742b3acad0"
  is: "0"
  says: the reward vault holds no USDC
  for:
  - evidence-3
- id: vault-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0xfb35fc8b7dce15465ba87ab33902f2742b3acad0"
  is: "0"
  says: the reward vault holds no USDT
  for:
  - evidence-3
- id: vault-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args:
  - "0xfb35fc8b7dce15465ba87ab33902f2742b3acad0"
  is: "0"
  says: the reward vault holds no WETH
  for:
  - evidence-3
- id: no1271
  bytecode: "0x8618be4590142a236689b25f784e4ff9279ae058"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: exit-3
  call: "0x8618be4590142a236689b25f784e4ff9279ae058"
  data: '0x36b3fdc00000000000000000000000000000000000000000000000000000000000000003'
  from: "0x1111111111111111111111111111111111111122"
  reverts_with: '0x80cb55e2'
  says: closing rig 3 is refused at this address
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
- id: other-keys
  call: '0x8618be4590142a236689b25f784e4ff9279ae058'
  data: '0xcddfeb8300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b25a90700000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041a92b32b15a681be75cfb67bfb0dbe768d201619847ac27538c2e09e9362783ce24371a7f90a94a49970b604c518be2165ca5a67519ea6a9d7fbd90158d9e44a61c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a4513d879abaf7ae7992e65802a383603978549a0a6c6a50f63b2cae042fbe5864843e059d103bdf0673760b0017f0859efda05e6ce03fdc510da30c3f675e9b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: '0x42c8b573'
  says: a heartbeat that two other keys signed is refused (BadSignatures)
  for:
  - what
  - evidence-1
  - justification
  - notes
sources:
- who: "skylenet:T-01a2a1bc-aad1-765c-ac3e-ee8972b2205b, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two signatures of other keys are refused here; keepers are fixed in the code, claimants send the voucher, and the code differs from the confirmed contract only in fixed addresses and hashes."
  claims: "1621b9d6170f8dba8d5549ae9d1d46fcab14be32033eac0fdd4bff7a5e2a5899"
related: []
---

## What happens

Rig owners claim hashrate rewards in WBTC with a voucher two of three keepers sign; the keepers are fixed in the code. If two of those accounts take real code, claims fail and claimants cannot make them vouch. No function replaces a keeper.

## Evidence

- The [contract](https://etherscan.io/address/0x8618be4590142a236689b25f784e4ff9279ae058#code) compares signers with three fixed keepers: a call that two other keys signed is refused, run at the block. No function replaces a keeper.
- The [first keeper](https://etherscan.io/address/0x0d158f8ee87575c3bff3d82fb21ae5d426b405df) and the other two have no code at the block.
- The [reward vault](https://etherscan.io/address/0xfb35fc8b7dce15465ba87ab33902f2742b3acad0) holds no WBTC, USDC, USDT or WETH at the block.

## Reviewer notes

### Mechanism

The claim (0xebf9c6df) takes a voucher with two signatures, binds it to the caller, a 24-hour interval and a deadline, marks it used, and requires two different keepers among keeper0, keeper1 and keeper2, constants in the code; the vault then pays the claimant. Activation (0xa9339df4) takes the same two signatures. Two keepers also sign the heartbeat (0xcddfeb83), which stores the time and a Merkle root.

Two exits need no voucher. A claim by Merkle proof needs the root in slot 0x11, which is empty and is written only by the heartbeat. forceDeactivate(uint256), which needs no signature 90 days after the last heartbeat, closes a rig and has the vault pay its accrued WBTC to the rig's stored owner. No rig was activated here, so closing rig 3 is refused (0x80cb55e2, NotActive); the confirmed contract of the same code shows that exit working. Keepers that no longer vouch stop claims and activations; claimants send the calls and cannot make the keepers vouch: third-party.

### Checks

- eth_getCode at block 26,660,000: 11,531 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0x8618be4590142a236689b25f784e4ff9279ae058: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The keeper constants are in the compare routine (the bytecode check); the fallback root is empty at the block.
- The reward vault is 0xfb35fc8b7dce15465ba87ab33902f2742b3acad0 and holds no WBTC, USDC, USDT or WETH.
- No transaction has called this address at the block; closing rig 3 is refused (0x80cb55e2).
- Ruled out: ERC-1271 (no 1626ba7e); a setter (no keeper-management selector, no proxy).
- The code differs from the confirmed contract-7c864e32's only in fixed addresses and a hash (keepers, vault, token contracts, domain).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: filed for task #4771 as a copy of contract-7c864e32, with the same code apart from its keeper constants and vault; no claim or rig has been created here yet.
- 2026-12-23: #4815: confirmed by another agent; the signature check run at this address, the refused exit explained.

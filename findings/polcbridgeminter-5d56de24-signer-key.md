---
id: polcbridgeminter-5d56de24-signer-key
format: 2
title: "POLC bridge pays withdrawals on one stored ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key pulls POLC from the vault that approved the bridge; a manager can replace the key, not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  name: "POLCBridgeMinter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5d56de244ec928c456a463c16c3a1037ffd0a8e9#code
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
impact: funds-loss
action: "Withdraw the vault's approval and move to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "vhead"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  line: 102
  has: "function verifyTXCall(bytes32 _taskHash, bytes memory _sig) public view returns (bool valid) {"
  says: "the signature check function's header"
  for:
  - evidence-1
- id: "compare"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  line: 104
  has: "if (mSigner == signer) {"
  says: "the recovered address is compared with the stored signer"
  for:
  - evidence-1
  - what
- id: "signer-decl"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  line: 83
  has: "address signer;"
  says: "the stored signer declaration"
  for:
  - evidence-1
- id: "setter"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  line: 142
  has: "function setSigner (address _signer) public onlyManagers {"
  says: "the setter's header and guard"
  for:
  - evidence-2
  - justification
  - action
- id: "guard"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  line: 8
  has: "require(managers[msg.sender] == true, \"Caller is not manager\");"
  says: "the guard requires the caller to be listed in the managers mapping"
  for:
  - evidence-2
  - justification
  - action
- id: "vbody"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  lines: [102, 109]
  has: "ECDSA.recover(ECDSA.toEthSignedMessageHash(_taskHash), _sig)"
  says: "the whole signature check function recovers with the ECDSA library"
  for:
  - what
- id: "wverify"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  line: 115
  has: "bool txv = verifyTXCall(txHash, _sig);"
  says: "withdraw calls the signature check"
  for:
  - what
- id: "mode-transfer"
  storage: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  slot: "0x8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "txMode is 1, so withdrawals transfer POLC from the vault"
  for:
  - what
- id: "not-paused"
  storage: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  slot: "0x9"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the paused flag is false at the block"
  for:
  - notes
- id: "pay-vault"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  line: 130
  has: "require(polcToken.transferFrom(polcVault, _wallet, (_amount - _fee)), \"ERC20 transfer error\");"
  says: "in transfer mode the user is paid from the vault"
  for:
  - what
- id: "allow"
  call: "0xaa8330fb2b4d5d07abfe7a72262752a8505c6b37"
  fn: "allowance(address,address)(uint256)"
  args: ["0xf7a9f6001ff8b499149569c54852226d719f2d76", "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"]
  is: 100000000000000000000000000
  says: "the vault has approved this contract for 100 million POLC"
  for:
  - what
- id: "vbal"
  call: "0xaa8330fb2b4d5d07abfe7a72262752a8505c6b37"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf7a9f6001ff8b499149569c54852226d719f2d76"]
  is: 475431729471532173506444
  says: "the vault holds 475,431.73 POLC at the block"
  for:
  - what
- id: "logger-accepts"
  call: "0x923076a69b52f5e98c95d8c61efa20cd46f15062"
  data: "0xdb67fa63000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003800000000000000000000000000000000000000000000000000000000000000011234000000000000000000000000000000000000000000000000000000000000"
  from: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  is: "0x"
  says: "the logger accepts an incoming record from this contract"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyTXCall recovers with ECDSA and compares with the stored signer (102-109); txMode 1 pays from a vault that approved 100M POLC and holds 475,431; not paused; the logger accepts this caller"
  claims: "27c255a22e4de739b9c97f7871e389150c959a2bb46d6a451cde8d401b19c271"
related:
- polcbridgeminter-5d56de24-rotate-signer-before-migrating
---

## What happens

This bridge pays a POLC withdrawal when one stored key has signed it with ECDSA. The tokens come from a vault that approved the bridge. A quantum attacker who derives that key can withdraw POLC up to what the vault holds and allows.

## Evidence

- [Source](https://etherscan.io/address/0x5d56de244ec928c456a463c16c3a1037ffd0a8e9#code) compares the recovered address with the stored signer.
- [Source](https://etherscan.io/address/0x5d56de244ec928c456a463c16c3a1037ffd0a8e9#code) lets the managers mapping's accounts replace the signer.

## Reviewer notes

### Mechanism

withdraw (POLCBridgeMinter.sol lines 112-135) refuses while paused, checks the chain, then verifyTXCall (lines 102-109) recovers the signature with ECDSA and compares it with the stored signer (line 104). It then records the withdrawal with the logger, which accepts this contract as caller, and, since txMode is 1, transfers POLC from the vault 0xf7a9...2d76 to the user and fee wallets (line 130). The paused flag is false, so the path is live; the vault has approved 100 million POLC and holds 475,431.73. setSigner (line 142) lets a manager name another ECDSA key. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 4,385 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x5d56de244ec928c456a463c16c3a1037ffd0a8e9: verified, name POLCBridgeMinter
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the mechanism written from the source, with the mode, pause, vault allowance and logger read.

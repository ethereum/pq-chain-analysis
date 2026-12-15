---
id: polcbridgeminter-40db2fd7-rotate-signer-before-migrating
format: 2
title: POLC bridge withdrawals stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; a manager can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40db2fd7d8501667029466ec93149cc45dc7a0fb'
  name: POLCBridgeMinter
  code: verified
  code_url: https://etherscan.io/address/0x40db2fd7d8501667029466ec93149cc45dc7a0fb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the bridge signer with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: rec
  source: '0x40db2fd7d8501667029466ec93149cc45dc7a0fb'
  file: POLCBridgeMinter.sol
  line: 101
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover builtin
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x40db2fd7d8501667029466ec93149cc45dc7a0fb'
  file: POLCBridgeMinter.sol
  lines:
  - 138
  - 139
  has: if (mSigner == signer) {
  says: verifyTXCall compares the recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0x40db2fd7d8501667029466ec93149cc45dc7a0fb'
  file: POLCBridgeMinter.sol
  lines:
  - 154
  - 155
  has: require (txv == true, "Invalid signature");
  says: withdraw requires the signature to match
  for:
  - evidence-1
  - what
- id: pay
  source: '0x40db2fd7d8501667029466ec93149cc45dc7a0fb'
  file: POLCBridgeMinter.sol
  line: 169
  has: polcToken.transferFrom(polcVault, _wallet, (_amount - _fee))
  says: in transfer mode the user is paid from the vault
  for:
  - what
- id: setsigner
  source: '0x40db2fd7d8501667029466ec93149cc45dc7a0fb'
  file: POLCBridgeMinter.sol
  lines:
  - 183
  - 186
  has: function setSigner (address _signer) public onlyManagers {
  says: a manager can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x40db2fd7d8501667029466ec93149cc45dc7a0fb'
  slot: 3
  is: '0x00000000000000000000000040539c911256a244189bd0e829aeb3981c4d3fa4'
  says: the stored signer is 0x4053...3fa4
  for:
  - what
- id: signercode
  code: '0x40539c911256a244189bd0e829aeb3981c4d3fa4'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: mode
  storage: '0x40db2fd7d8501667029466ec93149cc45dc7a0fb'
  slot: 8
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'txMode is 1: withdrawals transfer from the vault'
  for:
  - what
- id: allow
  call: '0xaa8330fb2b4d5d07abfe7a72262752a8505c6b37'
  fn: allowance(address,address)(uint256)
  args:
  - '0xf7a9f6001ff8b499149569c54852226d719f2d76'
  - '0x40db2fd7d8501667029466ec93149cc45dc7a0fb'
  is: '50000000000000000000000000'
  says: the vault has approved this contract for 50 million POLC
  for:
  - what
- id: vbal
  call: '0xaa8330fb2b4d5d07abfe7a72262752a8505c6b37'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf7a9f6001ff8b499149569c54852226d719f2d76'
  is: '475431729471532173506444'
  says: the vault holds about 475,432 POLC
  for:
  - what
- id: logger
  call: '0x303baa0ef71f1882ed0ca7abe296a642f62ddf02'
  data: '0xdb67fa63000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003800000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111'
  from: '0x40db2fd7d8501667029466ec93149cc45dc7a0fb'
  is: 0x
  says: the logger accepts incoming() from this contract
  for:
  - what
- id: mgr
  call: '0x40db2fd7d8501667029466ec93149cc45dc7a0fb'
  fn: managers(address)(bool)
  args:
  - '0x00d6e1038564047244ad37080e2d695924f8515b'
  is: 'true'
  says: the platform wallet 0x00d6...515b is a manager
  for:
  - action
- id: mgrnonce
  nonce: '0x00d6e1038564047244ad37080e2d695924f8515b'
  is: 607
  says: the manager account has sent 607 transactions, so its key is live
  for:
  - action
- id: mgrok
  call: '0x40db2fd7d8501667029466ec93149cc45dc7a0fb'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x00d6e1038564047244ad37080e2d695924f8515b'
  is: 0x
  says: setSigner succeeds from the manager
  for:
  - action
  - evidence-2
  - justification
  - what
- id: otherno
  call: '0x40db2fd7d8501667029466ec93149cc45dc7a0fb'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Caller is not manager
  says: setSigner reverts from anyone else
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-40db2fd7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: POLC bridge minter: withdraw pays only when the signature recovers to one stored signer (no code,
    never sent a transaction); a live manager (607 transactions) can replace it with setSigner. The path is open
    (transfer mode, vault approval, logger accepts calls). A migration notice: LOW re-rated INFORMATIONAL. Not PQ-15:
    the user deposits before the signature exists, and managers can already void outstanding signatures without
    migrating and re-sign the same withdrawal (the logger''s completion flag blocks replays). The refuter agreed,
    with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: PQ-17 holds: withdraw requires ecrecover == stored signer (POLCBridgeMinter.sol:101,139,155), setSigner is onlyManagers (183) with a live EOA manager; no ERC-1271, other function or card for this address."
  claims: "f298886a646c214d8a584578027060d7f7d4fae7b541c8706473172f417ab4ad"
related: []
---

## What happens

This bridge pays a POLC withdrawal only if its signature recovers to the stored signer. If the signer's account takes real code, withdrawals stop until a manager sets a new key; an EIP-7702 delegation keeps working. It pays from a vault that approved it 50 million POLC and holds about 475,432 POLC.

## Evidence

- [withdraw](https://etherscan.io/address/0x40db2fd7d8501667029466ec93149cc45dc7a0fb#code) recovers the signature with ecrecover and requires it to match the stored signer.
- [setSigner](https://etherscan.io/address/0x40db2fd7d8501667029466ec93149cc45dc7a0fb#code) lets any manager replace the signer key.

## Reviewer notes

### Mechanism

withdraw (lines 147-175) hashes the withdrawal fields, and verifyTXCall (137-144) recovers the eth-signed hash with the ECDSA library, whose recover calls the ecrecover builtin (101) and compares the result with the stored signer (slot 3, 0x4053...3fa4, no code, nonce 0). withdraw requires a match (155), then calls the logger (which accepts this contract as caller) and, since txMode is 1 (slot 8), transfers POLC from the vault 0xf7a9...2d76 to the user and fee wallets. setSigner (183-186, onlyManagers) replaces the signer; the platform wallet 0x00d6...515b is a manager, an EOA with nonce 607, and a simulated setSigner from it succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verifyTXCall only compares the recovered address with the stored signer (137-144).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a voided voucher (rated): a withdrawal signature is issued by the bridge's own signer, and managers can set a new key and sign again, so the user's claim is not lost; this is the operator-key notice.
- Ruled out: a closed path: txMode is 1, the vault's allowance and balance cover withdrawals, the logger accepts calls from this contract, and the signer is set; nothing called the contract in the 90 days to the block, but the path is open.
- Ruled out: a direct path without a signature: no other function moves POLC; managers only change settings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

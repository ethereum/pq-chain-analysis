---
id: claimer-df818e63-rotate-signer-before-migrating
format: 2
title: Claimer ignores its oracle's signed prices if that key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed prices stop counting only if the oracle key's account takes real code; an admin can add a
  new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf818e63341767d5f5a9827088f1892e9c604a2d'
  name: Claimer
  project: mimic-fi
  code: verified
  code_url: https://etherscan.io/address/0xdf818e63341767d5f5a9827088f1892e9c604a2d#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new oracle signer with setOracleSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdf818e63341767d5f5a9827088f1892e9c604a2d'
  file: '@mimic-fi/v2-smart-vaults-base/contracts/actions/OracledAction.sol'
  line: 117
  has: signer = ecrecover(message, v, r, s);
  says: the feed signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdf818e63341767d5f5a9827088f1892e9c604a2d'
  file: '@mimic-fi/v2-smart-vaults-base/contracts/actions/OracledAction.sol'
  line: 93
  has: if (signer != address(0) && isOracleSigner(signer)) {
  says: a feed is used only when the recovered address is a stored oracle signer
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0xdf818e63341767d5f5a9827088f1892e9c604a2d'
  file: '@mimic-fi/v2-smart-vaults-base/contracts/actions/OracledAction.sol'
  line: 103
  has: return smartVault.getPrice(base, quote);
  says: without a valid signed feed the price comes from the smart vault's oracle
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdf818e63341767d5f5a9827088f1892e9c604a2d'
  file: '@mimic-fi/v2-smart-vaults-base/contracts/actions/OracledAction.sol'
  lines:
  - 56
  - 58
  has: 'success = allowed ? signers.add(signer) : signers.remove(signer);'
  says: setOracleSigner adds or removes an oracle signer, for an authorized caller
  for:
  - action
  - evidence-2
  - justification
- id: claim
  source: '0xdf818e63341767d5f5a9827088f1892e9c604a2d'
  file: contracts/actions/claim/Claimer.sol
  line: 65
  has: smartVault.call(protocolFeeWithdrawer, _buildData(token, amount), 0, new bytes(0));
  says: call() has the smart vault withdraw the collected protocol fees
  for:
  - what
- id: threshold
  source: '0xdf818e63341767d5f5a9827088f1892e9c604a2d'
  file: contracts/actions/claim/Claimer.sol
  line: 62
  has: _validateThreshold(token, amount);
  says: the claimed amount is priced against a threshold
  for:
  - what
- id: signers
  call: '0xdf818e63341767d5f5a9827088f1892e9c604a2d'
  fn: getOracleSigners()(address[])
  is:
  - '0xb3afb6db38a8e72905165c1fbb96772e63560790'
  says: one oracle signer is stored
  for:
  - action
  - what
- id: signer-eoa
  code: '0xb3afb6db38a8e72905165c1fbb96772e63560790'
  is: empty
  says: the oracle signer's account has no code at the block
  for:
  - notes
- id: admin-auth
  call: '0xdf818e63341767d5f5a9827088f1892e9c604a2d'
  fn: isAuthorized(address,bytes4)(bool)
  args:
  - '0x5b0b6f2ffe9c81f36eb5477b28d2be3699d48d79'
  - '0xaa6212b8'
  is: true
  says: this account may call setOracleSigner
  for:
  - action
  - evidence-2
  - justification
- id: admin-eoa
  code: '0x5b0b6f2ffe9c81f36eb5477b28d2be3699d48d79'
  is: empty
  says: the authorized account has no code
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0x5b0b6f2ffe9c81f36eb5477b28d2be3699d48d79'
  min: 277
  says: the authorized account has sent transactions
  for:
  - evidence-2
- id: dormant
  call: '0x94dd9c6152a2a0bbcb52d3297b723a6f01d5f9f7'
  fn: isAuthorized(address,bytes4)(bool)
  args:
  - '0xdf818e63341767d5f5a9827088f1892e9c604a2d'
  - '0xcc58002c'
  is: false
  says: the smart vault does not let this Claimer use call() at the block
  for:
  - what
- id: reopen-vault
  call: '0x94dd9c6152a2a0bbcb52d3297b723a6f01d5f9f7'
  fn: isAuthorized(address,bytes4)(bool)
  args:
  - '0x17b198f1ba26daa9d1fba35a51b807e091769af9'
  - '0x933f0f3c'
  is: true
  says: the permissions manager may grant permissions on the vault
  for:
  - what
- id: reopen-manager
  call: '0x17b198f1ba26daa9d1fba35a51b807e091769af9'
  fn: isAuthorized(address,bytes4)(bool)
  args:
  - '0x5b0b6f2ffe9c81f36eb5477b28d2be3699d48d79'
  - '0xa207b336'
  is: true
  says: the admin account may run the permissions manager's execute
  for:
  - what
- id: team
  source: '0xdf818e63341767d5f5a9827088f1892e9c604a2d'
  file: contracts/actions/claim/Claimer.sol
  line: 20
  has: import '@mimic-fi/v2-smart-vaults-base/contracts/actions/OracledAction.sol';
  says: the verified source builds on Mimic's own smart-vault libraries
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-df818e63, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Mimic Claimer that prices protocol fees with feeds signed by a stored oracle signer (ecrecover
    in _getPrice, then a lookup in the signer set); if the signer''s account takes real code its feeds are ignored
    and the smart vault''s own oracle prices instead. An admin account without code can add a signer with setOracleSigner.
    The claim path is dormant at the block (the vault does not authorize this Claimer) but the admin can restore
    it. PQ-17 migration notice, re-rated from LOW to INFORMATIONAL; the fix is to add a new signer before the current
    one migrates. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OracledAction.sol:93,117 trusts only ecrecover'd stored signers (one EOA key) with vault-oracle fallback at :103; setOracleSigner is auth-gated and 0x5b0b... is authorized"
  claims: "9b8c80ec066357826f189549cf3167befa3f61771972a885b75ae4837ada5aa1"
related: []
---

## What happens

The Claimer moves protocol fees into a Mimic smart vault and prices them with feeds signed by a stored key. If that key's account takes real code, its feeds are ignored and the vault's own oracle prices instead. At the block the vault does not allow its claims; an admin key can restore that.

## Evidence

- [_getPrice](https://etherscan.io/address/0xdf818e63341767d5f5a9827088f1892e9c604a2d#code) recovers the feed signer with ecrecover and uses the feed only if that address is a stored oracle signer.
- [setOracleSigner](https://etherscan.io/address/0xdf818e63341767d5f5a9827088f1892e9c604a2d#code) adds or removes a signer; an account without code holds that right at the block.

## Reviewer notes

### Mechanism

call(token) (Claimer.sol 56-67) checks the claimable amount against a threshold (line 62) and pays the relayer's gas, both priced through _getPrice. OracledAction._getPrice (lines 90-104) reads feeds and a (v,r,s) signature from the end of calldata, recovers the signer with ecrecover (line 117) and uses the feed only when the recovered address is in the stored signer set (line 93); otherwise it falls back to smartVault.getPrice (line 103). The set holds one key, 0xb3afb6db38a8e72905165c1fbb96772e63560790, an account without code at the block. setOracleSigner (line 56) is auth-gated; 0x5b0b6f2ffe9c81f36eb5477b28d2be3699d48d79 (no code, nonce 277) is authorized for it. The claim itself goes through smartVault.call, for which the vault 0x94dd9c6152a2a0bbcb52d3297b723a6f01d5f9f7 does not authorize this Claimer at the block; the permissions manager 0x17b198f1ba26daa9d1fba35a51b807e091769af9 may authorize on the vault, and 0x5b0b... may call its execute, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _getPrice has none (lines 90-118); a failed match does not revert, it falls back to the vault's oracle (line 103).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas.
- Ruled out: a closed path: the vault refuses this Claimer's call at the block, but the permissions manager can authorize it again and a live account without code can drive the manager.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

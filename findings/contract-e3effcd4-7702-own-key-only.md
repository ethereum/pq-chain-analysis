---
id: contract-e3effcd4-7702-own-key-only
format: 2
title: 'Account''s own-key signatures stop if it takes this logic as real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe3effcd439906cd61bd666495c01a408dbe62e0e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x72f116ef557fadff18aec2c5c64fd264d0390dcc#code
  proxy_of:
  copies: 4
  family: '0x0c24dc69e7b5cd46df4aae890f458ab6cb36f79fa1adf7d0a3b8cf27cc604fe5'
  upgradeable:
  admin:
value:
  usd: 30
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: onchain
checks:
- id: 'deleg'
  code: '0xe3effcd439906cd61bd666495c01a408dbe62e0e'
  is: 'delegation'
  target: '0x72f116ef557fadff18aec2c5c64fd264d0390dcc'
  says: 'the account''s code is an EIP-7702 delegation to 0x72f116ef557fadff18aec2c5c64fd264d0390dcc'
  for:
  - what
  - justification
  - evidence-3
- id: 'nonce'
  nonce: '0xe3effcd439906cd61bd666495c01a408dbe62e0e'
  is: 39
  says: 'the account''s nonce is 39'
  for:
  - evidence-3
- id: 'bal'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0xe3effcd439906cd61bd666495c01a408dbe62e0e']
  is: '21135175330593283'
  says: 'the account holds 21135175330593283 wei of ETH'
  for:
  - evidence-3
- id: 'signed'
  tx: '0x7cf9eb5fcc3f122ec205b405d6f80b750d2a37968cf73127a623411114b5da08'
  to: '0xe3effcd439906cd61bd666495c01a408dbe62e0e'
  ok: true
  says: 'a relayer''s call of the signed path 0x39b86cf8 on the account succeeded'
  for:
  - what
  - evidence-1
  - justification
- id: 'sel'
  bytecode: '0x72f116ef557fadff18aec2c5c64fd264d0390dcc'
  has: '39b86cf8'
  says: 'the delegate dispatches the signed path 0x39b86cf8'
  for:
  - evidence-2
- id: 'no1271'
  selector: '0x72f116ef557fadff18aec2c5c64fd264d0390dcc'
  fn: 'isValidSignature(bytes32,bytes)'
  absent: true
  says: 'the delegate has no ERC-1271 function'
  for:
  - evidence-2
  - notes
- id: 'eip'
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - what
  - justification
  - action
- id: 'eip3607'
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
  - notes
sources:
  - who: "skylenet:01a26141-617a-72c1-8f0c-f924eb7e9138"
    date: 2026-12-10
    by: ai-assisted
    verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-checked: signature gate, self-call guards, nonce consumption, dead sweep, and the value in wei all match the disassembly and the replayed tx."
  claims: "5d52c6f72f4392a418a1f29296fa90c9392469e2a10d448364cf6dd11c3f8372"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. A relayer may run its signed batch only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- A relayer's [call](https://etherscan.io/tx/0x7cf9eb5fcc3f122ec205b405d6f80b750d2a37968cf73127a623411114b5da08) of the signed batch succeeded; its ecrecover returned the account itself.
- The [delegate](https://etherscan.io/address/0x72f116ef557fadff18aec2c5c64fd264d0390dcc#code) is unverified bytecode with no ERC-1271 function and no stored signer.
- The [account](https://etherscan.io/address/0xe3effcd439906cd61bd666495c01a408dbe62e0e) delegates to this code, has nonce 39 and holds 21135175330593283 wei of ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x72f116ef. Its 0x39b86cf8, 0x653ce021 and 0x87b1fb43 entry points take a batch and a 65-byte signature; the recovered signer must be the account itself, and a relayer's replayed call of 0x39b86cf8 recovered to 0xe3effcd4 (the account) before the batch ran. 0x34fcd5be runs a batch only for the account: its handler is guarded by CALLER == the account, so only a self-call can run it, and the signed entries consume nonce slot 0 by SSTORE after the signature check. 0x2bce68d2 invalidates nonces only for a self-call. 0x62c06767's handler checks an unconditional zero constant and reverts with Unauthorized, so it never moves anything. Signatures are EIP-712 digests (0x1901, domain separator with the account and chain id embedded); the recover helper rejects an s value at or above half the curve order and returns the recovered address for the compare. No ERC-1271 selector and no owner or signer getter exist. Under EIP-8151 a delegation keeps recovering; as real code ecrecover returns nothing for it, and EIP-3607 stops it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x72f116ef557fadff18aec2c5c64fd264d0390dcc)
- Sourcify/Blockscout for the account and the delegate: not verified
- value at block 26,590,000: 21135175330593283 wei of ETH + 0 priced tokens = $30
- Accounts delegated to this code at block 26,590,000: 5 (XATU code diffs from block 26,438,999, each account's latest delegation)
- Replayed 0x7cf9eb5fcc3f122ec205b405d6f80b750d2a37968cf73127a623411114b5da08 with cast run -t --quick: its ecrecover returned 0xe3effcd439906cd61bd666495c01a408dbe62e0e, then the call executed
- Disassembled the delegate's runtime at block 26,590,000: 0x39b86cf8, 0x653ce021 and 0x87b1fb43 verify an EIP-712 signature whose recovered address must equal the account's own address (the constant embedded in the code) before the batch runs; 0x34fcd5be and 0x2bce68d2 are guarded by CALLER == the account; the signed entries consume nonce slot 0 by SSTORE after the signature check; 0x62c06767's handler always reverts Unauthorized
- Ruled out: an ERC-1271 function (selector absent) and a stored signer in the delegate's dispatch

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: confirmed by parithosh:01a25fd0-9680 (Zhipu GLM): re-read every claim at block 26,590,000 from the delegate's disassembly; the signature gates and self-call guards hold as claimed.
- 2026-12-24: copies 5 -> 4, every account on the delegate at block 26,590,000 (#3670); 1 left out, in another delegate's list.

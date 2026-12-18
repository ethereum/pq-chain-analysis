---
id: walletsimple-584ee92e-wallets-fixed-signers
format: 2
title: Old BitGo-style wallet locks if all three signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: A migrated signer still approves by calling directly; funds lock only once all three signers have
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x584ee92eaced80ca000a0e8ded95fe1ba9782bc3'
  name: WalletSimple
  code: verified
  code_url: https://etherscan.io/address/0x584ee92eaced80ca000a0e8ded95fe1ba9782bc3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have a signer move any funds to a wallet with changeable signers before all three signer accounts take real
  code.
evidence_level: source
checks:
- id: fixed-signers
  source: '0x584ee92eaced80ca000a0e8ded95fe1ba9782bc3'
  file: WalletSimple.sol
  line: 134
  has: signers = allowedSigners;
  says: the signers are set once in the constructor
  for:
  - action
  - justification
  - what
  - whose
- id: onlysigner
  source: '0x584ee92eaced80ca000a0e8ded95fe1ba9782bc3'
  file: WalletSimple.sol
  lines:
  - 155
  - 160
  has: if (!isSigner(msg.sender)) {
  says: sendMultiSig requires the caller to be a signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x584ee92eaced80ca000a0e8ded95fe1ba9782bc3'
  file: WalletSimple.sol
  line: 335
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notself
  source: '0x584ee92eaced80ca000a0e8ded95fe1ba9782bc3'
  file: WalletSimple.sol
  lines:
  - 294
  - 297
  has: if (otherSigner == msg.sender) {
  says: the recovered signer must differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: signers0
  call: '0x584ee92eaced80ca000a0e8ded95fe1ba9782bc3'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xbc66cd8986c333232d59d5dd23edbe7a0ff0f97b'
  says: the first of three fixed signers
  for:
  - what
  - whose
- id: signers1
  call: '0x584ee92eaced80ca000a0e8ded95fe1ba9782bc3'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x8545ea6d51bab7e2d632288a2ab322a095c90c1c'
  says: the second signer
  for:
  - what
- id: signers2
  call: '0x584ee92eaced80ca000a0e8ded95fe1ba9782bc3'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xa375b93c74707c9faf5463bc581333a7759992cf'
  says: the third signer
  for:
  - what
- id: s0
  code: '0xbc66cd8986c333232d59d5dd23edbe7a0ff0f97b'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: s1
  code: '0x8545ea6d51bab7e2d632288a2ab322a095c90c1c'
  is: empty
  says: signer 2 has no code
  for:
  - what
- id: s2
  code: '0xa375b93c74707c9faf5463bc581333a7759992cf'
  is: empty
  says: signer 3 has no code
  for:
  - what
- id: no-1271
  bytecode: '0x584ee92eaced80ca000a0e8ded95fe1ba9782bc3'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x584ee92eaced80ca000a0e8ded95fe1ba9782bc3'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: seq
  call: '0x584ee92eaced80ca000a0e8ded95fe1ba9782bc3'
  fn: getNextSequenceId()(uint256)
  is: '9'
  says: the wallet has spent with sequence ids up to 8
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-584ee92e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An old BitGo WalletSimple: a payout needs one of three signers, fixed in the constructor, to
    call it and a second, different signer''s ECDSA signature; no setter changes the signers and there is no ERC-1271
    path. Re-rated from HIGH to INFORMATIONAL (PQ-17, migration notice): a signer whose account takes real code
    can still be the caller, so funds lock only once all three signers have real code. The fix is a signer moving
    funds to a wallet with changeable signers first; safe mode is off, so any destination works. It holds 0 ETH
    and nothing called it in 90 days. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact holds on the node. The verified WalletSimple source shows sendMultiSig requires a signer as caller and recovers a second, different signer by ECDSA; the signers are set only in the constructor and there is no ERC-1271 path. A migrated signer can still call, so funds lock only when all three migrate: a migration notice (INFORMATIONAL, PQ-17) as AGENTS.md rules."
  claims: "3e2a3ccefc13b31885945e77fadd8900d39b7ec64e278abdd21e6ba244c98399"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose and a signer sends: sendMultiSig and sendMultiSigToken accept only a signer as caller (WalletSimple.sol:155-160,198,230), and a signer whose account has real code can still be that caller with no signature; the co-signer's wallet vouches for its signature from its own code, called first in the same transaction by the calling signer, before the ecrecover check (WalletSimple.sol:290-294,335); outgoing ETH uses call.value with all gas (WalletSimple.sol:205), and signers are fixed in the constructor (WalletSimple.sol:134)."
related: []
---

## What happens

This wallet holds no ETH and pays out when one of three fixed signers calls it and a second signer approves by ECDSA signature. A signer with real code can still call; funds lock once all three take real code. An EIP-7702 delegation keeps working.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0x584ee92eaced80ca000a0e8ded95fe1ba9782bc3#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

## Reviewer notes

### Mechanism

sendMultiSig and sendMultiSigToken (lines 191-240) carry onlySigner (lines 155-160), so msg.sender must be one of the three signers stored once by the constructor (line 134); no function writes signers again. verifyMultiSig (lines 266-300) recovers a second signer with ecrecover (line 335), requires it to be a signer and different from the caller (lines 290-297). Under EIP-8151 a signer whose account takes real code is no longer recovered, but it can still be the caller with an unmigrated signer's signature. Once all three signer accounts have real code, no pair can send ETH or tokens and the wallet locks. flushForwarderTokens needs only a signer as caller, but it only moves tokens into this wallet. At the block all three signers have no code, safeMode is off, and the next sequence id is 9.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the runtime code has no isValidSignature selector 0x1626ba7e.
- Ruled out: a replaceable signer set: signers is assigned only in the constructor (line 134).
- Ruled out: a payout by direct call alone: the recovered signer must differ from the caller (lines 294-297).
- Ruled out: a fault under EIP-8151 with nobody migrating: ecrecover is called through Solidity with all gas forwarded, no fixed gas amount; no replay is listed for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

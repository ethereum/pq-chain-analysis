---
id: walletsimple-30b71d01-wallets-fixed-signers
format: 2
title: BitGo-style wallet locks once all three fixed signers take real code
status: confirmed
severity: INFORMATIONAL
justification: A signer with real code still approves by calling the wallet; funds lock only once all three signers
  have real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  name: WalletSimple
  code: verified
  code_url: https://etherscan.io/address/0x30b71d015f60e2f959743038ce0aaec9b4c1ea44#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Have a signer move any funds to a wallet with replaceable signers before the last of the three signer accounts
  takes real code.
evidence_level: executed
checks:
- id: fixed-signers
  source: '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  file: WalletSimple.sol
  line: 134
  has: signers = allowedSigners;
  says: the signers are set once in the constructor
  for:
  - action
  - justification
- id: onlysigner
  source: '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  file: WalletSimple.sol
  lines:
  - 155
  - 156
  has: if (!isSigner(msg.sender)) {
  says: the send functions require the caller to be a signer
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  file: WalletSimple.sol
  line: 335
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer is recovered with ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: issigner
  source: '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  file: WalletSimple.sol
  line: 290
  has: if (!isSigner(otherSigner)) {
  says: the recovered address must be a signer
  for:
  - justification
  - what
- id: notself
  source: '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  file: WalletSimple.sol
  line: 294
  has: if (otherSigner == msg.sender) {
  says: the recovered signer must differ from the caller
  for:
  - evidence-2
  - justification
  - what
- id: slen
  storage: '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - what
- id: s0
  call: '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x833ed24c21cc3165956cc7fad9f31ec1bb2a049f'
  says: signer 0
  for:
  - action
- id: s1
  call: '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x0c3335265c25e85ca30da24d2d07f24c713a6fce'
  says: signer 1
  for:
  - action
- id: s2
  call: '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x53a152f6b91ef9e310c993c05a20ab9d0d9559f9'
  says: signer 2
  for:
  - action
- id: s3
  call: '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: c0
  code: '0x833ed24c21cc3165956cc7fad9f31ec1bb2a049f'
  is: empty
  says: signer 0 has no code
  for:
  - notes
- id: c1
  code: '0x0c3335265c25e85ca30da24d2d07f24c713a6fce'
  is: empty
  says: signer 1 has no code
  for:
  - notes
- id: c2
  code: '0x53a152f6b91ef9e310c993c05a20ab9d0d9559f9'
  is: empty
  says: signer 2 has no code
  for:
  - notes
- id: no1271
  bytecode: '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  is: '1000'
  says: the wallet holds 1,000 wei
  for:
  - what
- id: txcall
  tx: '0x684b720184979b5133defab3b701e7f872f5c8f087935e42677523bc56cf2a79'
  to: '0x30b71d015f60e2f959743038ce0aaec9b4c1ea44'
  ok: true
  says: the replayed payout is a direct call from signer 0 to this wallet
  for:
  - evidence-1
- id: replay-today
  replay: '0x684b720184979b5133defab3b701e7f872f5c8f087935e42677523bc56cf2a79'
  run: eip8151
  ok: true
  says: the payout passes under EIP-8151 when nobody migrates
  for:
  - evidence-1
- id: replay-code
  replay: '0x684b720184979b5133defab3b701e7f872f5c8f087935e42677523bc56cf2a79'
  run: eip8151_signer_code
  ok: false
  says: it reverts once the co-signer has real code
  for:
  - evidence-1
  - what
- id: replay-deleg
  replay: '0x684b720184979b5133defab3b701e7f872f5c8f087935e42677523bc56cf2a79'
  run: eip8151_signer_delegated
  ok: true
  says: it passes when the co-signer only has an EIP-7702 delegation
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-30b71d01, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Verified BitGo-style wallet: no branch skips the co-signer''s ECDSA recovery; signers fixed in
    the constructor; replays pass today, fail once the co-signer has code, pass with a delegation. Re-rated HIGH
    to INFORMATIONAL, PQ-17: locks only once all three signers have real code. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose and a signer sends: sendMultiSig and sendMultiSigToken accept only a signer as caller (WalletSimple.sol:155-160,198,230), and a signer whose account has real code can still be that caller with no signature; the co-signer's wallet vouches for its signature from its own code, called first in the same transaction by the calling signer, before the ecrecover check (WalletSimple.sol:290-294,335); outgoing ETH uses call.value with all gas (WalletSimple.sol:205), and signers are fixed in the constructor (WalletSimple.sol:134)."
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves; it holds 1,000 wei. A signer with real code can still call but no longer co-sign, so funds lock only once all three have real code. An EIP-7702 delegation keeps working.

## Evidence

- [A real payout](https://etherscan.io/tx/0x684b720184979b5133defab3b701e7f872f5c8f087935e42677523bc56cf2a79) reverts on a fork once its co-signer has real code, and passes with a delegation.
- [sendMultiSig](https://etherscan.io/address/0x30b71d015f60e2f959743038ce0aaec9b4c1ea44#code) requires a signer as caller and recovers a different second signer with ecrecover.

## Reviewer notes

### Mechanism

sendMultiSig and sendMultiSigToken carry onlySigner (lines 155-156): msg.sender must be in the signers array, set once in the constructor (line 134) with no setter. verifyMultiSig recovers the second signature with ecrecover (line 335), requires it to be a signer (line 290) and to differ from msg.sender (line 294). Under EIP-8151 a signer whose account has real code can no longer be the recovered co-signer, but it can still be the caller with another signer's signature. The wallet has three signers (slot 0 = 3); once all three have real code no pair can pay out. The replayed sendMultiSig (signer 0 calls, signer 1 co-signs) is a direct call to this wallet and the only signature check in it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the same act by a direct call alone: every payout also needs a recovered ECDSA signature from a different signer (line 294), so this is not a lost shortcut.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector.
- Ruled out: a replaceable signer set: signers are written only in the constructor (line 134).
- Ruled out: a fixed gas amount: the recovery uses the ecrecover builtin with all remaining gas; the replay passes under EIP-8151 when nobody migrates.
- Ruled out: signers already with code: all three signer accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

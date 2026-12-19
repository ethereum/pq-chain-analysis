---
id: contract-b709d82f-wallets-fixed-signers
format: 2
title: Hot wallet stops paying out once all three signers move to real code
status: candidate
severity: INFORMATIONAL
justification: A migrated signer can still call; payouts stop only once all three signers have real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb709d82f0706476457ae6bad7c3534fbf424382c'
  label: 'Panda.Exchange 2: Hot Wallet'
  code: bytecode
  code_url: https://etherscan.io/address/0xb709d82f0706476457ae6bad7c3534fbf424382c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have a signer move anything this wallet receives to a wallet with replaceable signers before all three take
  real code.
evidence_level: bytecode
checks:
- id: onlysigner
  bytecode: '0xb709d82f0706476457ae6bad7c3534fbf424382c'
  has: 6107e633610ad5565b1515
  says: sendMultiSig requires isSigner(msg.sender) before anything else (0x7de)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  bytecode: '0xb709d82f0706476457ae6bad7c3534fbf424382c'
  has: 600160009054906101000a900460ff168015610cd55750610cd387610ad5565b155b15610cdf57600080fd5b42841015610cec57600080fd5b610cf583610e1c565b610cfe81610ad556
  says: verifyMultiSig checks safe mode, expiry and the sequence id, then calls isSigner on the recovered address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xb709d82f0706476457ae6bad7c3534fbf424382c'
  has: 60206040516020810390808403906000865af1
  says: the signature is recovered by a call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: notcaller
  bytecode: '0xb709d82f0706476457ae6bad7c3534fbf424382c'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610d4257600080fd
  says: the recovered signer must differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb709d82f0706476457ae6bad7c3534fbf424382c'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: signer-0
  call: '0xb709d82f0706476457ae6bad7c3534fbf424382c'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x6D0953a025317f553C10bB921754fCf18dCDfCb5'
  says: first signer
  for:
  - action
  - evidence-2
  - what
- id: signer-1
  call: '0xb709d82f0706476457ae6bad7c3534fbf424382c'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xc005BC722F35d12C9ed02492BCd754CFAbe64c71'
  says: second signer
  for:
  - action
  - evidence-2
  - what
- id: signer-2
  call: '0xb709d82f0706476457ae6bad7c3534fbf424382c'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x70208502C5EFdd459A25ceE2d6D46780b643f27B'
  says: third signer
  for:
  - action
  - evidence-2
  - what
- id: signer-3
  call: '0xb709d82f0706476457ae6bad7c3534fbf424382c'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - evidence-2
  - what
- id: code-0
  code: '0x6d0953a025317f553c10bb921754fcf18dcdfcb5'
  is: empty
  says: first signer has no code
  for:
  - evidence-2
- id: code-1
  code: '0xc005bc722f35d12c9ed02492bcd754cfabe64c71'
  is: empty
  says: second signer has no code
  for:
  - evidence-2
- id: code-2
  code: '0x70208502c5efdd459a25cee2d6d46780b643f27b'
  is: empty
  says: third signer has no code
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb709d82f0706476457ae6bad7c3534fbf424382c'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: seq-old
  storage: '0xb709d82f0706476457ae6bad7c3534fbf424382c'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000016'
  at: 15000000
  says: the lowest recent sequence id, which the next payout overwrites, is 22 at block 15,000,000
  for:
  - what
- id: seq-now
  storage: '0xb709d82f0706476457ae6bad7c3534fbf424382c'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000016'
  says: it is still 22 at the block, so no payout has run in between
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-b709d82f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo WalletSimple-style 2-of-3 wallet: a signer calls and a different signer''s ECDSA
    signature is recovered with all gas, and nothing replaces the signers (the only writes are safe mode and the
    sequence ids). It stops paying out only once all three signer accounts take real code: a migration notice, INFORMATIONAL
    (was HIGH), PQ-17, impact liveness. It holds no ETH or priced tokens; its 233 forwarders were not read. No payout
    since block 15M (slot 3 unchanged). The refuter agreed.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlysigner, verify, recover and notcaller show a signer caller plus a second signer's ECDSA signature; signer reads show three code-less signers"
  claims: "95b0d30ee054312df97832871785cc67da9d5d183aa30a87bfc2706206c9349c"
related: []
---

## What happens

This 2-of-3 wallet pays out only when one of its three signers calls it with an ECDSA signature of a second signer. It holds no ETH, and no payout has run since block 15,000,000. Once all three signer accounts have real code, payouts stop; an EIP-7702 delegation still works.

## Evidence

- The [wallet's code](https://etherscan.io/address/0xb709d82f0706476457ae6bad7c3534fbf424382c#code) requires a signer as caller and recovers a second, different signer with ecrecover.
- Its [three signers](https://etherscan.io/address/0xb709d82f0706476457ae6bad7c3534fbf424382c#readContract) are accounts without code at the block.

## Reviewer notes

### Mechanism

Unverified runtime, read from the disassembly (BitGo WalletSimple layout: signers array in slot 0, safeMode in slot 1, ten recent sequence ids in slots 2-11). sendMultiSig (0x39125215) and sendMultiSigToken (0x0dcd7a6c) first require isSigner(msg.sender) (0x7e1, 0x4e1), then jump to verifyMultiSig at 0xca4: it recovers an address with the ecrecover precompile (address 1 pushed at 0xd91, CALL with all gas at 0xdf6, 65-byte signature required at 0xd56), reverts in safe mode unless the destination is a signer, reverts past expireTime, inserts the sequence id (which again requires the caller to be a signer), requires isSigner(recovered) and recovered != msg.sender (0xd0a). Under EIP-8151 a signer whose account has real code is no longer recovered, but it can still be the caller while a signer without real code signs; with all three migrated no signature can pass. The fallback accepts ETH; the 233 forwarders it created (nonce 234) send ETH to it, and their tokens reach it via flushForwarderTokens, so whatever arrives later leaves only through these signed sends.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the CALL at 0xdf6 passes GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for signers with code: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime.
- Ruled out: a function that replaces the signers: the runtime's only SSTOREs write slot 1 (activateSafeMode, 0xc3e) and the sequence-id slots (0xeed); the SSTORE at 0xf54 is in the embedded forwarder init code. There is no proxy or DELEGATECALL.
- Ruled out: a direct path without a second signature: the other functions (flushForwarderTokens, createForwarder, activateSafeMode, views) move nothing out of the wallet.
- Ruled out: a closed path: the three signers are live accounts without code (nonces 325, 12 and 32 at the block), so payouts can still run.
- Ruled out: code in children: the forwarders the wallet deploys make no recovery; they only pass ETH and tokens to this wallet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

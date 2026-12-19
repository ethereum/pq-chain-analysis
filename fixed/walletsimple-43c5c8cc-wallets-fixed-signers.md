---
id: walletsimple-43c5c8cc-wallets-fixed-signers
format: 2
title: 2-of-3 wallet locks if all its fixed signers move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless all three signers move their accounts to real code; the signers cannot be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  name: WalletSimple
  label: 'deployed by DeFiato: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep at least one signer account without real code, or move the funds to a new wallet before all three signers
  take real code.
evidence_level: source
checks:
- id: recover
  source: '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  file: WalletSimple.sol
  line: 335
  has: return ecrecover(operationHash, v, r, s);
  says: the co-signer is recovered from the signature with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cosigner
  source: '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  file: WalletSimple.sol
  lines:
  - 290
  - 293
  has: if (!isSigner(otherSigner)) {
  says: the transfer reverts unless the recovered address is one of the signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notself
  source: '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  file: WalletSimple.sol
  lines:
  - 294
  - 297
  has: if (otherSigner == msg.sender) {
  says: the recovered signer must differ from the caller
  for:
  - action
  - evidence-1
  - what
- id: onlysigner
  source: '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  file: WalletSimple.sol
  lines:
  - 155
  - 160
  has: if (!isSigner(msg.sender)) {
  says: the caller of sendMultiSig and sendMultiSigToken must be a signer
  for:
  - evidence-1
  - what
- id: fixed
  source: '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  file: WalletSimple.sol
  line: 134
  has: signers = allowedSigners;
  says: the constructor writes the signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fixed2
  source: '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  file: WalletSimple.sol
  line: 125
  has: Signers CANNOT be changed once they are set
  says: the source states the signers cannot be changed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: s0
  call: '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x6fc1b26473badf8876220ac68991a8bdbec445de'
  says: first signer
  for:
  - evidence-2
  - what
- id: s1
  call: '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x978a1a2843f1f13b91a63a5e32ada00c9c928785'
  says: second signer
  for:
  - evidence-2
  - what
- id: s2
  call: '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x4c6f5638dd85f5fee01313d2fb1ea970a370daa9'
  says: third signer
  for:
  - evidence-2
  - what
- id: s3
  call: '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - evidence-2
  - what
- id: c0
  code: '0x6fc1b26473badf8876220ac68991a8bdbec445de'
  is: empty
  says: the first signer has no code
  for:
  - notes
- id: c1
  code: '0x978a1a2843f1f13b91a63a5e32ada00c9c928785'
  is: empty
  says: the second signer has no code
  for:
  - notes
- id: c2
  code: '0x4c6f5638dd85f5fee01313d2fb1ea970a370daa9'
  is: empty
  says: the third signer has no code
  for:
  - notes
- id: safe
  call: '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: seq
  call: '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  fn: getNextSequenceId()(uint256)
  is: 2
  says: one signed transfer has used sequence id 1
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8'
  is: 0
  says: the wallet holds no ETH at the block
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
- who: r-43c5c8cc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A 2-of-3 WalletSimple: a payout needs one signer to call and a second, different signer''s ECDSA
    signature; the three signers are fixed in the constructor, with no setter and no ERC-1271 path. Re-rated from
    HIGH to INFORMATIONAL (PQ-17, migration notice): a signer with real code can still call, so funds lock only
    once all three signers have real code. It holds 0 ETH and no priced tokens at the block, safe mode is off, and
    it has created 21 forwarders that forward to it. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact holds on the node. The wallet's owners or signers are fixed at creation with no setter and no ERC-1271 path, they have no code, and the recovery is not gas-capped, so nothing breaks until enough key holders move their accounts to real code: a migration notice (INFORMATIONAL, PQ-17), as AGENTS.md rules. Holdings match the reads."
  claims: "30f802373f67372e8ed72e844d92048084eb1c399f04a849a21f519b6fb55e1f"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose and a signer sends: sendMultiSig and sendMultiSigToken accept only a signer as caller (WalletSimple.sol:155-160,198,230), and a signer whose account has real code can still be that caller with no signature; the co-signer's wallet vouches for its signature from its own code, called first in the same transaction by the calling signer, before the ecrecover check (WalletSimple.sol:290-294,335); outgoing ETH uses call.value with all gas (WalletSimple.sol:205), and signers are fixed in the constructor (WalletSimple.sol:134)."
related: []
---

## What happens

This 2-of-3 wallet sends ETH or tokens when one signer calls it and a second signer's ECDSA signature recovers. Its three signers are fixed at creation. A signer with real code no longer co-signs; if all three have it, funds are locked. A 7702 delegation keeps working. It holds no ETH at the block.

## Evidence

- [verifyMultiSig](https://etherscan.io/address/0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8#code) requires the ecrecover result to be a signer other than the caller, who must be a signer too.
- The [signers](https://etherscan.io/address/0x43c5c8cc62fbded3e8e55fb30b01910d671b82d8#code) are three addresses set by the constructor, which says they cannot be changed.

## Reviewer notes

### Mechanism

sendMultiSig (line 191) and sendMultiSigToken (line 223) are onlySigner: msg.sender must be one of the stored signers (lines 155-160). Both call verifyMultiSig (lines 266-300), which recovers a second address with ecrecover over the operation hash (line 335), and reverts unless that address is a signer (line 290) and differs from the caller (line 294). The signers array is written only in the constructor (line 134), which requires exactly three; the comment at line 125 says they cannot be changed, and no function writes signers. Under EIP-8151 a signer whose account has real code cannot be recovered, though it can still be the caller. So the wallet keeps working while at least one signer has no real code; once all three do, no transfer can pass and ETH and tokens are locked. flushForwarderTokens and the forwarders only move tokens and ETH into the wallet. At the block the three signers are EOAs with no code, safeMode is off, and getNextSequenceId is 2 (one signed transfer was executed).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A setter for signers: the only write is in the constructor (line 134); the source has no other assignment to signers.
- Ruled out: An ERC-1271 or code-size branch for a signer with code: verifyMultiSig only compares the ecrecover result (lines 274, 290-297).
- Ruled out: Breaking by itself: ecrecover is called with all gas by the Solidity 0.4 compiler; no fixed gas amount appears in the source.
- Ruled out: A proxy or unused implementation: the address is a deployed wallet with its own three signers set in storage.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

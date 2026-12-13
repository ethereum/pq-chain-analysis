---
id: proofofxp-47e69cbd-rotate-signer-before-migrating
format: 2
title: Proof of XP mints stop if its voucher signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  name: ProofOfXP
  code: verified
  code_url: https://etherscan.io/address/0x47e69cbd049c4aa1bbeb74123737b91de95b238b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4540fd07c9c586577ddb52bffa9227337e1b7de5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4211
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: executed
checks:
- id: recover
  source: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  file: src/ProofOfXP.sol
  line: 107
  has: if (ECDSA.tryRecoverCalldata(digest, signature) != authorizedSigner) revert InvalidSignature();
  says: mint reverts unless the ECDSA-recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recipient
  source: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  file: src/ProofOfXP.sol
  line: 104
  has: if (msg.sender != to) revert RecipientOnly();
  says: only the voucher's recipient can mint
  for:
  - what
- id: setter
  source: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  file: src/ProofOfXP.sol
  lines:
  - 83
  - 85
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  fn: signer()(address)
  is: '0x951a5f16faf170de675c4c9e350b1b4b4c4eb215'
  says: a signer is set at the block, so minting is open
  for:
  - what
- id: signer-code
  code: '0x951a5f16faf170de675c4c9e350b1b4b4c4eb215'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: owner
  call: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  fn: owner()(address)
  is: '0x4540fd07c9c586577ddb52bffa9227337e1b7de5'
  says: the owner that can call setSigner
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x4540fd07c9c586577ddb52bffa9227337e1b7de5'
  min: 1
  says: the owner account has sent transactions
  for:
  - justification
- id: tx
  tx: '0x58c9f91ac3bfffcb5c9db02c44681c53d9ae8d522bd33e9b861c8cb8e3c14ec5'
  to: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  ok: true
  says: a real mint called this contract directly and succeeded
  for:
  - evidence-2
- id: replay-code
  replay: '0x58c9f91ac3bfffcb5c9db02c44681c53d9ae8d522bd33e9b861c8cb8e3c14ec5'
  run: eip8151_signer_code
  ok: false
  says: the mint reverts under the change when the signer's account holds real code
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0x58c9f91ac3bfffcb5c9db02c44681c53d9ae8d522bd33e9b861c8cb8e3c14ec5'
  run: eip8151_signer_delegated
  ok: true
  says: the mint still succeeds when the signer holds an EIP-7702 delegation
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-47e69cbd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x47e69cbd is ProofOfXP: mint checks an ECDSA voucher against the stored signer 0x951a…b215,
    which has no code; if that account takes real code minting stops until the owner calls setSigner, which by design
    cancels unspent vouchers of a free soulbound token. PQ-17, INFORMATIONAL (re-rated from LOW). The sender-gas
    row of this address is its own card. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: mint recovers only via ecrecover against the stored signer (line 107, no ERC-1271), setSigner is owner-only, signer set and code-less at block; replays taken as stated"
  claims: "5f5369ba3e595fe052aaff12ad5a601bef1890f07b1a203123eed051ab51a922"
related: []
---

## What happens

Proof of XP mints a soulbound token only to a caller holding a voucher signed with ECDSA by its stored signer. If that signer's account takes real code, every mint fails until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x47e69cbd049c4aa1bbeb74123737b91de95b238b#code) recovers the voucher signer with ECDSA and reverts unless it equals the stored signer; setSigner is owner-only.
- A real [mint](https://etherscan.io/tx/0x58c9f91ac3bfffcb5c9db02c44681c53d9ae8d522bd33e9b861c8cb8e3c14ec5) succeeds under the change but reverts when the signer's account holds real code.

## Reviewer notes

### Mechanism

mint (ProofOfXP.sol, lines 93-124) reads the stored signer (line 101), reverts if it is zero (102), requires msg.sender == to (104), builds the EIP-712 Claim digest and compares ECDSA.tryRecoverCalldata(digest, signature) with the signer (107), reverting InvalidSignature otherwise. Solady's tryRecoverCalldata calls only the ecrecover precompile; there is no ERC-1271 branch. setSigner (lines 83-86) is onlyOwner and replaces the signer. At block 26,438,999 the signer is 0x951a...b215, an account with no code, and the owner is 0x4540...7de5, an account with no code that has sent one transaction. There is no other mint path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: mint compares only the ecrecover result with the stored signer (line 107).
- Ruled out: a closed path: the signer is set at the block and 19 recoveries of it ran in the two weeks before the block.
- Ruled out: a rated voucher finding: an unspent voucher is a free soulbound mint the holder has not acted on, and the source documents setSigner as invalidating unspent vouchers (line 81).
- Ruled out: a separate sender-gas-limits issue: tx 0x76c4768d035527b8bd4ae864e76bdb5be5e07dee4e0ce46717356217376dec41 (gas limit 106,469, used 105,468 today) runs out of gas under the change alone; that belongs on its own card, not in this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

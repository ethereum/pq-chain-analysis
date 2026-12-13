---
id: fundroppass-00000000-rotate-signer-before-migrating
format: 2
title: Fundrop pass signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000000664ceffed39244a8312bd895470803'
  name: FundropPass
  project: mint-fun
  code: verified
  code_url: https://etherscan.io/address/0x0000000000664ceffed39244a8312bd895470803#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdb392f4391462d60b8b4413ef72018ab595af9d0'
value:
  usd: 8
  basis: held
activity:
  txs_90d: 81
impact: liveness
action: Replace the signer with setSigner before that key's account takes real code, and before reopening minting.
evidence_level: source
checks:
- id: team
  source: '0x0000000000664ceffed39244a8312bd895470803'
  file: src/Fundrop/FundropPass.sol
  line: 29
  has: mint.fun !fundrop pass
  says: the verified source names the pass after mint.fun
  for:
  - project
  - what
- id: gate
  source: '0x0000000000664ceffed39244a8312bd895470803'
  file: src/Fundrop/FundropPass.sol
  line: 36
  has: if (!mintOpen) revert MintClosed();
  says: mint reverts while minting is closed
  for:
  - what
- id: recover
  source: '0x0000000000664ceffed39244a8312bd895470803'
  file: src/Fundrop/FundropPass.sol
  line: 37
  has: ECDSA.tryRecoverCalldata(keccak256(abi.encodePacked(msg.sender, referrer)), signature);
  says: mint recovers the signer of the caller and referrer with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x0000000000664ceffed39244a8312bd895470803'
  file: src/Fundrop/FundropPass.sol
  line: 38
  has: if (recovered != signer) revert InvalidSignature();
  says: mint reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x0000000000664ceffed39244a8312bd895470803'
  file: src/Fundrop/FundropPass.sol
  lines:
  - 66
  - 68
  has: function setSigner(address _signer) public onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setmintopen
  source: '0x0000000000664ceffed39244a8312bd895470803'
  file: src/Fundrop/FundropPass.sol
  lines:
  - 74
  - 76
  has: function setMintOpen(bool _mintOpen) public onlyOwner {
  says: the owner can open or close minting
  for:
  - action
  - what
- id: mintopen
  call: '0x0000000000664ceffed39244a8312bd895470803'
  fn: mintOpen()(bool)
  is: false
  says: minting is closed at the block
  for:
  - what
- id: signer
  call: '0x0000000000664ceffed39244a8312bd895470803'
  fn: signer()(address)
  is: '0x1e4f983282ff73965889ea98ff4d982d4668605c'
  says: the stored signer key
  for:
  - what
- id: signercode
  code: '0x1e4f983282ff73965889ea98ff4d982d4668605c'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - what
- id: owner
  call: '0x0000000000664ceffed39244a8312bd895470803'
  fn: owner()(address)
  is: '0xdb392f4391462d60b8b4413ef72018ab595af9d0'
  says: the owner that can replace the signer and reopen minting
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xdb392f4391462d60b8b4413ef72018ab595af9d0'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 owner approvals
  for:
  - evidence-2
  - justification
  - what
- id: minttx
  tx: '0x32cf075f43cdcf28ed8d0c4a428f1dc1aefae270a649a4899ab61ef6be39f080'
  to: '0x0000000000664ceffed39244a8312bd895470803'
  ok: true
  says: a signed mint call to this address succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FundropPass (mint.fun): mint accepts only a signature from the stored signer; the owner Safe
    (3 of 7) can replace it with setSigner and reopen minting with setMintOpen. INFORMATIONAL PQ-17 notice, not
    LOW; minting is closed at the block. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (FundropPass.sol:35-41) checks recovered == signer; setSigner/setMintOpen are onlyOwner; node shows mintOpen false, signer no code, owner a 3-of-7 Safe 1.3.0"
  claims: "70a961435ba5fefdd4c9e2709b21a8626598dac6e2aed2c34819f3755a83b33d"
related: []
---

## What happens

This mint.fun pass mints only with a signature from one stored signer key; minting is closed at this block. If minting reopens and that key's account has real code, every mint fails; an EIP-7702 delegation keeps working. The owner, a Safe, can replace the key and reopen minting.

## Evidence

- [mint](https://etherscan.io/address/0x0000000000664ceffed39244a8312bd895470803#code) recovers a signature over the caller and referrer and reverts unless it is the stored signer.
- [setSigner](https://etherscan.io/address/0x0000000000664ceffed39244a8312bd895470803#code) lets the owner, a Safe needing 3 owner approvals, replace the signer key.
- [A signed mint](https://etherscan.io/tx/0x32cf075f43cdcf28ed8d0c4a428f1dc1aefae270a649a4899ab61ef6be39f080) succeeded at block 17,033,232.

## Reviewer notes

### Mechanism

mint (FundropPass.sol, lines 35-41) reverts with MintClosed unless mintOpen is set, recovers with solady ECDSA.tryRecoverCalldata a signature over keccak256(msg.sender, referrer), and reverts with InvalidSignature unless the recovered address equals the stored signer; then it mints one non-transferable pass to the caller. Under EIP-8151 a signer account with real code recovers nothing, tryRecoverCalldata yields the zero address, and every mint reverts. At block 26,438,999 mintOpen is false, signer is 0x1e4f983282ff73965889ea98ff4d982d4668605c (no code, nonce 0: an off-chain signing key), and owner is 0xdb392f4391462d60b8b4413ef72018ab595af9d0, a Safe 1.3.0 proxy with threshold 3 and 7 owners. setSigner (lines 66-68) and setMintOpen (lines 74-76) are onlyOwner, so the Safe can rotate the key and reopen minting. The recent calls to the address are reverted safeTransferFrom calls on the non-transferable pass, not mints.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mint has none (lines 35-41).
- Ruled out: a direct path: _mint is reached only from mint; the owner has no mint function, only adminBurn (lines 78-82).
- Ruled out: path closed for good: minting is closed, but the owner Safe (threshold 3) can call setMintOpen, so it can reopen.
- Ruled out: an unset key: signer is non-zero and has no code at the block.
- Ruled out: a rated issue: the recovery gets all gas (solady ECDSA), and no replay fails under EIP-8151 alone; the scan lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

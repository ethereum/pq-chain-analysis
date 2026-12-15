---
id: ipsumofloremnft-3b0e8572-rotate-signer-before-migrating
format: 2
title: NFT metadata registry's signer, unset today, must not move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key's account takes real code; the live owner key can replace that signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b0e857289e1c429ba8155c601c5d7b571d31641'
  name: IpsumOfLOREMNFT
  code: verified
  code_url: https://etherscan.io/address/0x3b0e857289e1c429ba8155c601c5d7b571d31641#code
  copies: 1
  upgradeable: 'no'
  admin: '0x463b2b3438a5d95f71c1377352f843e7172ff709'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner from the owner key before the signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3b0e857289e1c429ba8155c601c5d7b571d31641'
  file: C/Users/chiku/Documents/contract/loremprod/contracts/IpsumOfLOREMNFT.sol
  line: 76
  has: address signer = ECDSA.recover(ethHashMessage, signature);
  says: addIpsumWithSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x3b0e857289e1c429ba8155c601c5d7b571d31641'
  file: C/Users/chiku/Documents/contract/loremprod/contracts/IpsumOfLOREMNFT.sol
  line: 77
  has: require(signer == adminSigner,"auth fail");
  says: the recovered address must equal the stored adminSigner, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x3b0e857289e1c429ba8155c601c5d7b571d31641'
  file: C/Users/chiku/Documents/contract/loremprod/contracts/IpsumOfLOREMNFT.sol
  lines:
  - 141
  - 143
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces adminSigner with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero
  source: '0x3b0e857289e1c429ba8155c601c5d7b571d31641'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: if (signer == address(0)) {
  says: a recovery of the zero address is an error, so ECDSA.recover reverts rather than match an unset signer
  for:
  - what
- id: signer-unset
  call: '0x3b0e857289e1c429ba8155c601c5d7b571d31641'
  fn: adminSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x3b0e857289e1c429ba8155c601c5d7b571d31641'
  fn: owner()(address)
  is: '0x463b2b3438a5d95f71c1377352f843e7172ff709'
  says: the owner who can call setSigner
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x463b2b3438a5d95f71c1377352f843e7172ff709'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x463b2b3438a5d95f71c1377352f843e7172ff709'
  is: 73
  says: the owner key has sent 73 transactions, so it is live
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3b0e8572, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IpsumOfLOREMNFT: addIpsumWithSignature (lines 71-83) requires ECDSA.recover to equal the stored
    adminSigner, with no ERC-1271 path. The owner, a live account without code, can set the signer with setSigner.
    A migration notice: LOW re-rated INFORMATIONAL, impact liveness. adminSigner is zero at the block, so the path
    is dormant and the owner can reopen it; the card says so. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Source lines 76-77 and 141-143 and the node reads (adminSigner zero, owner live EOA with nonce 73) back every claim; the card states the path is dormant and no other path does the same act."
  claims: "6d7c750b0c1b9c8b9eebaaafcbbf53aaef0104aaab82612a90989525001a9a03"
related: []
---

## What happens

This registry lets a caller add a metadata entry to an NFT when one stored signer key signs the request with ECDSA. No signer is set today, so no signature passes; the owner can set one. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [addIpsumWithSignature](https://etherscan.io/address/0x3b0e857289e1c429ba8155c601c5d7b571d31641#code) recovers the signature with ECDSA and requires it to equal the stored adminSigner.
- [setSigner](https://etherscan.io/address/0x3b0e857289e1c429ba8155c601c5d7b571d31641#code) lets the owner replace adminSigner; adminSigner reads as the zero address today.

## Reviewer notes

### Mechanism

addIpsumWithSignature (IpsumOfLOREMNFT.sol, lines 71-84) hashes the token contract, the caller, the token id and the index, recovers the signer with OpenZeppelin ECDSA 4.7 and requires it to equal adminSigner, then appends a note by the caller to that token. adminSigner (slot 3) is zero at the block; ECDSA.recover reverts on a zero recovery (ECDSA.sol, lines 172-173), and any valid signature recovers a non-zero address that differs from zero, so the signed path accepts nothing today. setSigner (lines 141-143) is onlyOwner; owner() is 0x463b2b34..., an account with no code and nonce 73, so it can set a signer at any time. Under EIP-8151 a signer whose account takes real code recovers nothing and the call reverts; the owner can then replace it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: addIpsumWithSignature has none (lines 74-77).
- Ruled out: a path closed for good: adminSigner is unset, but the owner is an account with no code and nonce 73 and can call setSigner.
- Ruled out: a direct path doing the same act: addIpsum (lines 61-64) needs the caller to own the token (or a token id 9900-9999), while the signed path does not, so it is not the same act.
- Ruled out: which token contracts are on the allowlist (onlyAllowedTokenContract) is not read: setIpsumTokenContract emits no event and the mapping cannot be enumerated; the card makes no claim about it.
- Ruled out: value: the address holds 0 ETH and no priced tokens; it is not an escrow (no transfer function in its source).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

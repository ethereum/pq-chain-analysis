---
id: yedolegacy-10261db1-rotate-signer-before-migrating
format: 2
title: Yedolegacy mint tickets stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Tickets stop working once the signer's account takes real code, unless the owner has replaced the
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10261db159b2809661c47623824e03f58637d12b'
  name: Yedolegacy
  code: verified
  code_url: https://etherscan.io/address/0x10261db159b2809661c47623824e03f58637d12b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7776c803cc069d376c228591183a69e89405c17e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the ticket signer with setWhiteListSigner before its account takes real code.
evidence_level: source
checks:
- id: recov-free
  source: '0x10261db159b2809661c47623824e03f58637d12b'
  file: Yedolegacy.sol
  line: 1873
  has: address result = ECDSA.recover(digest, signature);
  says: the free-claim ticket is recovered with ECDSA
  for:
  - evidence-1
- id: cmp-free
  source: '0x10261db159b2809661c47623824e03f58637d12b'
  file: Yedolegacy.sol
  line: 1874
  has: require(result == whiteListeSigner, "bad signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: cmp-wl
  source: '0x10261db159b2809661c47623824e03f58637d12b'
  file: Yedolegacy.sol
  line: 1913
  has: require(result == whiteListeSigner, "bad signature");
  says: the whitelist ticket is compared with the same stored signer
  for:
  - what
- id: claim-gate
  source: '0x10261db159b2809661c47623824e03f58637d12b'
  file: Yedolegacy.sol
  line: 1858
  has: verifyFreeSignature(signature, msg.sender, numberOfTokens);
  says: a free claim checks the ticket before minting
  for:
  - what
- id: wl-gate
  source: '0x10261db159b2809661c47623824e03f58637d12b'
  file: Yedolegacy.sol
  line: 1903
  has: verifyWhitelistSignature(signature, msg.sender);
  says: a whitelist buy checks the ticket before minting
  for:
  - what
- id: ecrec
  source: '0x10261db159b2809661c47623824e03f58637d12b'
  file: Yedolegacy.sol
  lines:
  - 1489
  - 1491
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with ecrecover and rejects the zero address it returns when nothing is recovered
  for:
  - justification
  - what
- id: set
  source: '0x10261db159b2809661c47623824e03f58637d12b'
  file: Yedolegacy.sol
  lines:
  - 1758
  - 1760
  has: function setWhiteListSigner(address signer) external onlyOwner {
  says: the owner replaces the stored signer without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x10261db159b2809661c47623824e03f58637d12b'
  slot: 21
  is: '0xaaaaa22adac5f89e965e271c33f52e2545a0231e'
  says: the stored signer is 0xaaaaa22a…231e
  for:
  - what
- id: signer-code
  code: '0xaaaaa22adac5f89e965e271c33f52e2545a0231e'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x10261db159b2809661c47623824e03f58637d12b'
  fn: owner()(address)
  is: '0x7776c803cc069d376c228591183a69e89405c17e'
  says: the owner who can call the setter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x7776c803cc069d376c228591183a69e89405c17e'
  is: empty
  says: the owner is an account without code, so it can sign for itself
  for:
  - action
  - evidence-2
  - what
- id: free-on
  call: '0x10261db159b2809661c47623824e03f58637d12b'
  fn: freeTokenIsActive()(bool)
  is: true
  says: free claims are open at the block
  for:
  - what
- id: wl-on
  call: '0x10261db159b2809661c47623824e03f58637d12b'
  fn: whitelistSaleIsActive()(bool)
  is: true
  says: the whitelist sale is open at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-10261db1, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: the card could say the public sale (buyTokens, no signature) exists but is closed at the
    block; does not change the rating'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Yedolegacy mint tickets stop if the signer''s account takes real code. Yedolegacy mints NFTs; free
    claims and whitelist buys need a ticket signed by one stored key. Both are open at the block, and the owner
    can replace that key. If the key''s account takes real code, its tickets stop working; an EIP-7702 delegation
    keeps working. Replace the ticket signer with setWhiteListSigner before its account takes real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Yedolegacy mints NFTs; free claims and whitelist buys need a ticket signed by one stored key. Both are open at the block, and the owner can replace that key. If the key's account takes real code, its tickets stop working; an EIP-7702 delegation keeps working.

## Evidence

- [verifyFreeSignature](https://etherscan.io/address/0x10261db159b2809661c47623824e03f58637d12b#code) recovers the ticket with ECDSA and requires the stored signer.
- [setWhiteListSigner](https://etherscan.io/address/0x10261db159b2809661c47623824e03f58637d12b#code) lets the owner, an account without code, replace that signer.

## Reviewer notes

### Mechanism

claimFreeTokens (line 1853) and buyTokenWithWhiteList (line 1894) call verifyFreeSignature / verifyWhitelistSignature, which recover the signer of an EIP-712 ticket with ECDSA.recover and require it equals the private variable whiteListeSigner (storage slot 21, set at deployment to a vanity address). ECDSA.recover reverts when ecrecover returns address(0), which EIP-8151 makes happen for an account with real code. setWhiteListSigner (line 1758) is onlyOwner and replaces the key without a signature; the owner is an account without code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: both verify functions only call ECDSA.recover and compare (lines 1867-1875, 1907-1914).
- Ruled out: a direct path: buyTokens (line 1832) needs no ticket, but saleIsActive is false at the block and only the owner opens it; free claims have no direct path.
- Ruled out: a fixed gas amount or other failure under the change with nobody migrating: the code uses the library recover and no fixed gas.
- Ruled out: an unset key: slot 21 holds a non-zero address with no code and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.

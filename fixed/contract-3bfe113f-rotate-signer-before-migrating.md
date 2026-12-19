---
id: contract-3bfe113f-rotate-signer-before-migrating
format: 2
title: Claim signer must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the admin can replace the key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bfe113fe756a66c96a8945e00474b1b2377bfb1'
  code: bytecode
  code_url: https://etherscan.io/address/0x3bfe113fe756a66c96a8945e00474b1b2377bfb1#code
  proxy_of: '0xc2062859de628958f68c97a06fcbdd22120bfd38'
  copies: 2
  family: c745aa0a3e7c3609a09db6f65d65c35f
  upgradeable: 'yes'
  admin: '0x664360ca82acde97f0a6ff8542db108a46836488'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner, from the admin account, before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x3bfe113fe756a66c96a8945e00474b1b2377bfb1'
  fn: signerAddress()(address)
  is: '0x72000b97b0f65663751c5333561ea0ed04a2abb5'
  says: the stored signer is this address
  for:
  - justification
  - what
- id: claimsig
  bytecode: '0xc2062859de628958f68c97a06fcbdd22120bfd38'
  has: 600354610bba90869083906001600160a01b0316611008565b
  says: claimEth loads the stored signer and passes it to the signature check
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0xc2062859de628958f68c97a06fcbdd22120bfd38'
  has: 19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signature check hashes with the Ethereum signed-message prefix
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0xc2062859de628958f68c97a06fcbdd22120bfd38'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the code carries the OpenZeppelin ECDSA recovery
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xc2062859de628958f68c97a06fcbdd22120bfd38'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: nolegacy
  selector: '0xc2062859de628958f68c97a06fcbdd22120bfd38'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 selector in the code
  for:
  - what
- id: setadmin
  call: '0x3bfe113fe756a66c96a8945e00474b1b2377bfb1'
  fn: setSigner(address,address)()
  args:
  - '0x72000b97b0f65663751c5333561ea0ed04a2abb5'
  - '0x72000b97b0f65663751c5333561ea0ed04a2abb5'
  from: '0x5adeb7b0d2824a66a78fdf825f448732bcc56646'
  is: []
  says: setSigner succeeds when called by the admin (a simulated call that changes nothing)
  for:
  - action
  - justification
  - what
- id: setother
  call: '0x3bfe113fe756a66c96a8945e00474b1b2377bfb1'
  fn: setSigner(address,address)()
  args:
  - '0x72000b97b0f65663751c5333561ea0ed04a2abb5'
  - '0x72000b97b0f65663751c5333561ea0ed04a2abb5'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: must have admin role
  says: setSigner reverts for any other caller
  for:
  - justification
  - what
- id: admin
  call: '0x3bfe113fe756a66c96a8945e00474b1b2377bfb1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x5adeb7b0d2824a66a78fdf825f448732bcc56646'
  says: the admin role's first member is this address
  for:
  - action
  - what
- id: adminnocode
  code: '0x5adeb7b0d2824a66a78fdf825f448732bcc56646'
  is: empty
  says: the admin is an account with no code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3bfe113f, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: 0 txs in 90 days and dust only; the card must say the contract looks dormant; path-closed
    and direct-path not checkable from bytecode'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified proxy-fronted ETH claim contract (implementation 0xc2062859...; this row stands for 2
    addresses, this card is this address only; holds about 0.00046 ETH; the study shows 6,447 recoveries up to block
    22,750,821 and no call in 90 days): claims recover with ECDSA, compare with the stored signer (a plain account
    with nonce 0) and the admin role holder, a plain account, replaces it with setSigner (shown by simulated calls);
    no ERC-1271 selector: INFORMATIONAL PQ-17 notice, candidate (bytecode). Refuter disagreed on dormancy not stated
    (header shows 0 transactions in 90 days; same call as on ccdea297) and could not check path-closed or direct-path
    without source; no sentence false. claimToken not read to the end, so the card covers ETH claims only. whose
    null.'
related: []
---

## What happens

This contract releases ETH claims when a stored signer key signs them with ECDSA. If that signer's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The admin can replace the signer with setSigner.

## Evidence

- [Implementation bytecode](https://etherscan.io/address/0xc2062859de628958f68c97a06fcbdd22120bfd38#code) recovers each claim signature with ECDSA and compares it to the stored signer.

## Reviewer notes

### Mechanism

The code behind the proxy is unverified; read from its bytecode. claimEth (0x562bdd61) loads storage slot 3 (signerAddress) and calls isValidSign(bytes,bytes32,address) (0xb90e450b), which hashes with the Ethereum signed-message prefix, recovers with the ecrecover precompile (static call, all gas, OpenZeppelin ECDSA) and compares the result with the signer argument. No ERC-1271 call exists: the only static calls are ecrecover and balanceOf. setSigner(address,address) (0x17f9fad1) reverts with 'must have admin role' unless the caller holds DEFAULT_ADMIN_ROLE; one account holds it at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: claimToken (0x4cfea5be) was not read to the end; this card states ETH claims only.
- Ruled out: ERC-1271 path for a signer with real code: absent, no selector 0x1626ba7e or 0x20c13b0b and no staticcall to the signer.
- Ruled out: Who holds the signer key is not shown on chain: it has no code and has sent no transaction (nonce 0).
- Ruled out: No call to the contract in the 90 days before the block is a study lead, not checked here; the card does not claim current use.
- Ruled out: A second copy of the code exists; it is another address and is not described here.

### Questions

- Is the contract still in use? The study lists 6,447 recoveries up to block 22,750,821 and none in the 90 days to the block; this cannot be read through the node.
- Who holds the signer key and what is held for claimants? ETH held is 0.00046; whose it is is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.

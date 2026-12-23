---
id: bread-ee68e145-rotate-signer-before-migrating
format: 2
title: Bread voucher signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the voucher signer's account takes real code, and the owner can replace that
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee68e1458720ddf091a403ba1e2548786fced94f'
  name: Bread
  project: hypnoduckz
  code: verified
  code_url: https://etherscan.io/address/0xee68e1458720ddf091a403ba1e2548786fced94f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6f719e51a3df14071be66f89b30731d624ceff81'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the voucher signer with setSigner before that signer's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: claim-sig
  source: '0xee68e1458720ddf091a403ba1e2548786fced94f'
  file: contracts/HypnoDucks/Bread.sol
  line: 38
  has: require(_verifySignature(signer, hash, _voucher), "Invalid voucher");
  says: claim requires the voucher to verify against the stored signer
  for:
  - evidence-1
  - what
- id: claim-mint
  source: '0xee68e1458720ddf091a403ba1e2548786fced94f'
  file: contracts/HypnoDucks/Bread.sol
  lines:
  - 30
  - 42
  has: _mint(_address, _amount);
  says: claim mints the voucher's amount to the caller named in it
  for:
  - evidence-1
  - what
- id: verify
  source: '0xee68e1458720ddf091a403ba1e2548786fced94f'
  file: contracts/HypnoDucks/Bread.sol
  line: 51
  has: return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the check is an ECDSA recovery compared with the stored signer, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: set-signer
  source: '0xee68e1458720ddf091a403ba1e2548786fced94f'
  file: contracts/HypnoDucks/Bread.sol
  lines:
  - 26
  - 28
  has: function setSigner(address _signer) public onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xee68e1458720ddf091a403ba1e2548786fced94f'
  fn: owner()(address)
  is: '0x6f719e51a3df14071be66f89b30731d624ceff81'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x6f719e51a3df14071be66f89b30731d624ceff81'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x6f719e51a3df14071be66f89b30731d624ceff81'
  is: 94
  says: the owner has sent transactions
  for:
  - notes
- id: signer-slot
  storage: '0xee68e1458720ddf091a403ba1e2548786fced94f'
  slot: '0x6'
  is: '0x0000000000000000000000009a936666ba976722ddb109ba4eab82de2a253bf2'
  says: the stored signer is 0x9a93...3bf2
  for:
  - what
- id: paused-slot
  storage: '0xee68e1458720ddf091a403ba1e2548786fced94f'
  slot: '0x5'
  is: '0x0000000000000000000000006f719e51a3df14071be66f89b30731d624ceff81'
  says: 'slot 5 holds the owner with claimPaused packed at byte 20 as 0: claiming is open'
  for:
  - notes
- id: signer-code
  code: '0x9a936666ba976722ddb109ba4eab82de2a253bf2'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xee68e1458720ddf091a403ba1e2548786fced94f'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: self-bal
  call: '0xee68e1458720ddf091a403ba1e2548786fced94f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xee68e1458720ddf091a403ba1e2548786fced94f'
  is: 0
  says: the contract holds none of its own token
  for:
  - notes
- id: team
  source: '0xee68e1458720ddf091a403ba1e2548786fced94f'
  file: contracts/HypnoDucks/Bread.sol
  line: 2
  has: A Hypnoduckz Project
  says: the verified source names the Hypnoduckz project
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ee68e145, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bread (HypnoDuckz): claim mints only when a voucher''s ECDSA signature recovers to one stored
    signer, no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the signer''s
    account takes real code, and the owner (live, 94 transactions) can replace it with setSigner. Claiming is open
    at the block. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (Bread.sol:30-42) mints only if ECDSA.recover matches stored signer (line 51, no ERC-1271); owner-only setSigner (26-28) replaces it; slots 5/6 show claiming open, signer set"
  claims: "6cfe4252df5c5ba987bb179a8477dd72c9f2145979fea8caa955f9d0df3b6253"
related: []
---

## What happens

The Bread token mints BREAD to a caller who presents a voucher signed by one stored signer key, recovered with ECDSA. If that signer's account takes real code, no voucher is accepted until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xee68e1458720ddf091a403ba1e2548786fced94f#code) mints only when the voucher's ECDSA signature recovers to the stored signer.
- [setSigner](https://etherscan.io/address/0xee68e1458720ddf091a403ba1e2548786fced94f#code) lets the owner, an account without code at the block, replace the signer.

## Reviewer notes

### Mechanism

claim (Bread.sol lines 30-42) requires claiming not paused, the caller to be the voucher's address and its voucherId to match, hashes (voucherId, address, amount), and requires _verifySignature(signer, hash, voucher) (line 38), which compares the stored signer with ECDSA.recover of the eth-signed hash (line 51); it then increments voucherId and mints. setSigner (lines 26-28) is onlyOwner. Storage at the block: slot 5 holds _owner 0x6f71...ff81 with claimPaused packed at byte 20, which is 0 (claiming open); slot 6 holds signer 0x9a93...3bf2, an account with no code and nonce 0 (never sent a transaction, presumed live). The owner has no code and nonce 94. The contract holds no ETH and no BREAD of its own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature (line 51) only compares the ECDSA-recovered address.
- Ruled out: a paused or closed path: claimPaused (slot 5, byte 20) is 0 at the block and the signer is set.
- Ruled out: a signature checked again after others relied on it: nothing in the code or the chain shows that a voucher holder gave anything up for its voucher; the owner can also mint directly through setAllowedMinter and mint (lines 54-57, 64-66).
- Ruled out: a gas amount fixed in the code: OpenZeppelin ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: copies and proxies: the dossier lists no copies or dependents, and the address is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

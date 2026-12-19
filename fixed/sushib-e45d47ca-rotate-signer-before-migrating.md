---
id: sushib-e45d47ca-rotate-signer-before-migrating
format: 2
title: Sushib's claim signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  name: Sushib
  code: verified
  code_url: https://etherscan.io/address/0xe45d47ca65982dd43a8d29fe35cd67de4629493c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5b8c253517b6bd003369173109693b01cb6841b5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  file: contracts/Sushib.sol
  line: 33
  has: 'require(ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), v, r, s) == signer, "SUSHIB: INVALID_SIGNATURE");'
  says: claim recovers the signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  file: contracts/Sushib.sol
  lines:
  - 34
  - 35
  has: _mint(to, amount);
  says: a valid claim mints the user's allocation to the address the user names
  for:
  - evidence-1
  - what
  - whose
- id: setter
  source: '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  file: contracts/Sushib.sol
  lines:
  - 24
  - 28
  has: function setSigner(address _signer) public onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ozrecover
  source: '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 172
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile and treats a zero result as an invalid signature
  for:
  - what
- id: signer
  call: '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  fn: signer()(address)
  is: '0x5b8c253517b6bd003369173109693b01cb6841b5'
  says: the stored signer at the block
  for:
  - action
  - what
- id: owner
  call: '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  fn: owner()(address)
  is: '0x5b8c253517b6bd003369173109693b01cb6841b5'
  says: the owner, who can call setSigner, is the same account as the signer
  for:
  - action
  - justification
  - what
- id: eoa
  code: '0x5b8c253517b6bd003369173109693b01cb6841b5'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - action
  - what
- id: live
  nonce: '0x5b8c253517b6bd003369173109693b01cb6841b5'
  min: 1876
  says: the signer and owner account has sent 1,876 transactions, so it is live
  for:
  - action
  - what
- id: claimtx
  tx: '0x23a1accce40a3414d29d0637dfb81d708b951be65707474edd9e065d2943a22f'
  to: '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  ok: true
  says: a claim on this contract that recovered the current signer succeeded
  for:
  - evidence-2
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  is: 0
  says: the contract holds no ETH; its value is the tokens it mints to claimants
  for:
  - whose
- id: selfbal
  call: '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  is: 0
  says: the contract holds none of its own token
  for:
  - whose
- id: claimjan2022
  logs: '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  topic: '0xa8363d922dc171313585ca13972873c5732013dc819db64b51ba8b1aa1a1e3e2'
  from: 13962000
  to: 13963999
  min: 1
  says: a Claim event is emitted in early January 2022, around block 13,963,604, the last recovery in the recorded
    traces
  for:
  - what
- id: noclaimafter
  logs: '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  topic: '0xa8363d922dc171313585ca13972873c5732013dc819db64b51ba8b1aa1a1e3e2'
  from: 13963605
  to: 13965604
  count: 0
  says: no Claim event in the 2,000 blocks after the last recorded recovery
  for:
  - what
- id: noclaimnow
  logs: '0xe45d47ca65982dd43a8d29fe35cd67de4629493c'
  topic: '0xa8363d922dc171313585ca13972873c5732013dc819db64b51ba8b1aa1a1e3e2'
  from: 26437000
  to: 26438999
  count: 0
  says: no Claim event in the 2,000 blocks ending at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e45d47ca, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification/what: the card must state that claims have been dormant since January 2022 (last
    of 543 claims at block 13,963,604; the 3 recent transactions are not claims), and that the live owner-signer
    could restart them (the card was edited after this answer)'
- who: reader-93, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sushib: claim mints only on an ECDSA signature from the stored signer, no ERC-1271; the live
    owner (also the signer) can setSigner first. Key-rotation notice: INFORMATIONAL (PQ-17), from LOW. Refuter''s
    objection (dormancy not stated) resolved: the card now says no claim is recorded after January 2022, backed
    by Claim-event log checks.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "3c9f0ce8c0573c5042274c3c9353787a04319de843e8d43c366c6eb56f4ffd5f"
related: []
---

## What happens

Sushib mints a user's allocation when its stored signer key signs the claim with ECDSA. If the signer's account takes real code, claims fail; an EIP-7702 delegation keeps working. The owner, who is the signer, can replace the key. Claims are dormant: none is recorded after January 2022.

## Evidence

- [claim](https://etherscan.io/address/0xe45d47ca65982dd43a8d29fe35cd67de4629493c#code) mints only if the ECDSA signer equals the stored signer; setSigner lets the owner replace it.
- [A claim](https://etherscan.io/tx/0x23a1accce40a3414d29d0637dfb81d708b951be65707474edd9e065d2943a22f) signed by the current signer succeeds on chain.

## Reviewer notes

### Mechanism

claim (Sushib.sol, lines 30-38) hashes (account, amount), recovers the signer of its eth-signed hash with OpenZeppelin ECDSA (ecrecover, reverting on a zero result, ECDSA.sol lines 170-172) and requires it to equal the stored signer; it then marks the account claimed and mints the amount to `to`. setSigner (lines 24-28) is onlyOwner. At the block signer() and owner() are both 0x5b8c253517b6bd003369173109693b01cb6841b5, an account with no code and 1,876 transactions. If it takes real code, ecrecover returns nothing for it and every claim reverts; the owner can still call setSigner, so claims can be restarted with a new signer. Dormancy: the January 2022 cut-off comes from the public recoveries table held to block 24,700,000, which lists 543 recoveries by this address, all of this signer, from block 13,582,061 to 13,963,604 (2022-01-08); the Claim logs around 13,963,604 confirm a claim there and none in the 2,000 blocks after. The three transactions in the 90 days before the block are router calls (selectors 0x736eac0b, 0x2213bc0b, 0x3f707e6b) that recover nothing here, and no Claim log appears in the 2,000 blocks ending at the block. Blocks 24,700,000 to 26,339,000 are covered only by those latest traced transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or code-size branch for the signer: claim has none (lines 30-38).
- Ruled out: a gas limit on the recovery: OpenZeppelin ECDSA calls ecrecover with all gas (ECDSA.sol line 170).
- Ruled out: a second minting path without signature: the contract has no other _mint call (Sushib.sol lines 1-39).
- Ruled out: funds held: the address holds no ETH and none of its own token at the block.
- Ruled out: the latest three transactions in the 90 days before the block reach this address through routers and recover nothing here; they are not claims.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
